//! Right-click menu (native popup). Item ids: "settings", "agent:<id>", "quit"; tray adds "screenshot", "dictation", "shelf".
//! Display, size, fullscreen, autostart and location moved to the Settings window (spec §22.4).

use crate::{bridge, commands, emit_settings};
use tauri::menu::{CheckMenuItem, Menu, MenuItem, PredefinedMenuItem, Submenu};
use tauri::{AppHandle, Emitter, WebviewWindow, Wry};
use tauri_plugin_dialog::{DialogExt, MessageDialogKind};

pub fn build(app: &AppHandle) -> tauri::Result<Menu<Wry>> {
    let check = |id: String, label: &str, on: bool| CheckMenuItem::with_id(app, id, label, true, on, None::<&str>);

    let agents = Submenu::with_id(app, "agents", "Coding Agents", true)?;
    for (id, label, on) in bridge::agents_shown(app) {
        agents.append(&check(format!("agent:{id}"), &label, on)?)?;
    }

    Menu::with_items(
        app,
        &[
            &MenuItem::with_id(app, "settings", "Settings…", true, None::<&str>)?,
            &PredefinedMenuItem::separator(app)?,
            &agents,
            &PredefinedMenuItem::separator(app)?,
            &MenuItem::with_id(app, "quit", "Quit", true, None::<&str>)?,
        ],
    )
}

/// Icon in the taskbar's notification area (the ^ tray): left click opens Settings, right click the menu below.
/// Its menu items go through `handle` like the island's right-click menu (lib.rs `on_menu_event`).
pub fn tray(app: &AppHandle) -> tauri::Result<()> {
    use tauri::tray::{MouseButton, MouseButtonState, TrayIconBuilder, TrayIconEvent};
    let menu = Menu::with_items(
        app,
        &[
            &MenuItem::with_id(app, "screenshot", "Take Screenshot", true, None::<&str>)?,
            &MenuItem::with_id(app, "dictation", "Start / Stop Dictation", true, None::<&str>)?,
            &MenuItem::with_id(app, "shelf", "Custom Drop", true, None::<&str>)?,
            &PredefinedMenuItem::separator(app)?,
            &MenuItem::with_id(app, "settings", "Settings…", true, None::<&str>)?,
            &PredefinedMenuItem::separator(app)?,
            &MenuItem::with_id(app, "quit", "Quit Dynamic Notch", true, None::<&str>)?,
        ],
    )?;
    let mut tray = TrayIconBuilder::with_id("main").tooltip("Dynamic Notch").menu(&menu).show_menu_on_left_click(false);
    if let Some(icon) = app.default_window_icon() {
        tray = tray.icon(icon.clone());
    }
    tray.on_tray_icon_event(|t, e| {
        if let TrayIconEvent::Click { button: MouseButton::Left, button_state: MouseButtonState::Up, .. } = e {
            handle(t.app_handle(), "settings");
        }
    })
    .build(app)?;
    Ok(())
}

pub fn popup(app: &AppHandle, win: &WebviewWindow) -> tauri::Result<()> {
    win.popup_menu(&build(app)?)
}

pub fn handle(app: &AppHandle, id: &str) {
    let result: Result<(), String> = if let Some((agent, label, on)) = id.strip_prefix("agent:").and_then(|a| bridge::agents_shown(app).into_iter().find(|(i, _, _)| i == a)) {
        let app = app.clone();
        // the confirm dialog blocks, so not on the main (menu) thread
        std::thread::spawn(move || {
            if let Err(e) = bridge::set_agent(&app, &agent, !on) {
                app.dialog().message(e).title(label).kind(MessageDialogKind::Error).blocking_show();
            }
        });
        Ok(())
    } else {
        match id {
            "settings" => {
                let app = app.clone();
                // off the menu thread, like the Claude dialog below
                std::thread::spawn(move || {
                    if let Err(e) = commands::show_settings(&app) {
                        eprintln!("open settings failed: {e}");
                    }
                });
                Ok(())
            }
            "screenshot" => {
                let app = app.clone();
                // off the menu thread: start() builds a window
                std::thread::spawn(move || {
                    if let Err(e) = crate::capture::start(&app) {
                        eprintln!("screenshot: {e}");
                    }
                });
                Ok(())
            }
            "dictation" => {
                crate::dictation::send(crate::dictation::Msg::Toggle);
                Ok(())
            }
            "shelf" => app.emit("open-shelf", ()).map_err(|e| e.to_string()),
            "quit" => {
                app.exit(0);
                Ok(())
            }
            _ => Ok(()),
        }
    };
    if let Err(e) = result {
        eprintln!("menu action {id} failed: {e}");
    }
    emit_settings(app);
}
