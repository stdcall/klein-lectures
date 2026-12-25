"""Run exact examples separately. Write a dated record only on explicit request."""
from datetime import datetime, timezone
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def digest(paths):
    """Hash sorted relative names, NUL separators and binary file digests."""
    result = sha256()
    for path in sorted(paths):
        result.update(path.as_posix().encode("utf-8") + b"\0")
        result.update(sha256(path.read_bytes()).digest())
    return result.hexdigest()


def sources():
    return sorted(Path("content").rglob("*.typ"))


def scripts():
    return sorted(Path("checks/sage").glob("*.py"))


def main():
    if sys.argv[1:] not in ([], ["--record"]):
        raise SystemExit("usage: sage_check.py [--record]")
    if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
        raise SystemExit("The examples require Python assertions.")
    os.chdir(ROOT)
    start = datetime.now(timezone.utc)
    system = subprocess.check_output(["sage", "--version"], text=True).strip()
    print(system, flush=True)
    text_sha = digest(sources())
    suite = digest(scripts())
    results = []
    for path in scripts():
        print(path, flush=True)
        out = subprocess.check_output(["sage", "-python", str(path)], text=True)
        print(out.strip(), flush=True)
        if not out.strip():
            raise SystemExit(f"Empty result for {path}")
        results.append(dict(file=path.as_posix(),
                            sha256=sha256(path.read_bytes()).hexdigest(),
                            results=out.strip().splitlines()))
    if not results or suite != digest(scripts()):
        raise SystemExit("The set of examples must be nonempty and unchanged.")
    if "--record" in sys.argv:
        if text_sha != digest(sources()):
            raise SystemExit("The text changed during the calculation.")
        record = dict(date_utc=start.date().isoformat(), system=system,
                      content_sha256=text_sha, cases=results)
        Path("checks/sage-results.json").write_text(
            json.dumps(record, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"{len(results)} programs completed.")


if __name__ == "__main__":
    main()
