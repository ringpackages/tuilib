---
title: Overview
lead: Windows, widgets, menus, a data grid, a tree view and a window manager that run inside the console.
---

## Introduction

TUILib is a Terminal User Interface (TUI) library written in Ring. It provides windows, widgets, menus, tab pages, a data grid, a tree view and a window manager that run inside the console.

It uses the RogueUtil extension (distributed with Ring) for the screen, colors, keyboard and mouse, and works on Windows, Linux, and macOS (in terminals that support xterm mouse reporting, such as GNOME Terminal, Konsole, xterm, iTerm2 and Terminal.app).

## Features

- Event manager with keyboard focus (TAB), mouse clicks, custom handlers and a timer
- Widgets: label, button, text box, multi-line edit box, check box, list box, combo box, rectangle
- Progress bar, spinner, horizontal and vertical scroll bars
- Data grid with column headers, row numbers and in-place cell editing
- Tree view with expandable nodes
- Tab control with child widgets on each page
- Menu bar with drop-down menus, shortcuts, check box items, separators and nested submenus
- Window manager: movable, resizable windows with minimize, maximize and close buttons
- Mouse support (click to focus, select, drag and resize, menu hover)
- The same keyboard and mouse events on Windows, Linux and macOS (`TUIKernel.pollEvent()`)
- Redraws only the changed parts of the screen to reduce flicker


## Where to go next

- [Getting started](getting-started.html): install, screenshots, the first program and notes.
- [Samples](samples.html): the 9 programs of the package.
- API reference: [Kernel and events](api-core.html), [Widgets](api-widgets.html), [Windows, tabs and menus](api-containers.html).

## License

MIT License.
