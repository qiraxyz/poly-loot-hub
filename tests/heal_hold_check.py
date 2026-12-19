"""Static self-check: every subsystem that can move/attack the character must
respect the Auto Heal hold (Z._healActive / Z._healHoldUntil / Z.InvBusyUntil).
Run: python tests/heal_hold_check.py
"""
import os, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
P = lambda *a: os.path.join(ROOT, "src", "payload", *a)

CHECKS = [
    ("58_auto_consume.lua", "function setHealHold"),
    ("58_auto_consume.lua", "Z._healActive = on and true or false"),
    ("58_auto_consume.lua", "setHealHold(true, 1.5)"),
    ("58_auto_consume.lua", "if cand.heal then setHealHold(true, 6) end"),
    ("80_movement.lua", "elseif Z._healActive and os.clock ()<(Z._healHoldUntil or 0)then"),
    ("80_movement.lua", "and not(Z._healActive and os.clock ()<(Z._healHoldUntil or 0))"),
    ("70_farm_utils.lua", "if Z._healActive and os.clock ()<(Z._healHoldUntil or 0)then"),
    ("60_collect.lua", "and not(Z._healActive and os.clock ()<(Z._healHoldUntil or 0))"),
    ("57_fix_stuck.lua", "if Z._healActive and os.clock() < (Z._healHoldUntil or 0) then"),
    ("50_core.lua", "elseif Z._healActive and os.clock ()<(Z._healHoldUntil or 0)then"),
    ("56_auto_equip.lua", "if Z.InvBusyUntil and os.clock() < Z.InvBusyUntil then return end"),
    ("56_auto_equip.lua", "if C.HealEnabled == true and Z._healActive and os.clock() < (Z._healHoldUntil or 0) then return end"),
    ("50_core.lua", "if Z.InvBusyUntil and os.clock() < Z.InvBusyUntil then"),
]

fails = 0
for name, needle in CHECKS:
    src = open(P(name), encoding="utf-8").read()
    if needle not in src:
        print("FAIL %s: missing %r" % (name, needle))
        fails += 1
if fails:
    sys.exit(1)
print("ok: %d heal-hold guards present" % len(CHECKS))
