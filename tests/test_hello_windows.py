from __future__ import annotations

import os
import re
import subprocess
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]

HELLO = REPO_ROOT / "hello.sh"
HELLO_BAT = REPO_ROOT / "hello.bat"
HELLO_PS1 = REPO_ROOT / "hello.ps1"
FACTS = REPO_ROOT / "scripts" / "hello" / "facts"
README = REPO_ROOT / "README.md"
CLONE_COMMAND = (
    "git clone https://github.com/mannoss-web/swe-agent-easter-eggs.git && cd swe-agent-easter-eggs && ./hello.sh"
)
FOOTER = "Nothing was changed. This script only prints text."
# Characters that would break the Command Prompt printer. Facts stay free of them.
_BATCH_UNSAFE = set("&|<>%^")


def _fact_records() -> list[tuple[str, str, str]]:
    records = []
    for path in sorted(FACTS.glob("*.txt")):
        lines = path.read_text(encoding="utf-8").splitlines()
        assert len(lines) == 3, path.name
        assert all(line.strip() for line in lines), path.name
        assert not any(char in line for line in lines for char in _BATCH_UNSAFE), path.name
        records.append((lines[0], lines[1], lines[2]))
    return records


def _run_hello(*args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        ["bash", str(HELLO), *args],
        check=False,
        capture_output=True,
        text=True,
    )


def test_hello_shell_is_executable_and_syntax_clean():
    assert os.access(HELLO, os.X_OK)
    syntax = subprocess.run(["bash", "-n", str(HELLO)], check=False, capture_output=True, text=True)
    assert syntax.returncode == 0
    assert syntax.stderr == ""


def test_hello_boot_is_a_windows_greeting():
    result = _run_hello("--boot")
    assert result.returncode == 0
    assert result.stderr == ""
    assert "SWE-agent" in result.stdout
    assert "Starting" in result.stdout
    assert "Windows" in result.stdout
    assert FOOTER in result.stdout
    assert "THIS IS NOT A REAL CRASH" not in result.stdout
    assert "Windows Easter egg:" not in result.stdout


def test_hello_bsod_is_labeled_as_a_joke():
    result = _run_hello("--bsod")
    assert result.returncode == 0
    assert result.stderr == ""
    assert "THIS IS NOT A REAL CRASH" in result.stdout
    assert "EASTER_EGG_NOT_A_BUGCHECK" in result.stdout
    assert "No file was changed" in result.stdout
    assert FOOTER in result.stdout


def test_hello_fact_and_list_use_the_catalog():
    records = _fact_records()
    titles = [title for title, _, _ in records]
    assert len(titles) == len(set(titles))
    assert len(titles) >= 8

    listed = _run_hello("--list")
    assert listed.returncode == 0
    assert listed.stderr == ""
    for title, version, trigger in records:
        assert f"Windows Easter egg: {title}" in listed.stdout
        assert f"Where: {version}" in listed.stdout
        assert trigger in listed.stdout

    seen: set[str] = set()
    for _ in range(30):
        result = _run_hello("--fact")
        assert result.returncode == 0
        assert FOOTER in result.stdout
        matched = [title for title in titles if f"Windows Easter egg: {title}" in result.stdout]
        assert len(matched) == 1
        seen.add(matched[0])
    assert len(seen) >= 2


def test_hello_random_mode_can_show_either_screen():
    saw_bsod = False
    saw_fact = False
    for _ in range(24):
        result = _run_hello()
        assert result.returncode == 0
        assert result.stderr == ""
        assert "Starting" in result.stdout
        assert FOOTER in result.stdout
        saw_bsod = saw_bsod or "THIS IS NOT A REAL CRASH" in result.stdout
        saw_fact = saw_fact or "Windows Easter egg:" in result.stdout
    assert saw_bsod
    assert saw_fact


def test_hello_rejects_unknown_arguments():
    result = _run_hello("--format-c")
    assert result.returncode == 2
    assert "Usage:" in result.stderr
    extra = _run_hello("--boot", "--bsod")
    assert extra.returncode == 2


def test_readme_lists_the_clone_command_and_every_egg():
    readme = README.read_text(encoding="utf-8")
    assert CLONE_COMMAND in readme
    assert "hello.bat" in readme
    assert "hello.ps1" in readme
    assert "64-bit Windows Vista" in readme
    for title, _, trigger in _fact_records():
        assert title in readme
        assert trigger in readme


def _without_harmless_redirects(text: str) -> str:
    text = re.sub(r"\d?>&\d", "", text)
    return text.replace("2^>nul", "")


def test_windows_launchers_only_print_shared_art():
    for script in (HELLO, HELLO_BAT, HELLO_PS1):
        text = script.read_text(encoding="utf-8")
        assert "windows_boot.txt" in text
        assert "windows_bsod.txt" in text
        assert FOOTER in text
        assert "towel.blinkenlights.nl" not in text
        assert ">" not in _without_harmless_redirects(text)
        if script != HELLO:
            assert "<(" not in text
    assert "scripts\\hello" in HELLO_BAT.read_text(encoding="utf-8")
    ps1 = HELLO_PS1.read_text(encoding="utf-8")
    assert "Join-Path" in ps1
    assert "Invoke-WebRequest" not in ps1
    assert "Remove-Item" not in ps1
    assert "Set-ItemProperty" not in ps1
