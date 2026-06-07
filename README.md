# haskell-fundamentals

A small Cabal library of idiomatic Haskell modules — pattern matching,
guards, list comprehensions, `Maybe` for partial functions, hspec +
QuickCheck for tests. Six focused modules plus one CLI demo.

Not a tutorial repo. Each module is short on purpose; the value is in
the type signatures, the style, and the property tests, not in any
single algorithm's novelty.

## Modules

| Module | Exports | What it shows |
|---|---|---|
| `Numeric.Factorial` | `factorial :: Integer -> Integer` | Guards, `Integer` over `Int` to avoid silent overflow |
| `Numeric.Factors` | `factors`, `perfects` | List comprehensions as a declarative filter |
| `Lists.Merge` | `merge :: Ord a => [a] -> [a] -> [a]` | Pattern matching on two cons cells, stable left-bias |
| `Lists.Quicksort` | `quicksort :: Ord a => [a] -> [a]` | The canonical Haskell three-liner |
| `Lists.Union` | `union :: Eq a => [a] -> [a] -> [a]` | Order-preserving set union, matches `Data.List.union` |
| `Geometry.Slope` | `slope :: (Fractional a, Eq a) => (a,a) -> (a,a) -> Maybe a` | Partial function expressed in the type |

The CLI binary `guess` is a small IO demo — a number-guessing game with
`randomRIO`, tail recursion, and `Maybe`-shaped input parsing via
`readMaybe`.

## About this repo

These modules started life as assignments and exercises for
**CS 4550 (Programming Languages)** at Southern Utah University. The
originals were single `.hs` files invoking `main`; this repo restructures
them as a real Cabal library — exported modules, an executable for the
interactive demo, and an hspec test suite that includes QuickCheck
properties for the list functions:

- `merge (sort xs) (sort ys) == sort (xs ++ ys)`
- `quicksort xs == sort xs`
- `quicksort (quicksort xs) == quicksort xs`
- `union xs ys == Data.List.union xs ys`

That's the part that matters — the algorithms are textbook, but
property-driven verification against `Data.List` is the discipline you'd
apply to anything you actually shipped.

## Build, test, run

Requires the [Haskell Toolchain](https://www.haskell.org/ghcup/) (`ghcup install ghc 9.12.2 && ghcup install cabal`).

```bash
cabal build                   # compile library + executable + tests
cabal test                    # hspec + QuickCheck
cabal run guess               # play the guessing game
```

## Scope

Six modules is the point. This is a slice of typed FP, not a Haskell
flagship. The flagship work lives in [csharp-data-structures](https://github.com/TheWerbinator/csharp-data-structures),
[concurrency-patterns-cpp](https://github.com/TheWerbinator/concurrency-patterns-cpp),
[applied-linear-algebra](https://github.com/TheWerbinator/applied-linear-algebra),
and the agency stack.

## Stack

- GHC 9.12.2, Cabal 3.12
- `base`, `random`
- `hspec` 2.11 + `QuickCheck` 2.14 (test suite)
- `-Wall -Wcompat` and friends, warnings clean

## License

MIT — see [LICENSE](LICENSE).
