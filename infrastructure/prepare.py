"""Stage exact companion source commits for local Docker builds."""
import json
import pathlib
import subprocess

ROOT = pathlib.Path(__file__).resolve().parents[1]
TARGET = ROOT / ".qevane-build"
PINS = json.loads((ROOT / "infrastructure/pins.json").read_text())

def run(*args, cwd=None):
    subprocess.run(args, cwd=cwd, check=True)

def main():
    TARGET.mkdir(exist_ok=True)
    for name, sha in PINS.items():
        checkout = TARGET / name
        if not checkout.exists():
            checkout.mkdir()
            run("git", "init", "-q", cwd=checkout)
            run("git", "remote", "add", "origin", f"https://github.com/tryqevanedevs/Qevane-{name}.git", cwd=checkout)
        run("git", "fetch", "--depth", "1", "origin", sha, cwd=checkout)
        run("git", "checkout", "--detach", sha, cwd=checkout)
        actual = subprocess.check_output(["git","rev-parse","HEAD"],cwd=checkout,text=True).strip()
        if actual != sha:
            raise RuntimeError(f"Source pin mismatch: {name}")
        status = subprocess.check_output(["git","status","--porcelain"],cwd=checkout,text=True)
        if status.strip():
            raise RuntimeError(f"Staged checkout has local modifications: {checkout}")
if __name__ == "__main__":
    main()
