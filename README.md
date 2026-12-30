# 4-to-16 Decoder (built from 2-to-4 decoders)

## Overview
A 4-to-16 decoder with an enable input. When `en = 1`, exactly one of the 16 outputs goes high, selected by the 4-bit input `{d, c, b, a}`. When `en = 0`, all outputs are 0.

The design is structural and built in three levels:

1. **2-to-4 decoder** (`decoder2to4`): a 2-bit decoder with an enable. Its outputs are one-hot.
2. **3-to-8 decoder** (`decoder3to8`): two 2-to-4 decoders, enabled by `~c` and `c`, sharing `a` and `b`.
3. **4-to-16 decoder** (`decoder4to16`): one 2-to-4 decoder on `d` and `c` produces four enables. Each enable drives one of four 2-to-4 decoders, which share `a` and `b` and each drive a 4-bit slice of the output.

## Block structure
- Output `o[8*d + 4*c + k]` comes from the 2-to-4 block selected by `(d, c)`, with `k` as its output index.
- The top-level decoder uses `{d, c}` as its index, so its outputs are the four enable lines for the lower blocks.

## Files
- `src/decoder2to4.v`: 2-to-4 decoder with enable
- `src/decoder3to8.v`: 3-to-8 decoder from two 2-to-4 decoders
- `src/decoder4to16.v`: 4-to-16 decoder from five 2-to-4 decoders
- `tb/decoder4to16_tb.sv`: self-checking testbench, all 32 input combinations including `en`

## How the testbench works
- Loops over all combinations of `{en, d, c, b, a}`, from 0 to 31.
- Drives the inputs, then computes the expected output: all zeros when `en = 0`, otherwise a single 1 at the index `{d, c, b, a}`.
- Waits 2 time units, then checks `o === check_o` with an `assert`.
- Prints a FAIL line on each mismatch and a summary at the end.

## Results
- Simulation: `All test Pass`
- Mutation check: `Changed o[2] in decoder2to4 from ~b to b` produced `11` FAIL lines. After restoring the design, the testbench printed `All test Pass`.

## Waveform
![Waveform](images/waveform_image.PNG)

## Mutation result
![Mutation result](images/mutated_design.PNG)

## Design notes
- This version includes an `en` input for 4-to-16 decoder.
- The 3-to-8 uses `a` and `b` swapped on each 2-to-4 so that `a` is the LSB of the output index.

## Running the tests
In QuestaSim, compile the files in `src/` and `tb/`, then run:

    vsim -voptargs=+acc work.decoder4to16_tb
    run -all

## Status
Tested on QuestaSim 2024.1.
