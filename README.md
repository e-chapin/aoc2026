# aoc2026

Advent of Code 2026 in Ruby. 2026 has 12 puzzles (Dec 1–12), unlocking at midnight EST.

## Setup

```sh
bundle install
```

## Daily loop

```sh
bin/aoc new 1          # scaffold days/day01/{solution.rb,test.rb,example1.txt,example2.txt,input.txt}
# paste the example into example1.txt (part 2's into example2.txt if it differs), set EXPECTED in test.rb
bin/aoc test 1         # check against the example
# paste your input into input.txt (or: bin/aoc fetch 1, which also saves puzzle.md)
bin/aoc run 1          # both parts, with timing
bin/aoc run 1 -e       # run against the examples
bin/aoc run 1 -p 2     # only part 2
rake                   # every test (helpers + all days)
ruby days/day01/solution.rb   # or "Run current file" in RubyMine: example + real answers
```

## Layout

```
bin/aoc            CLI: new / run / test / fetch
lib/aoc.rb         AoC::Solution base class + parsing helpers
lib/aoc/grid.rb    Complex-keyed 2D grid with neighbors / directions
templates/         ERB templates used by `bin/aoc new`
days/dayNN/        solution.rb, test.rb, example1.txt, example2.txt, input.txt (gitignored)
test/              tests for the shared helpers
```

Inside a solution, `input` is the raw string, and these helpers are available:
`lines`, `paragraphs`, `ints`, `line_ints`, `chars_grid`, `grid`.
Drop `debugger` anywhere to break into the `debug` gem, or use `debug(value)`,
which pretty-prints only on example runs and returns `value`.

## Fetching inputs and puzzle text (optional)

Copy `.env.example` to `.env` and fill in `AOC_SESSION` and `AOC_USER_AGENT`.

`bin/aoc fetch N` saves two files into `days/dayNN/`:

- `puzzle.md`: the puzzle description as Markdown. Part 2 only shows up after you
  solve part 1, so run `fetch` again then; it refreshes this file.
- `input.txt`: your input, downloaded once and then cached (never re-requested).

It won't request a day before it unlocks. Both `input.txt` and `puzzle.md` are
gitignored: AoC asks that puzzle text and inputs not be committed publicly.
