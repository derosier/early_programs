# Steve's Math Tutor, version 2.0

A menu-driven program for practicing addition, subtraction, multiplication and
division, written by Steve D. deRosier in Microsoft QuickBASIC 4.5.

## Files

| File | What it is |
| --- | --- |
| `MathTutor.pdf` | Scan of the original printout, six pages. |
| `MATHTUT.BAS` | The program, transcribed from that printout, with DOS line endings. |
| `MATHTUT.DAT` | Starter settings: 10 problems, using numbers 1 to 10. |

Commit `37fb756` has the exact transcription of the printout, with the original
spelling, spacing and bugs. Later commits make corrections. Line numbers in this
file refer to that commit.

The name `MATHTUT.BAS` is a guess based on `MATHTUT.DAT`, the data file the
program reads; the printout doesn't give one.

## Running it

On a Mac with Apple's command line tools, from the top of the repository:

| Command | What it does |
| --- | --- |
| `make run` | Builds and starts Math Tutor, installing QB64 first if needed. |
| `make qb64` | Downloads and builds QB64 Phoenix Edition 4.6.0 in `.qb64/`. |
| `make clean` | Removes `build/`: the compiled program and its saved settings. |
| `make mrproper` | Does `make clean` and also removes `.qb64/`. |

The program runs in `build/math_tutor/` with its own copy of `MATHTUT.DAT`. Settings
saved in the program go there, and last until `make clean`.

At the main menu, Ctrl-T opens Teacher Options. Saving needs a capital `Y`.

## What is missing

The printout ends at line 391, `PRINT "SAVING"`, partway through the Teacher
Options "SAVE TO DISK" code. The rest has been reconstructed, as described below.

The original `MATHTUT.DAT` is also lost. The program reads it at startup and can't
run without it. It holds three values: the number of problems (`TOP`), the low
number (`LNUM`) and the high number (`TNUM`).

## What is reconstructed

`MATHTUT.DAT` and everything below the `RECONSTRUCTED` comment line in
`MATHTUT.BAS` were written in 2026. The code follows the style of the original, but
it is a guess, based on how the surviving code uses it.

- **`MATHTUT.DAT`:** the values are new. With a high number of 10, the subtraction
  lesson, which adds 10 to the first number, never gives a negative answer.
- **Saving settings:** writes the three settings to `MATHTUT.DAT`, then returns to
  the Teacher Options menu.
- **`900`, setup:** resets the score before each lesson. In the surviving code only
  the ALL lesson does that, so the others probably relied on a missing subroutine.
- **`1000`, pick numbers:** fills both numbers of every problem at random, from the
  low number to the high number. For the ALL lesson it also picks the operations.
- **`1100`, status screen:** shows how many answers were correct out of the total, as
  the information screen describes.

## Handwritten notes on the printout

The printout has three handwritten notes. Only the spelling fix (note 3) has been
made in `MATHTUT.BAS`.

### 1. "- IF" (page 5, beside lines 290-291)

Next to the lines that set the `-` and `X` signs in the ALL lesson.

**Likely meaning:** add an `IF` so that subtraction in ALL can't give a negative
answer. The information screen says it doesn't (line 141), but nothing in the
surviving ALL code prevents it. The separate subtraction lesson adds 10 to the
first number (line 192); ALL has no equivalent. The missing subroutines could
have handled this, but the note suggests they didn't.

### 2. "REDIM" (page 6, above `RETURN` on line 364)

Where Teacher Options returns to the main menu. The note looks partly scribbled
over.

**Likely meaning:** resize the arrays with `REDIM` before returning. They are
sized from `TOP` at startup (lines 6-10), but Teacher Options can change `TOP`
(line 370). Raising it would make the lessons run past the end of the arrays.

### 3. "- sp" (page 5, beside line 304)

**Meaning:** "spelling", confirmed by the author. `"CORECT"` should be
`"CORRECT"`. The same misspelling was on line 318, which isn't marked. Both are
fixed, along with the other misspelled words in the program.
