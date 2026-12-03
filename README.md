# Snowball

A Julia wrapper for the [Snowball stemming](https://snowballstem.org/) library.

This code was extracted from the [TextAnalysis.jl](https://github.com/juliatext/TextAnalysis.jl/) package.

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://juliahub.com/docs/Snowball)
[![version](https://juliahub.com/docs/Snowball/version.svg)](https://juliahub.com/ui/Packages/Snowball/agUCL)
[![deps](https://juliahub.com/docs/Snowball/deps.svg)](https://juliahub.com/ui/Packages/Snowball/agUCL?t=2)

## Usage

```julia
using Snowball

stemmer = Stemmer("english")
stem(stemmer, "fishing")                                   # "fish"
stem(stemmer, ["fishers", "fishing"])                      # ["fisher", "fish"]
stem_all(stemmer, "The fisher is fishing the fishes")      # "The fisher is fish the fish"
stemmer_types()                                            # available algorithms
```

Julia 1.10 or newer is required.

## Static compilation (JuliaC `--trim`)

Snowball.jl can be used in applications compiled with
[JuliaC](https://github.com/JuliaLang/JuliaC.jl) `--trim=safe` (Julia 1.12+).
`stemmer_types`, `Stemmer`, `stem` and `stem_all` compile with no verifier errors.
This requires WordTokenizers.jl 1.0 or newer: earlier versions load packages whose
initialization code cannot be compiled with `--trim`.
