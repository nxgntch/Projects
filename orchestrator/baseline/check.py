"""Hidden acceptance check, kept out of the sample so the model never sees it: python3 -I check.py <sample> <repo>. Exit 0 = pass."""
import subprocess, sys

sys.dont_write_bytecode = True

task, repo = sys.argv[1], sys.argv[2]
sys.path.insert(0, repo)

def run(*cmd):
    return subprocess.run(cmd, cwd=repo, capture_output=True, text=True)

def unit(*args):
    r = run(sys.executable, "-m", "unittest", *args)
    assert r.returncode == 0, "repo tests fail:\n" + r.stderr[-800:]

if task == "feature-py":
    from textutil import slugify, title_case
    for given, want in [("Hello, World!", "hello-world"), ("  many   spaces ", "many-spaces"),
                        ("Rock & Roll 101", "rock-roll-101"), ("", "")]:
        got = slugify(given)
        assert got == want, "slugify(%r) = %r, want %r" % (given, got, want)
    assert title_case("a b") == "A B"
    unit("discover", "-s", "tests")
elif task == "bugfix-py":
    from stats import median
    xs = [3, 1, 2]
    for given, want in [([1, 2], 1.5), ([5], 5), ([1, 2, 3, 4, 5, 6], 3.5), (xs, 2), ([4, 1, 3, 2], 2.5)]:
        assert median(given) == want, "median(%r) = %r, want %r" % (given, median(given), want)
    assert xs == [3, 1, 2], "median mutated its input"
    unit("test_stats")
elif task == "feature-js":
    v = run("node", "cli.js", "--version")
    assert v.returncode == 0 and v.stdout.strip() == "2.3.1", "--version printed %r (exit %d)" % (v.stdout, v.returncode)
    g = run("node", "cli.js", "Ann")
    assert g.stdout.strip() == "Hello, Ann!", "greeting changed: %r" % g.stdout
    t = run("node", "--test")
    assert t.returncode == 0, "node --test fails:\n" + t.stdout[-800:]
else:
    sys.exit("unknown task " + task)
print("acceptance ok")
