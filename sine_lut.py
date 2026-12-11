import math

PHASE_W = 12
DATA_W = 16

depth = 1 << (PHASE_W - 2)
max_amp = (1 << (DATA_W - 1)) - 1

with open("sine_quarter.mem", "w") as f:
    for i in range(depth):
        angle = (math.pi / 2.0) * (i + 0.5) / depth
        val = int(round(math.sin(angle) * max_amp))
        f.write(f"{val:03X}\n")