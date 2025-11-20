# Contributing to The nlmixr2 and rxode2 Guide

Thank you for your interest in contributing to this book! This guide will help you get started.

## Ways to Contribute

### 1. Report Issues

Found a typo, error, or unclear explanation? Please [open an issue](https://github.com/nlmixr2/nlmixr2-book/issues) with:

- **Location**: Chapter number and section
- **Issue type**: Typo, technical error, unclear explanation, etc.
- **Description**: What's wrong and (optionally) how to fix it

### 2. Suggest Improvements

Have ideas for new content or better explanations? Open an issue with:

- **Proposal**: What you'd like to add or change
- **Rationale**: Why this would improve the book
- **Scope**: How much work is involved

### 3. Submit Content

Ready to contribute content? Follow the workflow below.

## Contribution Workflow

### Step 1: Fork and Clone

```bash
# Fork the repository on GitHub (click "Fork" button)

# Clone your fork
git clone https://github.com/YOUR-USERNAME/nlmixr2-book.git
cd nlmixr2-book

# Add upstream remote
git remote add upstream https://github.com/nlmixr2/nlmixr2-book.git
```

### Step 2: Create a Branch

```bash
# Update your main branch
git checkout main
git pull upstream main

# Create a feature branch
git checkout -b fix-chapter-5-typo
```

Branch naming conventions:
- `fix-*` for bug fixes
- `add-*` for new content
- `improve-*` for enhancements
- `docs-*` for documentation changes

### Step 3: Make Changes

Edit `.qmd` files in the `chapters/` directory using your favorite text editor.

**Testing your changes:**

```bash
# Preview the book
quarto preview

# Or render a single chapter
quarto render chapters/05-rxode2-introduction.qmd
```

### Step 4: Commit Changes

```bash
# Stage your changes
git add chapters/05-rxode2-introduction.qmd

# Commit with a descriptive message
git commit -m "Fix typo in rxode2 introduction chapter"
```

**Good commit messages:**
- Start with a verb: "Fix", "Add", "Update", "Remove"
- Be specific: "Fix typo in section 5.3" not "Fix typo"
- Reference issues: "Closes #42"

### Step 5: Push and Create PR

```bash
# Push to your fork
git push origin fix-chapter-5-typo
```

Then on GitHub:
1. Navigate to your fork
2. Click "Compare & pull request"
3. Fill out the PR template
4. Submit!

## Content Guidelines

### Writing Style

- **Audience**: Pharmacometricians with varied experience levels
- **Tone**: Professional but accessible
- **Perspective**: Use "we" and "you" appropriately
- **Clarity**: Prefer simple explanations; add complexity gradually

### Code Examples

All code examples should:

```{r}
#| eval: false
# Be fully executable
library(nlmixr2)

# Include comments explaining key steps
model <- function() {
  ini({
    tka <- 0.45  # Typical absorption rate
  })
  model({
    ka <- exp(tka + eta.ka)
  })
}

# Work with minimal dependencies
```

### Formatting Standards

#### Headings

```markdown
# Chapter Title {#sec-label}

## Major Section

### Subsection

#### Minor Point
```

#### Cross-References

```markdown
See @sec-installation for setup instructions.
Chapter @sec-rxode2-syntax covers the model syntax.
```

#### Code Blocks

````markdown
```{r}
#| eval: false
#| code-fold: false
# Your code here
```
````

Common chunk options:
- `eval: false` - Don't run (for examples)
- `code-fold: true` - Collapsible code
- `fig-cap: "Caption"` - Figure caption
- `warning: false` - Suppress warnings

#### Callouts

```markdown
::: {.callout-tip}
## Pro Tip
This is helpful advice.
:::

::: {.callout-warning}
## Watch Out
This is a common pitfall.
:::

::: {.callout-note}
## Additional Information
This provides extra context.
:::
```

#### Tables

Use markdown tables:

```markdown
| Column 1 | Column 2 | Column 3 |
|----------|----------|----------|
| Value 1  | Value 2  | Value 3  |
| Value 4  | Value 5  | Value 6  |
```

Or knitr for R output:

```{r}
#| eval: false
knitr::kable(data.frame(
  Parameter = c("CL", "V"),
  Estimate = c(10.5, 80.2)
))
```

#### Math

Inline: `$\alpha + \beta = \gamma$`

Display:
```markdown
$$
\frac{dA}{dt} = -k_e \cdot A
$$
```

### References and Citations

#### Adding References

1. Add entry to `references.bib`:

```bibtex
@article{key2024,
  title = {Title},
  author = {Author, A.},
  journal = {Journal},
  year = {2024}
}
```

2. Cite in text:

```markdown
As shown by @key2024, nlmixr2 is fast.

This is well established [@key2024; @otherkey2023].
```

### Images

```markdown
![Caption text](path/to/image.png){#fig-label}

Reference later: @fig-label shows...
```

## Testing Checklist

Before submitting a PR:

- [ ] Book renders without errors: `quarto render`
- [ ] No broken cross-references
- [ ] Code examples are executable (or marked `eval: false`)
- [ ] Spelling checked
- [ ] Links are valid
- [ ] Images have alt text
- [ ] Changes render correctly in browser

## Review Process

1. **Automated checks**: GitHub Actions will run `quarto render`
2. **Maintainer review**: Content and technical accuracy
3. **Revisions**: Address any requested changes
4. **Merge**: Once approved, your contribution is merged!

## Content Scope

### In Scope

- Installation and setup help
- Tutorial improvements
- Code example fixes and additions
- Clarifications and additional explanations
- New sections on relevant topics
- Typo and grammar fixes

### Out of Scope

- Non-nlmixr2/rxode2 content
- Promotional content
- Extensive diversions from pharmacometrics
- Duplicate content from official docs (link instead)

## Code of Conduct

We are committed to providing a welcoming and inclusive environment. Please:

- **Be respectful**: Treat all contributors with respect
- **Be constructive**: Provide helpful feedback
- **Be patient**: Remember everyone is learning
- **Be inclusive**: Welcome diverse perspectives

Unacceptable behavior includes:
- Harassment or discrimination
- Trolling or insulting comments
- Publishing others' private information
- Other unprofessional conduct

## Getting Help

### Technical Issues

- **Quarto questions**: [Quarto discussions](https://github.com/quarto-dev/quarto-cli/discussions)
- **Git/GitHub help**: [GitHub docs](https://docs.github.com)
- **R/nlmixr2 questions**: [nlmixr2 discussions](https://github.com/nlmixr2/nlmixr2/discussions)

### Content Questions

- Open an issue for discussion
- Tag maintainers if urgent
- Be specific about what needs clarification

## Recognition

All contributors are recognized:

- Listed in book acknowledgments
- Git commit history preserved
- Mentioned in release notes for major contributions

## License

By contributing, you agree that your contributions will be licensed under the same [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) license as the book.

## Questions?

Still have questions? Feel free to:

- Open an issue for public discussion
- Email the maintainers
- Ask in the nlmixr2 community forums

Thank you for helping make this book better! 🎉
