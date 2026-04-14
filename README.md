# rsvg-convert Oh My Zsh Plugin

A lightweight Oh My Zsh plugin to simplify SVG to PNG conversions using `rsvg-convert`.

## Features

- `rsvg_help`: Display usage information.
- `rsvg_png <file> [flags]`: Convert an SVG to a standard PNG.
- `rsvg_highres <file> [flags]`: Convert an SVG to a high-resolution (300 DPI) PNG.
- `rsvg_batch <dir>`: Batch convert all `.svg` files in a directory to `.png`.

## Installation

1. Clone this repository into your Oh My Zsh custom plugins directory:
   ```bash
   git clone https://github.com/jmcombs/omz-plugin-rsvg.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/rsvg
   ```

2. Add `rsvg` to your `plugins` list in your `.zshrc`:
   ```bash
   plugins=(... rsvg)
   ```

3. Restart your terminal or run `source ~/.zshrc`.

## Requirements

- `rsvg-convert` (part of the `librsvg` package) must be installed and available in your `$PATH`.

## License

MIT
