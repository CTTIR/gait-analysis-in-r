# Gait Analysis in R

<p align="center">
  <a href="https://cttir.github.io/gait-analysis-in-r/"><img src="images/cover-web.png" alt="Gait Analysis in R cover" width="184"></a>
</p>

*Movement, Timing and Repeatability*

[Read online](https://cttir.github.io/gait-analysis-in-r/) · [PDF](https://cttir.github.io/gait-analysis-in-r/gait-analysis-in-r.pdf) · [EPUB](https://cttir.github.io/gait-analysis-in-r/gait-analysis-in-r.epub) · [All CTTIR books](https://cttir.github.io/website/books/) · [Public data in R](public-data/)

Two recordings of the same step differed by 40 ms. Whether this difference is attributable to the movement, the clocks or the definition of initial contact cannot be established from the two event times alone.

The first part examines synchronisation, the attribution of events to either side and the duration of a complete stride. The second part considers the interpretation of normalised trajectories, agreement between two measurements and the effect of selecting frames for display. The original times are retained throughout.

## Chapters

1. [Time in the camera and on the reference clock](https://cttir.github.io/gait-analysis-in-r/sec-ch-01-time-in-the-camera-and-on-the-reference-clock.html)
2. [Matching initial contacts](https://cttir.github.io/gait-analysis-in-r/sec-ch-02-matching-initial-contacts.html)
3. [Step and stride duration](https://cttir.github.io/gait-analysis-in-r/sec-ch-03-step-and-stride-duration.html)
4. [Time normalisation and angular displacement](https://cttir.github.io/gait-analysis-in-r/sec-ch-04-time-normalisation-and-angular-displacement.html)
5. [Agreement of two measurements](https://cttir.github.io/gait-analysis-in-r/sec-ch-05-agreement-of-two-measurements.html)
6. [Selecting frames for the movement sequence](https://cttir.github.io/gait-analysis-in-r/sec-ch-06-selecting-frames-for-the-movement-sequence.html)

## Reproduction

Use the [laboratory guide](00-laboratory.Rmd) and the [recorded versions](labs/versions.csv) to rerun an example. Each directory in [labs](labs) contains an independent calculation and a package example. The 38 related tutorials are listed in [the index](labs/tutorials.csv).

To render the book, run `python3 scripts/render.py` from the root with R, bookdown, bslib, downlit, xml2, Pandoc, XeLaTeX, DejaVu Sans Mono, Python, lxml and pypdf installed. The published edition is under `docs/`. Keep this directory when rebuilding. The renderer verifies any approved chapter images against the review record, checks the published text and adds the images to the online edition only. Run `python3 scripts/validate.py` to check the published files without sending requests.

## Licence

R. Heller, 2026. [Prose, CC BY 4.0](LICENSE) · [Code, MIT](LICENSE-CODE.md). The package examples are adapted from [CTTIR tutorials](https://cttir.github.io/tutorials/).
