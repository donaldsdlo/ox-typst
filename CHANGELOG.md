# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Inline images support `:width` and `:height` attributes through the
  `#+ATTR_TYPST:` affiliated keyword. Both accept any Typst length (like
  `8cm` or `12pt`) or relative length (like `90%`) and are exported as named
  arguments to the Typst `image` function, e.g.:

  ```org
  #+ATTR_TYPST: :width 8cm :height 6cm
  [[file:./my-image.png]]
  ```

  ```typst
  #figure([#image(sys.inputs.file-0, width: 8cm, height: 6cm)])
  ```

  Values that are not valid Typst lengths (like the LaTeX `0.8\textwidth`,
  ratios or units Typst does not know) are ignored instead of producing a
  broken Typst document.  See the *Image Size* section of
  [README.org](README.org) for the usage documentation.

### Tests

- `tests/figure/image-size` covers width and height, width only, percentages,
  the interaction with caption and reference, and the rejected values.
