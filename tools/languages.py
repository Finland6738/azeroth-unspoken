"""The languages of the download, for the tools and the checks (ADR 0063).

The addon itself names no language but English, whose interface is in the core: it finds a language folder by its name
(`AzerothUnspoken_<xxYY>`) and its `.toc` metadata, and lists the ones ticked in the AddOns list. The tools need the list
written down: adding a language is adding its folder and ONE line below (docs/ADD_A_LANGUAGE.md).

Each line: the folder's code (the suffix of `AzerothUnspoken_<code>` and of `## X-AzerothUnspoken-Language`), the short
code the texts are registered under, and the language's name in English (the `## Title: Azeroth Unspoken: <name>`).
English comes first.
"""
import os

LANGUAGES = (
    ("enUS", "en", "English"),
    ("itIT", "it", "Italian"),
)

# the core's language: its interface stays in AzerothUnspoken/Data/enUS, the fallback of every other language
CORE = "enUS"

# the interface files: the core's English ones, and the same names under Interface/ of every other language folder, which
# also holds the key binding names
INTERFACE_EXTRA = ("Bindings.lua",)


def codes():
    """{ folder code: short code }, English first: {"enUS": "en", "itIT": "it"}."""
    return {code: short for code, short, _ in LANGUAGES}


def folder(code):
    """The language folder of the download: AzerothUnspoken_itIT."""
    return "AzerothUnspoken_" + code


def interface_dir(root, code):
    """Where a language's interface texts are: the core's Data/enUS for English, Interface/ of its folder otherwise."""
    if code == CORE:
        return os.path.join(root, "AzerothUnspoken", "Data", CORE)
    return os.path.join(root, folder(code), "Interface")


def is_interface_file(name):
    """An interface file: Interface.lua or *UI.lua (Bindings.lua holds key binding names, not `ui` texts)."""
    return name == "Interface.lua" or name.endswith("UI.lua")
