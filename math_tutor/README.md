# Steve's Math Tutor, version 2.0

A menu-driven program for practicing addition, subtraction, multiplication and
division, written by Steve D. deRosier in Microsoft QuickBASIC 4.5.

## Files

| File | What it is |
| --- | --- |
| `MathTutor.pdf` | Scan of the original printout, six pages. |
| `MATHTUT.BAS` | The program, transcribed from that printout, with DOS line endings. |

Commit `37fb756` has the exact transcription of the printout, with the original
spelling, spacing and bugs. Later commits make corrections. Line numbers in this
file refer to that commit.

The name `MATHTUT.BAS` is a guess based on `MATHTUT.DAT`, the data file the
program reads; the printout doesn't give one.

## What is missing

The program does not run yet. The printout ends at line 391, `PRINT "SAVING"`,
partway through the Teacher Options "SAVE TO DISK" code. Also missing:

- **Subroutines `900` and `1000`**, called before every lesson. They probably
  pick the random numbers and, for the ALL lesson, the random operations.
- **Subroutine `1100`**, called after every lesson. It is probably the status
  screen described on the information screen: how many were correct out of the
  total.
- **`MATHTUT.DAT`**, read at startup. It holds three values: the number of
  problems (`TOP`), the low number (`LNUM`) and the high number (`TNUM`).

The descriptions of the subroutines are inferred from the code that calls them.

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
