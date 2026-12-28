"""Offline invariants for the cargo-dist generated formulas.

These catch partial or mis-pinned formula updates without Ruby, Homebrew or
network access. They do not replace `brew style`, `brew audit` or
`brew install`, which run in .github/workflows/tests.yml.
"""

import re
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
FORMULAS = {
    path.stem: path.read_text(encoding="utf-8")
    for path in sorted((ROOT / "Formula").glob("*.rb"))
}
TARGETS = {
    "aarch64-apple-darwin",
    "x86_64-apple-darwin",
    "aarch64-unknown-linux-gnu",
    "x86_64-unknown-linux-gnu",
}
DOWNLOAD = re.compile(r'^\s*url "([^"]+)"\n\s*sha256 "([^"]*)"$', re.M)


def declared_version(text):
    versions = re.findall(r'^  version "([^"]+)"$', text, re.M)
    assert len(versions) == 1
    return versions[0]


def test_expected_formulas_exist():
    assert set(FORMULAS) == {"chump", "chumpd", "chump-ship"}


def test_formulas_share_one_release_version():
    assert len({declared_version(text) for text in FORMULAS.values()}) == 1


def test_checksums_are_unique_across_formulas():
    checksums = [sha for text in FORMULAS.values() for _, sha in DOWNLOAD.findall(text)]
    assert len(checksums) == len(set(checksums))


@pytest.mark.parametrize("name", FORMULAS)
def test_class_name_matches_file(name):
    expected = "".join(part.capitalize() for part in name.split("-"))
    assert FORMULAS[name].startswith(f"class {expected} < Formula\n")


@pytest.mark.parametrize("name", FORMULAS)
def test_every_target_uses_a_checksummed_release_asset(name):
    text = FORMULAS[name]
    version = declared_version(text)
    downloads = DOWNLOAD.findall(text)

    # Every url must be immediately followed by its own sha256.
    assert len(downloads) == len(re.findall(r"^\s*url ", text, re.M))
    base = f"https://github.com/repairman29/chump/releases/download/v{version}"
    assert sorted(url for url, _ in downloads) == sorted(
        f"{base}/{name}-{target}.tar.xz" for target in TARGETS
    )
    for _, sha in downloads:
        assert re.fullmatch(r"[0-9a-f]{64}", sha)


@pytest.mark.parametrize("name", FORMULAS)
def test_each_download_is_under_its_own_platform(name):
    pairs = re.findall(
        r"if OS\.(mac|linux)\?\n"
        r"\s*if Hardware::CPU\.arm\?\n\s*url \"([^\"]+)\"\n.*\n\s*end\n"
        r"\s*if Hardware::CPU\.intel\?\n\s*url \"([^\"]+)\"\n",
        FORMULAS[name],
    )
    assert [system for system, _, _ in pairs] == ["mac", "linux"]
    for system, arm_url, intel_url in pairs:
        suffix = "apple-darwin" if system == "mac" else "unknown-linux-gnu"
        assert arm_url.endswith(f"-aarch64-{suffix}.tar.xz")
        assert intel_url.endswith(f"-x86_64-{suffix}.tar.xz")
