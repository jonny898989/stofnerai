#!/bin/bash
export DISPLAY=:3
cd /home/rakazo/bots/cmwl0g5bkeh94ssgaxxvc3ytu/site
python3 ../panel_fix.py
W=$(xdotool search --class chromium | tail -1)
xdotool windowactivate "$W"
python3 - <<'EOF'
import subprocess, time, os
W = subprocess.run("xdotool search --class chromium | tail -1", shell=True, capture_output=True, text=True).stdout.strip()
subprocess.run(["xdotool","key","--window",W,"ctrl+r"]); time.sleep(4)
def shot(name, scrolls):
    for _ in range(scrolls):
        subprocess.run(["xdotool","key","--window",W,"Down"]); time.sleep(0.15)
    time.sleep(1.2)
    subprocess.run(["import","-window","root",name])
subprocess.run(["import","-window","root","v2_a_top.png"]); time.sleep(0.3)
shot("v2_b_lage.png", 6)
shot("v2_c_lage2.png", 6)
shot("v2_d_pakete.png", 6)
shot("v2_e_pakete2.png", 6)
shot("v2_f_ablauf.png", 6)
shot("v2_g_fragen.png", 8)
for f in sorted(os.listdir(".")):
    if f.startswith("v2_") and f.endswith(".png"): print(f, os.path.getsize(f))
EOF
