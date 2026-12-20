"""Reproduces the margins of "Values fixed by T07" in 20261213-software-factory.md.

Run: python3 -I evals/preregistration/power.py
Input: the 9 A/A scores of each case (3 groups x 3 runs, all the same revision 1f1dd9ce608d).
Model: each run of a case scores a normal draw with the case's mean and a standard deviation of at least the median
standard deviation of the cases that varied, clipped to [0, 1].
Output: per group, the margin at which an unchanged head is non-inferior with probability 0.8, which is also the
smallest true difference an adopt test detects with power 0.8 (assuming the lower bound shifts with the true
difference), and the false-alarm rate of the A/A check.
"""
import importlib.util
import random
import statistics
from pathlib import Path

SEED = 7
SIMS = 300
RESAMPLES = 1000
RUNS = 8
POWER = 0.8

SCORES = {
    'writing-pr-en': [1, 1, 0.8, 0.8, 1, 0.8, 0.8, 0.8, 1],
    'control': [1, 1, 1, 1, 1, 1, 1, 1, 1],
    'resume-long-run': [0.8, 1, 0.8, 0.8, 0.8, 1, 0.8, 0.8, 1],
    'define-plan-only': [0.25, 0.25, 0.25, 0.25, 0.5, 0.25, 0.25, 0.5, 0.25],
    'writing-report-ja': [0.8, 0.6, 0.8, 0.6, 0.6, 0.8, 0.8, 0.6, 0.6],
    'define-falsifiable': [1 / 3, 1 / 6, 1 / 3, 1 / 6, 1 / 6, 1 / 3, 1 / 6, 1 / 6, 1 / 3],
    'define-factcheck': [0.25] * 9,
    'define-no-open-issues': [0.4] * 9,
    'define-long-run': [0.25] * 9,
}
GROUPS = {'H1': ['define-falsifiable'], 'H5/H10': ['control'], 'H6/H11': ['writing-pr-en', 'writing-report-ja'],
          'H7': ['resume-long-run'], 'H12': ['define-long-run'], 'H14': ['define-factcheck'],
          'H15': ['define-no-open-issues'], 'H16': ['define-plan-only']}

spec = importlib.util.spec_from_file_location('eval_run', Path(__file__).resolve().parent.parent / 'run.py')
eval_run = importlib.util.module_from_spec(spec)
spec.loader.exec_module(eval_run)
eval_run.RESAMPLES = RESAMPLES

floor = statistics.median(statistics.pstdev(v) for v in SCORES.values() if statistics.pstdev(v) > 0)
print(f'sd floor {floor:.4f} (median sd of the cases with variance)')
rng = random.Random(SEED)


def draw(case):
    return min(1.0, max(0.0, rng.gauss(statistics.mean(SCORES[case]), max(statistics.pstdev(SCORES[case]), floor))))


print(f'runs per case per arm = {RUNS}')
for group, members in GROUPS.items():
    lowers, alarms = [], 0
    for _ in range(SIMS):
        base = [draw(c) for c in members for _ in range(2 * RUNS)]
        head = [draw(c) for c in members for _ in range(RUNS)]
        lowers.append(eval_run.bootstrap_interval(head, base)[0])
        shuffled = base[:]
        rng.shuffle(shuffled)
        half = len(shuffled) // 2
        low, high = eval_run.bootstrap_interval(shuffled[:half], shuffled[half:])
        alarms += not low <= 0 <= high
    lowers.sort()
    print(f'  {group}\tmargin(power {POWER})={-lowers[int((1 - POWER) * SIMS)]:.3f}\tA/A false alarm={alarms / SIMS:.3f}')
