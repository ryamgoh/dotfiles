-- ~/.config/caelestia/hypr-vars.lua
-- Only put what you want to change. Everything else keeps Caelestia defaults.

return {
    ------------------
    ---- APPS --------
    ------------------
    terminal      = "kitty",
    browser       = "zen-browser",   -- common package/binary name; try "zen" if this fails
    fileExplorer  = "nautilus",
    -- editor     = "codium",       -- change if you prefer something else (nvim, code, etc.)
    -- audioSettings = "pwvucontrol",
    kbLauncher    = "SUPER + Space",
    kbCloseWindow = "SUPER + C",
    kbTerminal    = "SUPER + Return",   -- Super + Enter → open terminal
    kbMoveWinToWs = "SUPER + SHIFT",

    ------------------
    ---- LOOK --------
    ------------------
    -- Gaps (your old config used 4/4; Caelestia defaults are larger)
    windowBorderSize           = 1,      -- 0 = no border
    windowRounding             = 10,     -- corner radius
    windowGapsIn         = 5,
    windowGapsOut        = 10,
    workspaceGaps        = 10,
    singleWindowGapsOut  = 10,

    -- Blur / shadows / rounding (optional performance tweaks)
    -- blurEnabled          = true,
    -- blurSize             = 8,
    -- blurPasses           = 2,
    -- windowRounding       = 15,
    -- windowOpacity        = 0.95,

    -- Cursor
    -- cursorTheme          = "sweet-cursors",
    -- cursorSize           = 24,

    ------------------
    ---- KEYBINDS ----
    ------------------
    -- These are the *modifier* prefixes. The actual number keys are added automatically.
    -- kbGoToWs             = "SUPER",
    -- kbMoveWinToWs        = "SUPER + ALT",

    -- App launchers (defaults shown for reference)
    -- kbTerminal           = "SUPER + T",
    -- kbBrowser            = "SUPER + W",
    -- kbFileExplorer       = "SUPER + E",
    -- kbEditor             = "SUPER + C",

    -- Other useful ones people often change
    -- kbLock               = "SUPER + L",
    -- kbScreenshotRegion   = "SUPER + SHIFT + ALT + S",
    -- kbClipboard          = "SUPER + V",
}
