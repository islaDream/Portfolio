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
