# Installation and Updating

This page explains how to install Azeroth Unspoken, how to check that it loaded, how to update it and how to remove it.

## Requirements

- **World of Warcraft: Forever** (the addon is made for interface version 16001). Other WoW clients, such as retail or Classic Era, are not supported.
- No other addon is required.
- Optional: **Total RP 3**. Azeroth Unspoken works fully without it. See [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]].

## Download

The latest release is **0.3.9**, a development preview like the ones before it: the addon now knows the places WoW Forever adds (Riverglades, Shen'dralas, Mount Hyjal, Dalaran, the new dungeons and raids, the Darkspear Islands) and speaks in most of them (PLACES-1 and wave W39), and the lines are still growing wave by wave. It has not been played through in game yet. To get it:

1. Open the [Releases page](https://github.com/Finland6738/azeroth-unspoken/releases).
2. Under the latest release, download **`AzerothUnspoken-<version>.zip`** (for example `AzerothUnspoken-0.3.9.zip`). It holds only the addon folders.
3. Unzip the file somewhere on your computer, for example on your desktop.

To try the newest lines before the next release, download the repository itself instead: open the [GitHub repository](https://github.com/Finland6738/azeroth-unspoken), click the green **Code** button, then **Download ZIP**. Only the `AzerothUnspoken` folders inside it go into the game.

## Install

> **Note.** These are the folders of 0.3.5 and later. To update from 0.3.4 or earlier, read [Upgrading from 0.3.4 or earlier](#upgrading-from-034-or-earlier) first.

1. Close the game completely (a new version may bring new files, which the client finds only when it starts).
2. Open your game folder and go to `<WoW>\_forever_\Interface\AddOns`. Here `<WoW>` stands for the folder where World of Warcraft is installed on your computer. If the `AddOns` folder does not exist, create it.
3. From the unzipped download, copy **every folder whose name starts with `AzerothUnspoken`** into `AddOns`. The addon is one download made of several folders, and it needs all of them:
   - **`AzerothUnspoken`**: the addon itself;
   - **`AzerothUnspoken_enUS`** and **`AzerothUnspoken_itIT`**: one folder per language, with every line in that language (and, for Italian, the interface and the key binding names);
   - **`AzerothUnspoken_Kalimdor`** and **`AzerothUnspoken_EasternKingdoms`**: when each line of a continent is said (its words are in the language folders);
   - **`AzerothUnspoken_Romance18`** is **not** in this zip and is never on CurseForge: it is the optional 18+ pack of the romance tone *Explicit*, for adults who want it: from 0.3.4 it is a zip of its own on the same Releases page (`AzerothUnspoken_Romance18-<version>.zip`); 0.3.3 and earlier have none. Without it nothing changes. See [[Relationships|Relationships]].
   - **`AzerothUnspoken_Example`**, a small sample phrase pack (a few lines for fishing and for some places), and **`AzerothUnspoken_Versi`**, the verses pack (inscriptions, songs and rhymes, see [[Literary Forms|Literary-Forms]]). These two are optional. See [[Phrase Packs|Phrase-Packs]].
4. Start the game. On the character selection screen click **AddOns** and make sure every **Azeroth Unspoken** entry is ticked (you may leave out a language you do not want). Several are marked *Load on demand*: that is expected (see below).

![Illustrative mockup: the AddOns list with one entry per language](../specs/mockups/au-addons-list-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the AddOns list. Each language is one entry; unticking it removes that language.*

You do not choose anything else. The addon reads **only the language you chose**, never the other one (its lines come in at login, all of them), reads a continent folder **only while you are on that continent**, and keeps ready only the lines of the **area** you are in: a zone, or a capital with the zone around it (Durotar and Orgrimmar are one area). When you walk into another area, the lines of the old one are put away and those of the new one are prepared, a little at a time over the next frames so that the game does not stutter; the lines of the new area start once it is ready, at once for the areas of today and after a few seconds for the largest, and the general lines speak meanwhile. It does this by itself, when you log in and when you travel, and never during a fight. What an area you left keeps in memory until you reload is small; if you travel through a great many areas without reloading, the oldest ones may be put away for good until the next `/reload` (`/au packs` names them). Races, classes, weather and situations are not separate folders: they are part of the lines. Of the lines written for one class or one race, the addon keeps in memory only those of **your character's** class and race: a warrior orc never loads the lines a mage or a human says about themselves, which saves most of the memory once the lines grow. The lines about someone else's race or class (a dwarf you greet, the class of your target) are always there. Another character loads its own when you log in with it.

Inside `AzerothUnspoken` there is a `Media` folder with the addon's pictures and three fonts (about 2.3 MB). The addon uses them: the narrator box, the buttons and the windows are drawn with them. Copy the folder with the rest, and if you ever add or replace a font file, restart the game (a new font is read at start, not on `/reload`). Where each one comes from is in [docs/third-party.md](https://github.com/Finland6738/azeroth-unspoken/blob/main/docs/third-party.md).

The other files and folders in the download are for developers: do not copy them into `AddOns`.

After installation the folder should look like this:

```
<WoW>\_forever_\Interface\AddOns\
    AzerothUnspoken\
        AzerothUnspoken.toc
        Core\  Data\  Engine\  Integration\  Systems\  UI\  ...
    AzerothUnspoken_enUS\
    AzerothUnspoken_itIT\
    AzerothUnspoken_Kalimdor\
    AzerothUnspoken_EasternKingdoms\
    AzerothUnspoken_Example\        (optional)
    AzerothUnspoken_Versi\          (optional)
```

### "Load on demand" in the AddOns list

In the game's AddOns list, the language and continent folders are marked *Load on demand*. It means the game does not read them at login: Azeroth Unspoken asks for the one it needs, when it needs it. Leave the continent folders ticked, and the folder of every language you use. In the list the language folders are called *Azeroth Unspoken: English* and *Azeroth Unspoken: Italian*, one entry per language: unticking one removes that language (its lines, and for Italian its interface), and it leaves the language list. See [[Languages]]. If the folder of the language you chose is missing or unticked, the addon says so in the chat and carries on with what it has (see [[Troubleshooting]]). A missing or unticked **continent** folder is not reported: the general lines still cover every place, and only the lines written for that continent are absent (`/au packs` shows what is loaded).

> **Tip.** A common mistake is a folder nested one level too deep, such as `AddOns\azeroth-unspoken-main\AzerothUnspoken`. The game only sees folders that sit directly inside `AddOns`.

## Check that it works

Enter the world with a character. You should see:

- after a few seconds, the [[setup wizard|First-Run-Wizard]] (only the first time);
- a small round **speak button** with the addon's logo, beside the narrator box (you can hide it, see [[Settings]]);
- `/au` in the chat box prints the list of commands.

Type `/au debug` to see a short diagnostic report: the addon version, your client and what the client allows the addon to do. See [[Troubleshooting]].

## Update

1. Close the game.
2. Download the new version as above.
3. Delete **every** folder whose name starts with `AzerothUnspoken` from `AddOns` (the addon, the language folders, the continent folders and any phrase pack you use).
4. Copy the folders of the new download into `AddOns`. A new version can add or retire folders: copy all of them.

Your settings, journal, relationships and stories are **not** stored in the addon folder, so replacing the folder keeps them. They live in the game's saved-data folder (see [[Privacy and Data|Privacy-and-Data]]).

> **Tip.** Delete the old folders before copying the new ones, instead of copying over them. That way no file from an old version is left behind.

### Upgrading from 0.3.4 or earlier

From 0.3.5 each language is one folder. Follow the steps above: delete every `AzerothUnspoken*` folder, then extract the new zip (and, if you use it, the new 18+ pack zip). If you copy over the old folders instead:

- `AzerothUnspoken_Kalimdor_enUS`, `AzerothUnspoken_Kalimdor_itIT`, `AzerothUnspoken_EasternKingdoms_enUS` and `AzerothUnspoken_EasternKingdoms_itIT` are no longer part of the download. Left on disk they do no harm: the addon never loads them, names them once (in the chat and in the settings), and you can delete them.
- The old Italian interface files inside `AzerothUnspoken\Data\itIT` stay on disk too, and are never loaded.
- If the addon says a language folder is from an earlier version, delete every `AzerothUnspoken*` folder and copy the new download.

## Uninstall

1. Delete every folder whose name starts with `AzerothUnspoken` from `AddOns`.
2. If you also want to remove your saved data, delete the files named `AzerothUnspoken.lua` (one for the account, one for each character) from the saved-data folders described in [[Privacy and Data|Privacy-and-Data]].

## What you will see

- The first time: the setup wizard, in English unless you pick Italiano on its first page. If you already used Italian, an update keeps it.
- The narrator box, near the bottom centre of the screen, when a line appears. You can move it by dragging.
- The speak button, which you can drag with the right mouse button; a right click without moving opens a menu with the parts of the addon's window (Journal, Relationships, Soul, Settings) and the pause.

Next: [[First-Run Wizard|First-Run-Wizard]].
