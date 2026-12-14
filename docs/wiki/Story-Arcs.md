# Story Arcs

**Story Arcs** are small personal stories of your character. They grow out of real things that happen while you play, unfold over time, and ask you to make the choices that matter.

> Stories are tellings, **not quests**. They give no rewards and have no effect on the game. They are the narrator's way of noticing a thread in your character's life.

## What it is

Each story begins only from a **real event**: going back somewhere, meeting someone again and again, a loss, a journey. It moves through a few states:

**still closed → discovered → pondered → concluded**

At one point the story asks you a question, with a few possible answers. Your answer shapes how it ends. When a story ends, it leaves a **permanent memory** in your [[journal|Memory-and-Journal]].

At most **two stories** are under way at the same time (you can lower it to one). The nemeses (below) have slots of their own.

## The stories

| Story | Id | How it begins |
|---|---|---|
| **The Path Found Again** | `path` | You go back to the starting zone of your race, after level 12. A story about who you were and who you are. |
| **A Familiar Face** | `knownface` | After level 5, an innkeeper, merchant, trainer, flight master or banker you keep meeting stops being a stranger. It grows as you get to know each other. |
| **The Place of the Fall** | `fallen` | Your first death after level 10. You go back to where you fell, and carry it with you as you go on. It closes at your next level, or, at the maximum level where there is none, at a change of zone an hour after you went back. It never begins if your character avoids the topic of death. |
| **The Three Gates** | `capitals` | After level 10, having visited two capitals, you walk into a third. A story about what one looks for in passing city gates. |
| **Nemeses** | `nemesis` | An elite or rare NPC kills you in the open world. One story **for each** nemesis, *The Shadow of …* with its name, at most three at a time (more killers wait for a free place, the ten most recent are kept): *the mark*, *the long shadow*, *the feud* as it keeps bringing you down, concluded by its fall at your hand. See [[Relationships|Relationships]]. It never begins if your character avoids the topic of death. |

## How to use it

Stories run by themselves. When something needs you, a discreet notice appears in the narrator box:

> A story can begin: "The Path Found Again". The journal says how (/au stories).

> A story waits for your choice: "The Three Gates" (/au stories journal).

### The Stories page

Open the [[journal|Memory-and-Journal]] and choose the **Stories** page, or type `/au stories journal`. You see the stories **under way**, your **Nemeses** (with how many of the three slots are taken), those that **can begin**, those **concluded**, and those **skipped or disabled**. Click **Open** on a story to see its state, what you chose so far and what it is waiting for (**Back to the list** goes back). From there you can:

- **Begin the story**, if it can begin;
- **Choose** an answer, when it waits for your choice, or **Go on with the story**;
- **Suspend** it (it stays as it is and frees a slot), **Resume** it;
- **Skip** it;
- **Disable** it (it neither opens nor moves on), or **Enable** it again.

You can also **Suspend all stories** or **Skip all stories**.

## Commands

| Command | What it does |
|---|---|
| `/au stories` | lists your stories (also `list`, `lista`, `elenco`) |
| `/au stories journal` | opens the Stories page of the journal |
| `/au stories choose <story> [option]` | answers a story's question, or moves it on |
| `/au stories start <story>` | begins a story that can begin |
| `/au stories suspend <story\|all>` | suspends one story, or all |
| `/au stories resume <story>` | resumes a suspended story |
| `/au stories skip <story\|all>` | skips one story, or all |
| `/au stories disable <story\|all>` | disables a story; `all` turns stories off |
| `/au stories enable <story\|all>` | enables a story; `all` turns stories on |
| `/au stories max <1\|2>` | how many stories at the same time (default 2) |
| `/au stories on` · `off` | turns all stories on or off |
| `/au stories status` | prints the internal state, for troubleshooting |

A story can be named by its id (`path`, `knownface`, `fallen`, `capitals`) or by its title. A nemesis is named by its title (`/au stories suspend the shadow of grimtusk`) or by the id `/au stories list` prints for it (`nemesis#…`); `/au stories disable nemesis` turns all nemeses off. `/au stories list` shows the possible answers when a story is waiting, for example:

```
/au stories choose capitals crossroads
```

## Settings

| Setting | Default | Where |
|---|---|---|
| Stories module | on | **[[Settings|Settings#modules]] > Modules**; `/au stories on\|off` |
| Stories at once | 2 | **[[Settings|Settings#stories]] > General**; `/au stories max <1\|2>` |
| Single stories | all enabled | the Stories page, `/au stories enable\|disable` |

Story progress is saved **per character**.

## Privacy

Stories are private. Their lines stay in the narrator box and never go to chat, and nothing of a story is shared with anyone.

## What you will see

- Rarely, a notice that a story can begin or waits for you.
- Story lines in the narrator box at the key moments.
- In the journal, the Stories page, and a permanent memory when a story ends.

![Illustrative mockup: the journal, Stories tab with the nemeses](../design/mockups/png/journal-stories.png)

*Illustrative mockup, not an in-game screenshot: a story under way, the stories of two nemeses, a story that can begin. The pictures on this page still show the windows as they were before they became one window (they are redrawn in step UI-AC5).*

![Illustrative mockup: a story waiting for a choice](../design/mockups/png/journal-story-detail.png)

*Illustrative mockup, not an in-game screenshot: a story waiting for your choice, with its three answers.*

![Illustrative mockup: a nemesis story in the journal](../design/mockups/png/journal-nemesis.png)

*Illustrative mockup, not an in-game screenshot: the page of a nemesis story (the foe is invented).*

## Tips

- If you do not want stories at all, turn the **Stories** module off. Nothing else changes.
- If a story touches something you would rather not play, skip or disable it, or add the topic to your [[topics to avoid|Character-Soul-and-Total-RP-3]].
- Some steps wait for time to pass or for you to be in the right place: if a story does not move on, it is probably waiting for that. The story's page in the journal says what it waits for.
