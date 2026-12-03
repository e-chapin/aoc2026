# aoc2026

Advent of Code 2026 in Ruby. 2026 has 12 puzzles (Dec 1–12), unlocking at midnight EST.

## Setup

```sh
bundle install
```

## Daily loop

```sh
bin/aoc new 1          # scaffold days/day01/{solution.rb,test.rb,example.txt,input.txt}
# paste the example into example.txt, set EXPECTED in test.rb
bin/aoc test 1         # check against the example
# paste your input into input.txt (or: bin/aoc fetch 1)
bin/aoc run 1          # both parts, with timing
bin/aoc run 1 -e       # run against example.txt
bin/aoc run 1 -p 2     # only part 2
rake                   # every test (helpers + all days)
```

## Layout

```
bin/aoc            CLI: new / run / test / fetch
lib/aoc.rb         AoC::Solution base class + parsing helpers
lib/aoc/grid.rb    Complex-keyed 2D grid with neighbors / directions
templates/         ERB templates used by `bin/aoc new`
days/dayNN/        solution.rb, test.rb, example.txt, input.txt (gitignored)
test/              tests for the shared helpers
```

Inside a solution, `input` is the raw string, and these helpers are available:
`lines`, `paragraphs`, `ints`, `line_ints`, `chars_grid`, `grid`.
Drop `debugger` anywhere to break into the `debug` gem.

## Fetching inputs (optional)

`bin/aoc fetch N` downloads your input once and caches it. Copy `.env.example` to
`.env` and fill in `AOC_SESSION` and `AOC_USER_AGENT`. It never re-downloads an input
it already has, and it won't request a day before it unlocks.

Inputs are gitignored: AoC asks that puzzle text and inputs not be committed publicly.
