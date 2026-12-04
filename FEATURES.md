# Feature matrix

| Feature | Status | Notes |
|---|---|---|
| Compact/expanded island | Included | Expand/collapse button, responsive layout |
| Smooth animation | Included | CSS transitions and timer/telemetry updates |
| CPU, RAM, storage | Live | Rust backend via `sysinfo` |
| Battery, GPU, temperature, network | Provider required | Add Windows APIs and hardware-specific support |
| Media controls and track info | UI scaffold | Implement Global System Media Transport Controls |
| Volume/brightness | UI scaffold | Slider is not connected to system settings |
| Wi-Fi, Bluetooth, microphone, battery saver | Shortcut UI | Opens guidance; actual toggles need Windows APIs/permissions |
| Notifications, USB, downloads | UI scaffold | Windows toast/device events or app/browser hooks required |
| Focus timer | Working | Start, pause, reset, configurable intervals |
| Gaming overlay / FPS | UI scaffold | FPS requires a game capture/overlay provider |
| Clipboard | Read-on-demand | Browser clipboard permission; no automatic history scraping |
| EDDIE / wake phrase | Connection scaffold | Add endpoint + speech provider and microphone permission |
| Themes/settings | Included | Accent themes; persisted settings can be added |
| Tray/startup | Architecture note | Add Tauri tray plugin and autostart plugin when desired |
