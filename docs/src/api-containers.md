---
title: Windows, tabs and menus
lead: Frames and windows, tab controls, menu bars and the window manager.
---

## TUIFrame and TUIWindow Classes

`TUIFrame` is a container with a background; `TUIWindow` adds a border and a title: `new TUIWindow(oKernel, nX, nY, nWidth, nHeight, cTitle)`.

Children keep their own screen positions.

| Method | Description |
|--------|-------------|
| `addChild(oWidget)` / `removeChild(oWidget)` | Add or remove a child widget |
| `clearChildren()` | Remove all the children |
| `draw()` | Draw the frame and its visible children |
| `drawBackground()` | Draw only the background (`TUIFrame`) |
| `redrawRegion(nRegionX, nRegionY, nRegionW, nRegionH)` | Redraw the background and children inside an area (`TUIFrame`) |
| `getIntersectingWidgets(nRegionX, nRegionY, nRegionW, nRegionH)` | Return the visible children inside an area (`TUIFrame`) |

Attributes: `cTitle`, `nBorderColor` (`TUIWindow`), `cBgChar` (background character).

## TUITabControl and TUITabPage Classes

Tabbed pages. The tab bar is on the first row; the page content starts two rows below. Keys: Left, Right, Home, End; click a tab to select it.

| Member | Description |
|--------|-------------|
| `addPage(cTitle)` | Add a page; returns the `TUITabPage` |
| `removePage(nPageIndex)` | Remove a page |
| `setActivePage(nPageIndex)` | Select a page (1-based) and draw the control |
| `nextPage()` / `previousPage()` | Select the next/previous page (wraps around) |
| `getActivePage()` | Return the active page |
| `TUITabPage.addChild(oWidget, nRelX, nRelY)` | Add a widget at a position relative to the page content |
| `TUITabPage.removeChild(oWidget)` | Remove a widget |

Colors: `nTabFgColor`, `nTabBgColor`, `nActiveTabFgColor`, `nActiveTabBgColor`, `nContentFgColor`, `nContentBgColor`, `nBorderFgColor`.

## TUIMenuBar, TUIMenu and TUIMenuItem Classes

Menu bar: `new TUIMenuBar(oKernel, nX, nY, nWidth)`. Use it with `TUIEventManager.setMenuBar()`; F2 or a click opens the menus. Keys: arrows, Enter/Space, ESC. Moving the mouse over an open menu selects the item under it.

| TUIMenuBar Method | Description |
|-------------------|-------------|
| `createMenu(cTitle)` | Create and add a menu; returns it |
| `addMenu(oMenu)` | Add a menu |
| `getMenuByTitle(cTitle)` | Return a menu (`NULL` if not found) |
| `activate()` / `deactivate()` | Select the first menu title / close the menus |
| `openMenu(nMenuIndex)` / `closeMenu()` | Open or close a menu |
| `runMenuLoop()` | Handle the keyboard and mouse until the menus close |

| TUIMenu Method | Description |
|----------------|-------------|
| `new TUIMenu(oKernel)` | Create a menu (for submenus) |
| `addNormalItem(cText, cHandler)` | Add an item; the handler is `func oItem { ... }` |
| `addCheckboxItem(cText, lChecked, cHandler)` | Add a check box item (the handler sees the new `oItem.lChecked`) |
| `addSeparator()` | Add a separator |
| `addSubmenu(cText, oSubmenu)` | Add an item that opens a submenu |
| `addItem(oItem)` | Add a `TUIMenuItem` |
| `getItemAt(nItemIndex)` / `getItemById(cID)` / `getSelectedItem()` | Return an item (`NULL` if not found) |
| `show(nX, nY)` / `hide()` | Show or hide the menu |

The `add...Item()` methods return the new item, so `setShortcut()` can be chained:

```ring
oAppFileMenu = oAppMenuBar.createMenu("File")
oAppFileMenu.addNormalItem("Save", func oItem { ? "Save" }).setShortcut("Ctrl+S")
```

| TUIMenuItem Method | Description |
|--------------------|-------------|
| `setText(cValue)` | Item text |
| `setShortcut(cKeys)` | Shortcut text shown at the right side (display only) |
| `setChecked(lValue)` / `toggle()` | Check box state |
| `setEnabled(lValue)` | Enable or disable the item |
| `setOnClick(cHandler)` | Click handler |
| `setSubmenu(oMenu)` | Make the item open a submenu |
| `setId(cIDValue)` | Identifier (see `getItemById()`) |

The `set...()` methods and `toggle()` return `self`.

## TUIManagedWindow and TUIWindowManager Classes

Movable, resizable windows on a desktop. `TUIWindowManager` has its own loop: drag a title bar to move a window, drag the right edge, bottom edge or the `=#` corner to resize, click `[_]`, `[O]` or `[X]`, F12 cycles the windows and ESC ends the loop.

```ring
oAppWM = new TUIWindowManager(oAppKernel)
oAppWin = new TUIManagedWindow(oAppKernel, 3, 3, 40, 12, "Information")
oAppLabel = new TUILabel(oAppKernel, 0, 0, 30, 1)
oAppLabel.setText("Hello")
oAppLabel.nBgColor = BLACK
oAppWin.addChild(oAppLabel, 1, 0)		# Position relative to the content area
oAppWM.addWindow(oAppWin)
oAppWM.run()
```

| TUIManagedWindow Member | Description |
|-------------------------|-------------|
| `addChild(oWidget, nRelX, nRelY)` / `removeChild(oWidget)` | Add or remove a child widget (TAB moves between them) |
| `setTitle(cTitle)` | Window title |
| `minimize()` / `maximize()` / `restore()` / `close()` | Window state |
| `getContentX()` / `getContentY()` / `getContentWidth()` / `getContentHeight()` | Content area |
| `setOnClose`, `setOnMinimize`, `setOnMaximize`, `setOnRestore`, `setOnMove`, `setOnResize` | Handlers `func oWindow { ... }` |
| `lShowMinimize`, `lShowMaximize`, `lShowClose` | Show the title bar buttons (default: true) |
| `nMinWidth`, `nMinHeight` | Minimum size (default: 20 x 6) |

Colors: `nTitleFgColor`, `nActiveTitleBgColor`, `nInactiveTitleBgColor`, `nBorderFgColor`, `nBorderBgColor`, `nContentBgColor`.

| TUIWindowManager Method | Description |
|-------------------------|-------------|
| `addWindow(oWin)` / `removeWindow(oWin)` | Add a window (on top) or remove it |
| `bringToFront(nWinIndex)` / `cycleWindows()` | Change the window order |
| `getActiveWindow()` | Return the top window (`NULL` if none) |
| `addDesktopWidget(oWidget)` / `removeDesktopWidget(oWidget)` | Widgets drawn on the desktop (title bar, task bar, etc.) |
| `setDesktopColors(nFg, nBg)` / `setDesktopPattern(cPattern)` | Desktop colors and fill pattern |
| `setOnExit(cHandler)` | Handler `func { ... }` called when the loop ends |
| `run()` / `stop()` | Run or end the loop |
| `drawAll()` | Draw the desktop and the windows |


