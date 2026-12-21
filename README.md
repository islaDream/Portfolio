# Chaitanya Goyal

[View the portfolio](https://isladream.github.io/Portfolio/)

A static portfolio for a CA Final candidate working in audit, taxation and open source research. Julia draws the bank illustration and assembles the page. Franklin.jl renders the JuliaHealth case studies.

## Local build

Use Julia 1.12 and run the following from the repository root.

```sh
julia --project=. -e 'using Pkg; Pkg.instantiate()'
julia --project=. build.jl
```

Open `docs/index.html` in a browser. Edit the page in `src/page.html`, styles in `src/style.css`, case studies in `build.jl` and illustration in `src/engraving.jl`. The Inter font and licence live in `docs/`.

## Publishing

GitHub Pages serves `docs/` on `main`. Rebuild locally and commit the generated HTML and SVG with any source changes. The two résumé downloads point to the [résumé repository](https://github.com/islaDream/Resume).

Education emblems come from [ICAI](https://cdnicai.s3.ap-south-1.amazonaws.com/images/New%20folder/logo-icai1.png) and the [University of Delhi](https://www.du.ac.in/uploads/du/images/logo-du.png). The LinkedIn code in `docs/linkedin.svg` matches the print résumé. Replace it if the profile URL changes and check the rendered code against the contact link.

## Portfolio carousel

Edit the roles and display order in `src/companies.jl`. The list is specific to the portfolio. Keep audit clients distinct from employment and preserve the separate résumé privacy rules.

The marks come from [Dass Gupta & Associates](https://dassgupta.in/), [Samsung C&T](https://www.samsungcnt.com/assets/img/common/eng_logo.svg), [POSCO International](https://www.poscointl.com/eng/images/header_logo_hover.svg), [Jaypee Group](https://www.jppowerventures.com/wp-content/uploads/2021/07/jaypeegroup-logo.jpg), [JuliaHealth](https://juliahealth.org/assets/images/logo.png), [Central Warehousing Corporation](https://cewacor.in/staticResources/sites/all/themes/upsc/images/logonew.png) and [Safex](https://safex-glass.com/about/). The [Indian Bank logo](https://en.wikipedia.org/wiki/File:Indian_Bank_logo_2023.png) is the existing bank artwork hosted on Wikimedia. Entries with no verified artwork use plain text.

The [NumFOCUS logo](https://numfocus.org/wp-content/uploads/2017/07/NumFocus_LRG.png) credits the Small Development Grant that funded the [JuliaHealth 2026 Bounty Program](https://github.com/JuliaHealth/JuliaHealth2026BountyProgram/).
