<!-- This file is passed to all stages: triage, draft reviews, combining, vetting and issue investigation. Use it only for facts that are true for all of them, not for instructions specific to a subset. -->
<!-- The file is always read from the default branch, not from the pull request head: this avoids prompt injection and applies the latest facts to old branches too. -->
## FFV1 specification project facts:

This repository is the source of the specification of the FFV1 video codec, developed in the IETF cellar working group. It contains no codec source code and no test suite.
``make`` builds two documents from rfc_frontmatter.md, ffv1.md and rfc_backmatter.md: draft-ietf-cellar-ffv1 (FFV1 versions 0, 1 and 3) and draft-ietf-cellar-ffv1-v4 (FFV1 version 4).
A line containing `{V3}` is only part of the versions 0, 1 and 3 document, a line containing `{V4}` only of the version 4 document, every other line is part of both.
Versions 0, 1 and 3 are stable and published as RFC 9043. Version 4 is not stable yet.
The bitstream syntax and the decoding process of versions 0, 1 and 3 must not change; their document may only be clarified or corrected.
The reference implementation is the FFV1 codec in FFmpeg (libavcodec/ffv1*).
A difference between the specification draft and the current reference implementation is an issue; which of the two has to change is decided case by case.
A `SVGC:` line holds a formula as `filename=LaTeX`; the `AART:` lines with its ASCII-art form must follow it immediately.
The `SVGI:` lines before a `SVGC:` line hold the Markdown which includes the SVG file of the formula.
