---
title: Kernel and events
lead: The terminal layer, the event loop and the events.
---

## Constants

| Constant | Value | Description |
|----------|-------|-------------|
| `TUI_EVENT_KEYBOARD` | "keyboard" | Keyboard event type (`TUIEvent.cType`) |
| `TUI_EVENT_MOUSE` | "mouse" | Mouse event type |
| `TUI_MENUITEM_NORMAL` | "normal" | Normal menu item (`TUIMenuItem.cItemType`) |
| `TUI_MENUITEM_CHECKBOX` | "checkbox" | Check box menu item |
| `TUI_MENUITEM_SEPARATOR` | "separator" | Separator line |
| `TUI_MENUITEM_SUBMENU` | "submenu" | Item that opens a submenu |
| `TUI_MOUSE_PRESS` | 1 | Mouse button pressed (`TUIEvent.nAction`) |
| `TUI_MOUSE_RELEASE` | 2 | Mouse button released |
| `TUI_MOUSE_MOVE` | 3 | Mouse moved without a button |
| `TUI_MOUSE_DRAG` | 4 | Mouse moved with a button down |
| `TUI_MOUSE_WHEELUP`, `TUI_MOUSE_WHEELDOWN` | 5, 6 | Mouse wheel (Linux/macOS) |
| `TUI_BUTTON_NONE`, `TUI_BUTTON_LEFT`, `TUI_BUTTON_RIGHT`, `TUI_BUTTON_MIDDLE` | 0, 1, 2, 3 | Mouse button (`TUIEvent.nButton`) |
| `TUI_KEY_BACKSPACE`, `TUI_KEY_TAB` | 8, 9 | Key codes |
| `TUI_ESCAPE_WAIT` | 30 | Linux/macOS: milliseconds to wait for the rest of an escape sequence before reporting ESC |


## TUIKernel Class

Terminal abstraction layer over RogueUtil. Creating the kernel hides the cursor and disables the echo of typed characters (on Linux/macOS it also switches the terminal to read the keys one by one).

### Screen and Colors

| Method | Description |
|--------|-------------|
| `clear()` | Clear the screen |
| `getRows()` / `getCols()` | Terminal size (rows and columns) |
| `gotoXY(nX, nY)` | Move the cursor |
| `printAt(nX, nY, cText)` | Print text at a position |
| `setTermColor(nFg, nBg)` | Set the foreground and background colors (all 16 colors on every platform; on Linux/macOS it sends the ANSI codes because RogueUtil supports only 8 background colors there) |
| `resetTermColor()` | Reset the colors |
| `setDefaultColors(nFg, nBg)` | Colors used by `clearRegion()` (default: white on black) |
| `setCursorVisible(lVisible)` | Show or hide the cursor |
| `setTitle(cTitle)` | Set the console window title |
| `restoreTerminal()` | Disable the mouse, clear the screen and restore the colors, cursor, echo and terminal settings (call it before the program ends) |
| `flush()` | Send the buffered output to the terminal (Linux/macOS buffer the output; `sleep()` and the event loops flush it) |

### Drawing

| Method | Description |
|--------|-------------|
| `drawRect(nX, nY, nSizeW, nSizeH)` | Draw a box using `+`, `-` and `\|` (the inside is filled with spaces) |
| `drawBox(nX, nY, nSizeW, nSizeH, nChar)` | Draw a box border using one character code |
| `fillRect(nX, nY, nSizeW, nSizeH, nChar)` | Fill an area with one character code |
| `fixedWidth(cText, nSize)` | Return the text padded with spaces or cut to exactly `nSize` characters |
| `rectanglesIntersect(nX1, nY1, nW1, nH1, nX2, nY2, nW2, nH2)` | Check if two rectangles intersect |

### Keyboard, Mouse and Time

| Method | Description |
|--------|-------------|
| `pollEvent()` | Return the next keyboard or mouse event (`TUIEvent`), or `NULL` if there is no input (doesn't wait) |
| `checkKeyHit()` | Return true if input (keyboard or mouse) is waiting |
| `getKey()` | Wait for a key and return its code (mouse events are skipped) |
| `getChar()` / `nbGetch()` | RogueUtil `getch()` and non-blocking `getch()` (raw bytes; prefer `pollEvent()`) |
| `waitForKey(cMessage)` | Print a message and wait for any key |
| `enableEcho()` / `disableEcho()` | Show or hide the typed characters |
| `enableMouse()` / `disableMouse()` | Enable or disable mouse events (`lMouseEnabled`); on Linux/macOS this also switches to/from the alternate screen and clears it |
| `sleep(nMilliseconds)` | Flush the output and wait |

```ring
# Custom event loop
while true
	oAppEvent = oAppKernel.pollEvent()
	if oAppEvent = NULL
		oAppKernel.sleep(1)
		loop
	ok
	if oAppEvent.cType = TUI_EVENT_KEYBOARD
		if oAppEvent.nKey = KEY_ESCAPE exit ok
	but oAppEvent.nAction = TUI_MOUSE_PRESS and oAppEvent.nButton = TUI_BUTTON_LEFT
		oAppKernel.printAt(oAppEvent.nX, oAppEvent.nY, "*")
	ok
end
```

On Windows the mouse is read from the console state, and the changes are reported as press, release, move and drag events. On Linux/macOS the terminal sends the keys and the mouse reports as escape sequences: `pollEvent()` decodes them (function keys, Home/End, Page Up/Down, Insert/Delete, keys with modifiers, and the SGR, urxvt and X10 mouse reports), so mouse movements never reach the widgets as typed keys and unknown sequences are ignored instead of being read as ESC.

### Screen Widgets

Screen widgets are redrawn when a menu closes over them (used by the menu bar).

| Method | Description |
|--------|-------------|
| `registerScreenWidget(oWidget)` | Register a widget |
| `unregisterScreenWidget(oWidget)` | Remove a widget |
| `clearScreenWidgets()` | Remove all the widgets |
| `clearRegion(nRegionX, nRegionY, nRegionW, nRegionH)` | Fill an area with the default background color |
| `redrawRegion(nRegionX, nRegionY, nRegionW, nRegionH)` | Redraw the visible screen widgets that intersect an area |


## TUIEventManager Class

The main event loop. Create it with `new TUIEventManager(oKernel)`.

| Method | Description |
|--------|-------------|
| `registerWidget(oWidget)` | Add a widget to the TAB order and mouse handling |
| `unregisterWidget(oWidget)` | Remove a widget |
| `clearWidgets()` | Remove all the widgets and clear the focus |
| `setFocus(oWidget)` | Focus a widget (`NULL` to clear the focus) |
| `focusNext()` | Move the focus to the next visible, focusable widget |
| `setMenuBar(oMenuBar)` | Use a menu bar (F2 or a click opens it); `NULL` removes it |
| `setTabControl(oTabControl)` | Use a tab control (F3 switches pages, TAB moves between the page widgets); `NULL` removes it |
| `setStatusBar(oLabel)` | Use a label as the status bar; `NULL` removes it |
| `setStatus(cText)` | Show a text in the status bar |
| `setOnKeyboard(cHandler)` | Custom keyboard handler `func oEvent { ... }`; return true when the key is handled |
| `setOnMouse(cHandler)` | Custom mouse handler (left click), same as `setOnKeyboard()` |
| `setOnTimer(cHandler, nInterval)` | Call a handler `func { ... }` every `nInterval` loop iterations (each iteration waits at least 1 ms); 0 disables it |
| `addEventListener(cEventType, cHandler)` | Call `func oEvent { ... }` after each event of this type |
| `run()` | Run the loop until ESC is pressed (or `stop()` is called) |
| `stop()` | End the loop |
| `drawAll()` | Draw the visible widgets, the menu bar, the tab control and the status bar |
| `findWidgetAt(nMouseX, nMouseY)` | Return the registered widget at a position (`NULL` if none) |

Only left button presses are clicks (mouse moves and releases are ignored). The loop handles the keys in this order: ESC (removes the focus from a tab page widget, otherwise ends the loop), F2 (menu bar), F3 (next tab page), the custom keyboard handler, TAB (next widget), then the focused widget.

The `oFocusedWidget` attribute holds the focused widget.


## TUIEvent Class

| Attribute | Description |
|-----------|-------------|
| `cType` | `TUI_EVENT_KEYBOARD` or `TUI_EVENT_MOUSE` |
| `nKey` | Key code (keyboard events) |
| `cChar` | Character (keyboard events) |
| `nX`, `nY` | Mouse position |
| `nAction` | Mouse action (`TUI_MOUSE_*`) |
| `nButton` | Mouse button (`TUI_BUTTON_*`) |
| `oTarget` | Target widget |
| `vData` | Extra data (true for a left click) |


