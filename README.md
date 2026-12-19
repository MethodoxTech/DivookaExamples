# Divooka Examples

The example documents that ship with [Divooka Explore](https://wiki.methodox.io/Editors/DivookaExplore) and [Divooka Compute](https://wiki.methodox.io/Editors/DivookaCompute), published for reading online. The [Methodox Wiki](https://wiki.methodox.io/Editors/DivookaExamples) shows every one of them with its graphs drawn in the page, and explains what each does and how. To run an example, open it in Divooka: **New from examples** (Ctrl+Shift+E) lists them all, and a document downloaded from here opens there too.

This is a publication, not where the examples are written: each publication copies the packs as the editors ship them at one commit of their own repositories, and is tagged. It is not kept in step with every change.

| Folder | What | Source |
|-|-|-|
| [`Explore/`](Explore) | Divooka Explore's pack: 428 documents in 42 categories | Methodox-Technologies/Divooka_Explore_Examples at `6f68cfd1a6` (2026-12-19) |
| [`Compute/`](Compute) | Divooka Compute's pack: 83 documents in 14 categories | Methodox-Technologies/Divooka_Compute_Examples at `7374cc7d07` (2026-12-19) |
| [`Pictures/`](Pictures) | Each example's thumbnail and preview as JPEG, for web pages | Made from the packs' PNG pictures |
| [`manifest.json`](manifest.json) | Every category and example: its file, size and SHA-256, its pictures, and what the document says about itself - title, description, graphs and the libraries it calls | Read from the documents |

A category is a folder, as New from examples shows it, with a `README.txt` saying what it holds. A `.dvk` is a Divooka document. A `.dvb` is an app bundle: a zip holding the document (`entry.dvk`) and the files it needs, such as pictures or data.

## Through the CDN

Each publication is tagged twice. `2026.12.19` is this branch as published. jsDelivr refuses a repository over 50 MB, so what it serves is kept on the [`cdn`](../../tree/cdn) branch, tagged `cdn-2026.12.19`: every document up to 1 MB, the JPEG pictures and the manifest.

```
https://cdn.jsdelivr.net/gh/MethodoxTech/DivookaExamples@cdn-2026.12.19/Explore/Basics/Hello%20World.dvk
```

The 17 documents over 1 MB are read from GitHub at the tag instead, which serves them to a web page as well:

```
https://raw.githubusercontent.com/MethodoxTech/DivookaExamples/2026.12.19/Explore/Procedural%20Terrains/Badlands.dvb
```

`manifest.json` marks each of them `raw`.

## Using them

The examples are Methodox Technologies' work, published to be read, studied and opened in Divooka. Some carry material by others - a model, a picture, a sound, a dataset - credited in the example's own description or notes, under that material's own licence.
