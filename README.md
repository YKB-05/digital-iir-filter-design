# Digital IIR Filter Design in MATLAB

Design and analysis of two normalized analog low-pass prototypes and their digital IIR equivalents using the bilinear transformation.

## Implemented methods

- 11th-order Butterworth filter: select stable poles from the roots of the magnitude-squared polynomial.
- 9th-order Type-I Chebyshev filter with ripple factor epsilon = 0.5: construct poles analytically.
- Convert analog transfer functions using pole-factor convolution and an independently implemented generic bilinear substitution.
- Compare the digital coefficients, illustrate analog poles and mirrored roots, and evaluate squared-magnitude frequency responses.

## Files

| File | Purpose |
|---|---|
| [Q1.m](Q1.m) | Butterworth derivation and response plots |
| [Q2.m](Q2.m) | Chebyshev derivation and comparison |
| [bilinear_generic.m](bilinear_generic.m) | Reusable polynomial bilinear transform |
| [Report](Report/Q1_report.tex) | Technical derivation and MATLAB listings |
| [Butterworth poles](Report/fig/q1_roots.pdf) | Original plotted roots |
| [Butterworth response](Report/fig/q1_response.pdf) | Original response plot |
| [Chebyshev poles](Report/fig/q2_roots.pdf) | Original plotted roots |
| [Filter comparison](Report/fig/q2_response.pdf) | Original response comparison |

## Reproduce

1. Open MATLAB in the repository root.
2. Run Q1.m and Q2.m separately. Both call bilinear_generic.m in the same directory.
3. To rebuild the report, compile Report/Q1_report.tex from its directory using pdfLaTeX (standard LaTeX packages are required).

The original coursework code and figures are preserved. Personal identifiers have been removed from the public report source. No new simulation run is claimed.

[Read the full technical report (PDF)](Report/Filter_Design_Report.pdf).
