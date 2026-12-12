matuwall(1)

# NAME

matuwall - Minimal wallpaper picker for Wayland

# SYNOPSIS

*matuwall* [options]

# DESCRIPTION

*matuwall* is a keyboard driven wallpaper picker for Wayland. Select a
thumbnail and press *Enter* to apply it.

By default it opens as a bottom-aligned carousel. *--preview* shows the selected
wallpaper behind the panel without applying it. Only one picker can be open per
Wayland display; a new invocation cancels and replaces the existing one.

# OPTIONS

Options override the loaded configuration for one invocation and do not change
the configuration file. When opposite options are given, the last one wins.
Colors use _"#rrggbb"_, _"#rrggbbaa"_, or _none_; quote hex colors in the shell.

*--background* _COLOR_
	Set _window.background_.

*-b* _BACKEND_, *--backend* _BACKEND_
	Use _sweetbg_, _awww_, _plasma_, _command_, or _auto_. Named backends are
	not probed;
	_auto_ probes when applying the wallpaper and never picks _command_.

*--backend-arg* _ARG_
	Replace the configured _backend.<name>.args_ for this run. Later
	occurrences append in command-line order. Applies to whichever backend
	runs, except _command_. Up to 32 non-empty arguments of up to 255 bytes are accepted.

*--backend-command* _CMD_
	Set _backend.command.apply_ for this run. _CMD_ must contain _{path}_.
	Selects the _command_ backend unless *-b* names another. The last one wins.

*--border* _COLOR_
	Set _colors.border_.

*--border-width* _WIDTH_
	Set _grid.border_width_ to an integer from 0 to 4096. Zero disables borders.

*--carousel*
	Enable the centered carousel.

*--shadow* _COLOR_
	Set _colors.shadow_.

*--shadow-width* _WIDTH_
	Set _grid.shadow_width_ to an integer from 0 to 4096. Zero disables shadows.

*-c* _COLUMNS_, *--columns* _COLUMNS_
	Set the maximum columns to an integer from 1 to 1024. Fewer may be used to
	fit the output.

*--close-on-apply*
	Close after *Enter* applies a wallpaper.

*--close-on-focus-loss*
	Close when keyboard focus leaves Matuwall.

*--config* _PATH_
	Load _PATH_ instead of the standard configuration file. _~_ expands to
	_$HOME_; relative paths use the current directory. The file must exist and
	parse successfully.

*-d* _DIRECTORY_, *--directory* _DIRECTORY_
	Scan _DIRECTORY_ for wallpapers. The first *-d* replaces the configured
	directories, later ones add more, up to 8. _~_ expands to _$HOME_; relative
	paths use the current directory.

*--favorites* _FILE_
	Set _general.favorites_, the file *f* adds to.

*--height* _HEIGHT_
	Set _thumbnail.height_ to an integer from 1 to 16384, or _auto_ to follow
	the aspect of the output's usable area.

*--hook* _COMMAND_
	Replace the configured _hooks.on_apply_ list. Later occurrences append in
	command-line order. Up to 16 non-empty commands of up to 511 bytes are
	accepted.

*--edge* _EDGE_
	Set _grid.edge_ to *auto*, *clip*, *peek*, or *fade*.

*--edge-margin* _MARGIN_
	Set _window.edge_margin_ to an integer from 0 to 4096.

*--list* _FILE_
	Read wallpapers from _FILE_ instead of the directory. _-_ reads stdin. See
	_general.list_ in *matuwall*(5).

*-m* _MARGIN_, *--margin* _MARGIN_
	Set _window.margin_ to an integer from 0 to 4096.

*--navigation-ms* _MS_
	Set _animation.navigation_ms_ to an integer from 0 to 1000. Zero disables
	the transition.

*--no-config*
	Use built-in defaults without loading the standard configuration file.

*--no-close-on-apply*
	Stay open after *Enter* applies a wallpaper. *Escape* closes.

*--no-close-on-focus-loss*
	Keep Matuwall open when keyboard focus leaves.

*--no-carousel*
	Disable the carousel and use the regular grid.

*--no-backend-args*
	Clear the runtime backend args. A later *--backend-arg* starts a new list.

*--no-hooks*
	Clear the runtime hook list. A later *--hook* starts a new list.

*--no-recursive*
	Scan only the top of the wallpaper directory.

*-o* _NAME_, *--output* _NAME_
	Open on the named Wayland output. An unknown name is an error; available
	outputs are reported. Also fills _{output}_ for *--restore*, *--random*,
	*--next* and *--prev*, and picks the output for *--current*.

*-p* _POSITION_, *--position* _POSITION_
	Use _center_, _left_, _right_, _top_, or _bottom_.

*--panel-radius* _RADIUS_
	Set _window.radius_ to an integer from 0 to 4096.

*--print-config*
	Print the resolved configuration as TOML and exit without opening the picker.

*--radius* _RADIUS_
	Set _grid.radius_ to an integer from 0 to 4096.

*--recursive*
	Also scan subdirectories. See _general.recursive_ in *matuwall*(5).

*--ring* _COLOR_
	Set _colors.ring_.

*--ring-width* _WIDTH_
	Set _grid.ring_width_ to an integer from 0 to 4096. Zero disables the ring.

*-r* _ROWS_, *--rows* _ROWS_
	Set the maximum visible rows to an integer from 1 to 1024. Fewer may be used
	to fit the output.

*--sort* _SORT_
	Set _grid.sort_ to *name* or *color*.

*-s* _SPACING_, *--spacing* _SPACING_
	Set _grid.spacing_ to an integer from 0 to 4096.

*--spinner* _COLOR_
	Set _colors.spinner_.

*--tile* _COLOR_
	Set _colors.tile_.

*-w* _WIDTH_, *--width* _WIDTH_
	Set _thumbnail.width_ to an integer from 1 to 16384.

*--zoom-percent* _PERCENT_
	Set _animation.zoom_percent_ to an integer from 0 to 10. Zero disables
	scaling.

*--preview*
	Enable the full-screen live preview.

*--no-preview*
	Disable the full-screen live preview.

*-h*, *--help*
	Show help and exit.

*-V*, *--version*
	Show version information and exit.

*--clear-cache*
	Remove cached thumbnails and exit. Wallpapers and configuration are not
	changed.

*--diagnose*
	Check the current setup and exit. Blocking problems return status 1; warnings
	alone return status 0.

*--restore*
	Apply the remembered wallpaper again and exit, without a window. After
	applies that used _{output}_, each output gets its own back; hooks run once.
	With *--output*, only that one.

*--random*
	Apply a random wallpaper other than the current one and exit.

*--next*, *--prev*
	Apply the wallpaper after or before the remembered one, in grid order, and
	exit. Both wrap around.

*--current*
	Print the remembered wallpaper path and exit. With *--output*, print that
	output's, falling back to the last one applied anywhere. Exits 1 when
	nothing is remembered.

These four combine with other options, but not with each other. They run the
backend and hooks like Enter does. A failed apply exits with status 1.

# KEY BINDINGS

*Arrow keys*, *h* *j* *k* *l*
	Move the selection. A horizontal carousel uses Left/Right; a vertical one
	uses Up/Down. Carousel movement wraps.

*Page Up*, *Page Down*
	Move by one visible page. Disabled in carousel mode.

*Home*, *g*
	Jump to the first tile.

*End*, *G*
	Jump to the last tile.

*r*
	Jump to a random tile other than the selected one.

*f*
	Mark the selected wallpaper as a favorite. A ring flashes out from the
	tile. Marked ones are added to _general.favorites_ when Matuwall closes.

*Backspace*
	Select the wallpaper remembered at launch again. With
	_window.close_on_apply_ = _false_, also apply it if anything was applied
	since.

*Enter*
	Apply the selected wallpaper and exit.

*Escape*
	Cancel and exit.

# MOUSE

Set _input.mouse_ to _true_ to enable mouse input. Hover selects a tile, the
scroll wheel moves the selection, and a left click applies. With preview on,
clicking outside the panel cancels.

# BACKENDS

The default backend is *awww*. Set _general.backend_ to _sweetbg_, _plasma_,
_command_, or _auto_ to change it. _plasma_ runs *plasma-apply-wallpaperimage*. Extra flags come from _backend.<name>.args_ or
*--backend-arg*. The _command_ backend runs _backend.command.apply_ instead.
Backend commands receive the path directly, never through a shell.
Failed applies leave the wallpaper unchanged and exit non-zero.

After a successful apply, _hooks.on_apply_ commands are started without waiting
for them. See *matuwall*(5).

# REMEMBERED SELECTION

After a successful apply, Matuwall remembers the path and selects it on the next
launch if it is still in the wallpaper directory. *--restore*, *--next*, and
*--prev* start from it. An apply that used _{output}_ is also remembered for
that output; an apply to every output forgets those.

# DIAGNOSTICS

*matuwall --diagnose* checks configuration, the wallpaper directory, Wayland,
backends, hooks, remembered selection, and data paths without opening the picker
or changing state. Invalid command-line usage exits with status 2.

If no wallpaper directory can be opened, the picker shows a warning glyph
and exits with status 1 when dismissed. The error is also written to standard
error and the log.

# LOGGING

Diagnostics are written to _$XDG_STATE_HOME/matuwall/matuwall.log_, or
_~/.local/state/matuwall/matuwall.log_. The log is limited to 256 KiB and keeps
two rotated copies. Paths may appear in it, but hook arguments are not logged.
*--print-config*, *--diagnose*, and *--current* do not write it.

# CONFIGURATION

Matuwall reads _$XDG_CONFIG_HOME/matuwall/config.toml_, or
_~/.config/matuwall/config.toml_. A missing file uses built-in defaults. See
*matuwall*(5).

# FILES

_$XDG_CONFIG_HOME/matuwall/config.toml_, _~/.config/matuwall/config.toml_
	Per-user configuration.

_$XDG_STATE_HOME/matuwall/last-selection_, _~/.local/state/matuwall/last-selection_
	Last successfully applied wallpaper.

_$XDG_STATE_HOME/matuwall/last-selection-outputs_, _~/.local/state/matuwall/last-selection-outputs_
	Last applied wallpaper per output, for applies that used _{output}_.

_$XDG_STATE_HOME/matuwall/matuwall.log_, _~/.local/state/matuwall/matuwall.log_
	Diagnostic log.

_$XDG_CACHE_HOME/matuwall/colors_, _~/.cache/matuwall/colors_
	Learned wallpaper colors for _grid.sort_ = _color_.

# SEE ALSO

*matuwall*(5), *sweetbg*(1)
