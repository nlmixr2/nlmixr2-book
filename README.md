# The nlmixr2 and rxode2 Guide

A comprehensive guide to open-source pharmacometric modeling in R using the nlmixr2 and rxode2 ecosystem.

[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc-sa/4.0/)
[![Quarto](https://img.shields.io/badge/Made%20with-Quarto-blue.svg)](https://quarto.org)

## About This Book

This book provides comprehensive documentation for the nlmixr2 and rxode2 packages, covering everything from basic installation to advanced pharmacometric modeling techniques. It's designed for pharmacometricians with experience ranging from limited to extensive.

**Read the book online**: [https://nlmixr2.github.io/nlmixr2-book/](https://nlmixr2.github.io/nlmixr2-book/)

## Book Contents

### Part I: Getting Started
- Introduction to pharmacometric modeling
- Installation (Windows, macOS, Linux)
- Quickstart tutorial
- Ecosystem overview

### Part II: rxode2 - Simulation Engine
- rxode2 introduction and syntax
- Event tables and dosing regimens
- Solving ODEs
- Model types (compartmental, PK/PD)
- Variability (BSV, IOV, RUV)
- Complete simulation workflows
- Advanced features

### Part III: nlmixr2 - Parameter Estimation
- Model specification
- Estimation methods (FOCEI, SAEM, FOCEi, etc.)
- Data preparation
- Running models
- Model diagnostics
- Model comparison
- Covariate modeling

### Part IV: Advanced Topics
- Complex models (TMDD, indirect response)
- Parallel computing
- Bootstrap and uncertainty quantification
- Optimal design
- Model-based simulations
- Performance optimization

### Part V: The nlmixr2 Ecosystem
- Package overview
- babelmixr2 (NONMEM/Monolix integration)
- Visualization tools (ggPMX, xpose.nlmixr2)
- shinyMixR (interactive interface)
- Reporting tools (nlmixr2rpt)
- Workflow management (nlmixr2targets)

### Part VI: Case Studies
- PK modeling
- PK/PD modeling
- Time-to-event analysis
- Cross-platform translation

### Appendices
- Troubleshooting
- Comparison with NONMEM
- Function reference
- Glossary

## Building the Book Locally

### Prerequisites

1. **R** (version 4.6, as recorded in `renv.lock`)
2. **Quarto** (version 1.7 or later; the published book is built with 1.11.9)
   - Download from [https://quarto.org/docs/get-started/](https://quarto.org/docs/get-started/)
3. A compiler toolchain, to build the development packages (Rtools on Windows, Xcode command line tools and gfortran on macOS)

### Build Instructions

#### Clone the Repository

```bash
git clone https://github.com/nlmixr2/nlmixr2-book.git
cd nlmixr2-book
```

#### Install the Book's Packages

The book has its own package library, managed with **renv**. `renv.lock` pins the version of every package, including the GitHub commit of each development version from the **nlmixr2** organization. Starting R in this directory activates the library; install it once with:

```r
renv::restore()
```

Several packages are compiled from source, so this can take a while. After updating packages, run `renv::snapshot()` and commit `renv.lock`.

#### Render the Book

**HTML version:**
```bash
quarto render
```

**PDF version:**
```bash
quarto render --to pdf
```

**Both formats:**
```bash
quarto render --to all
```

The rendered book will be in the `_book/` directory.

#### Preview While Editing

```bash
quarto preview
```

This starts a local web server and automatically rebuilds on file changes.

### Saved Model Fits

Most chapters that fit models assign the fits with `:=` from **nlmixr2save**, which saves each fit in `_fits/` and reloads it while the model, data and options are unchanged. The folder is named after the **rxode2** and **nlmixr2est** versions, so a chapter that runs after either is upgraded refits its models. A full `quarto render` still skips chapters whose source has not changed; delete `_freeze/` to run them all, and `_fits/` as well to refit every model. Neither directory is in git.

### Build Options

The book uses frozen computation by default to speed up builds. To re-run all code:

```bash
quarto render --execute-daemon-restart
```

To render a single chapter:

```bash
quarto render chapters/01-introduction.qmd
```

## Project Structure

```
nlmixr2-book/
├── _quarto.yml           # Book configuration
├── index.qmd             # Homepage
├── chapters/             # Book chapters
│   ├── 01-introduction.qmd
│   ├── 02-installation.qmd
│   ├── 03-quickstart.qmd
│   └── ...
├── references.bib        # Bibliography
├── references.qmd        # References chapter
├── custom.scss           # Custom styling (light mode)
├── custom-dark.scss      # Custom styling (dark mode)
└── _book/               # Rendered output (generated)
```

## Contributing

We welcome contributions! Here's how you can help:

### Reporting Issues

Found a typo, error, or have a suggestion? Please [open an issue](https://github.com/nlmixr2/nlmixr2-book/issues).

### Contributing Content

1. **Fork the repository**
2. **Create a branch** for your changes
   ```bash
   git checkout -b fix-typo-chapter-5
   ```
3. **Make your changes**
   - Edit `.qmd` files in the `chapters/` directory
   - Follow existing formatting and style
   - Test locally with `quarto preview`
4. **Commit your changes**
   ```bash
   git add chapters/05-rxode2-syntax.qmd
   git commit -m "Fix typo in rxode2 syntax chapter"
   ```
5. **Push and create a pull request**
   ```bash
   git push origin fix-typo-chapter-5
   ```

### Style Guidelines

- **Code examples**: Should be fully executable
- **Callouts**: Use Quarto callout blocks for tips, warnings, notes
- **Cross-references**: Use `@sec-label` for chapter/section references
- **Citations**: Add to `references.bib` and cite with `@key`
- **Accessibility**: Provide alt text for images, descriptive link text

## Writing Quarto Documents

### Basic Syntax

````markdown
# Chapter Title {#sec-label}

## Section

Regular text with **bold** and *italic*.

### Code Example

```{r}
#| eval: false
library(nlmixr2)
model <- function() {
  ini({ tka <- 0.45 })
  model({ ka <- exp(tka) })
}
```

### Callouts

::: {.callout-tip}
This is a tip!
:::

::: {.callout-warning}
This is a warning!
:::

### Cross-References

See @sec-label for more details.
````

### Useful Quarto Features

- **Code folding**: Add `#| code-fold: true`
- **Figure captions**: Add `#| fig-cap: "Description"`
- **Table formatting**: Use `knitr::kable()` or gt package
- **Math**: Use LaTeX: `$\alpha + \beta$` or `$$\frac{dA}{dt} = -k \cdot A$$`

## Development Workflow

### Daily Development

```bash
# Start preview server
quarto preview

# Edit files in your text editor
# Changes auto-reload in browser

# When satisfied, commit changes
git add .
git commit -m "Update chapter on covariate modeling"
git push
```

### Before Submitting PR

1. **Render the entire book** to check for errors:
   ```bash
   quarto render
   ```

2. **Check links** are not broken

3. **Review changes** in the rendered output

4. **Run spell check** (if available in your editor)

## Technical Details

### Computation Cache

The book uses Quarto's freeze feature to cache computations:

- `freeze: auto` - Only re-run code when source changes
- Cache stored in `_freeze/` directory
- Speeds up iterative builds dramatically

To force re-execution:
```bash
rm -rf _freeze
quarto render
```

### Custom Styling

The book uses custom SCSS for theming:

- `custom.scss` - Light mode colors, fonts, spacing
- `custom-dark.scss` - Dark mode overrides

To modify styling, edit these files and rebuild.

## Deployment

### GitHub Pages

The book is automatically deployed to GitHub Pages via GitHub Actions:

1. Push to `main` branch
2. GitHub Action runs `quarto render`
3. Output pushed to `gh-pages` branch
4. Available at [https://nlmixr2.github.io/nlmixr2-book/](https://nlmixr2.github.io/nlmixr2-book/)

### Manual Deployment

```bash
# Render book
quarto render

# Deploy to GitHub Pages
quarto publish gh-pages
```

## Getting Help

- **Book content questions**: [Open an issue](https://github.com/nlmixr2/nlmixr2-book/issues)
- **nlmixr2/rxode2 questions**: [nlmixr2 Discussions](https://github.com/nlmixr2/nlmixr2/discussions)
- **Quarto questions**: [Quarto Discussions](https://github.com/quarto-dev/quarto-cli/discussions)

## License

This book is licensed under [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/).

You are free to:
- **Share** - Copy and redistribute in any medium or format
- **Adapt** - Remix, transform, and build upon the material

Under the following terms:
- **Attribution** - Give appropriate credit
- **NonCommercial** - Not for commercial purposes
- **ShareAlike** - Distribute under same license

The nlmixr2 and rxode2 packages themselves are licensed under GPL-3.

## Citation

To cite this book:

```
The nlmixr2 Development Team (2024). The nlmixr2 and rxode2 Guide:
A Comprehensive Guide to Open-Source Pharmacometric Modeling in R.
https://nlmixr2.github.io/nlmixr2-book/
```

BibTeX:
```bibtex
@book{nlmixr2book,
  title = {The nlmixr2 and rxode2 Guide: A Comprehensive Guide to Open-Source Pharmacometric Modeling in R},
  author = {{The nlmixr2 Development Team}},
  year = {2024},
  url = {https://nlmixr2.github.io/nlmixr2-book/},
  note = {Version 1.0}
}
```

## Acknowledgments

This book is a community effort by the nlmixr2 development team and contributors:

- **Matthew Fidler** - Lead developer, rxode2
- **Richard Hooijmaijers** - Core developer, nlmixr2
- **Rik Schoemaker** - Core developer, nlmixr2
- **Justin Wilkins** - Documentation and ecosystem
- **Yuan Xiong** - Core developer
- **Wenping Wang** - Original nlmixr creator
- And many other contributors

Special thanks to:
- The R community for creating an amazing ecosystem
- Users providing feedback and reporting issues
- Everyone advancing open-source pharmacometrics

## Contact

- **Website**: [https://nlmixr2.org](https://nlmixr2.org)
- **GitHub**: [https://github.com/nlmixr2](https://github.com/nlmixr2)
- **Email**: maintainer@nlmixr2.org

---

**Built with [Quarto](https://quarto.org) | Powered by [R](https://www.r-project.org)**
