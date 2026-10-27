"""Totals the orchestrator's per-call token lines in results/*.log, then one line per sample over its runs (<sample>-<n>.log): python3 -I summarize.py <results dir>."""
import glob, os, re, statistics, sys
from collections import defaultdict

LINE = re.compile(r"^\s+(\w+): (\d+) tokens in, (\d+) out(?:, about \$([\d.]+))?", re.M)
grand = defaultdict(lambda: [0, 0, 0.0, 0])
runs = defaultdict(list)  # sample -> (accepted, done, usd, calls) per run
for log in sorted(glob.glob(os.path.join(sys.argv[1], "*.log"))):
    text = open(log).read()
    steps = defaultdict(lambda: [0, 0, 0.0, 0])
    for m in LINE.finditer(text):
        s = steps[m.group(1)]
        s[0] += int(m.group(2)); s[1] += int(m.group(3)); s[2] += float(m.group(4) or 0); s[3] += 1
    end = re.search(r"exit=(\d+) seconds=(\d+)", text)
    outcome = re.search(r"^(Done:.*|Stopped:.*)$", text, re.M)
    accept = "pass" if "ACCEPT pass" in text else "fail"
    tin, tout, usd, calls = (sum(s[i] for s in steps.values()) for i in range(4))
    runs[re.sub(r"-\d+$", "", os.path.basename(log)[:-4])].append((accept == "pass", bool(outcome and outcome.group(1).startswith("Done:")), usd, calls))
    print("== %s: %s | acceptance %s | %s s | %d calls | %d in, %d out | $%.2f"
          % (os.path.basename(log)[:-4], outcome.group(1)[:60] if outcome else "no outcome line",
             accept, end.group(2) if end else "?", calls, tin, tout, usd))
    for name, s in steps.items():
        print("   %-10s %2d calls %8d in %6d out  $%.2f" % (name, s[3], s[0], s[1], s[2]))
        g = grand[name]
        for i in range(4): g[i] += s[i]
print("== all runs by step")
for name, g in sorted(grand.items(), key=lambda kv: -kv[1][0]):
    print("   %-10s %2d calls %8d in %6d out  $%.2f  (%d in per call)" % (name, g[3], g[0], g[1], g[2], g[0] // max(g[3], 1)))
print("== per sample")
for name, rs in sorted(runs.items()):
    usds, n = sorted(r[2] for r in rs), len(rs)
    print("%s: %d runs | acceptance %d/%d | done %d/%d | median $%.2f ($%.2f-$%.2f) | median calls %g"
          % (name, n, sum(r[0] for r in rs), n, sum(r[1] for r in rs), n, statistics.median(usds), usds[0], usds[-1], statistics.median([r[3] for r in rs])))
