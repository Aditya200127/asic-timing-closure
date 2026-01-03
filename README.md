# ASIC Timing Closure (Open-Source: Yosys + OpenSTA)

This project demonstrates an **end-to-end ASIC-ish** flow using open-source tools:
- RTL (pipelined ALU)
- Synthesis with **Yosys**
- Timing check with **OpenSTA**
- Constraints via **SDC**

## Run
```bash
cd ASIC_Timing_Closure_OpenSTA
make
```

Outputs:
- `build/netlist.v` (synth netlist)
- `build/reports/*` (timing, area-ish, etc.)

> Note: OpenSTA needs a liberty file. We include a small demo liberty (`demo.lib`) suitable for learning (not silicon-accurate).
