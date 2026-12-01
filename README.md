<p align="center">
  <a href="https://swe-agent.com/latest/">
    <img src="assets/swe-agent-banner.png" alt="swe-agent.com" style="height: 7em" />
  </a>
</p>

<p align="center">
<a href="https://swe-agent.com/latest/"><img src="https://img.shields.io/badge/Docs-green?style=for-the-badge&logo=materialformkdocs&logoColor=white" alt="Docs"></a>
<a href="https://swe-bench.slack.com"><img src="https://img.shields.io/badge/Slack-4A154B?style=for-the-badge&logo=slack&logoColor=white" alt="Slack"></a>
<a href="https://arxiv.org/abs/2405.15793"><img src="https://img.shields.io/badge/arxiv-2405.15793-red?style=for-the-badge&logo=arxiv&logoColor=white&labelColor=black" alt="arxiv 2405.15793"></a>
</p>

<p align="center">
  <a href="https://github.com/SWE-agent/mini-swe-agent/">
    <img src="assets/warning.png" alt="mini-swe-agent.com" style="height: 7em" />
  </a>
</p>

> [!warning]
> Most of our current development effort is on [mini-swe-agent](https://github.com/SWE-agent/mini-swe-agent/),
> which has superseded SWE-agent. It matches the performance performance of SWE-agent, while being
> much simpler.
> See the [FAQ](https://mini-swe-agent.com/latest/faq/) for more details about the differences.
> Our general recommendation is to use mini-SWE-agent instead of SWE-agent going forward.


SWE-agent enables your language model of choice (e.g. GPT-4o or Claude Sonnet 4) to autonomously use tools to
[fix issues in real GitHub repositories](https://swe-agent.com/latest/usage/hello_world),
[find cybersecurity vulnerabilities](https://enigma-agent.com/), or
[perform any custom task](https://swe-agent.com/latest/usage/coding_challenges).

* ✅ **State of the art** on SWE-bench among open-source projects
* ✅ **Free-flowing & generalizable**: Leaves maximal agency to the LM
* ✅ **Configurable & fully documented**: Governed by a single `yaml` file
* ✅ **Made for research**: Simple & hackable by design

SWE-agent is built and maintained by researchers from Princeton University and Stanford University.

## 📣 News

* July 24: [Mini-SWE-Agent](https://github.com/SWE-agent/mini-SWE-agent) achieves 65% on SWE-bench verified in 100 lines of python!
* May 2: [SWE-agent-LM-32b](https://github.com/SWE-bench/SWE-smith) achieves open-weights SOTA on SWE-bench
* Feb 28: [SWE-agent 1.0 + Claude 3.7 is SoTA on SWE-Bench full](https://x.com/KLieret/status/1895487966409298067)
* Feb 25: [SWE-agent 1.0 + Claude 3.7 is SoTA on SWE-bench verified](https://x.com/KLieret/status/1894408819670733158)
* Feb 13: [Releasing SWE-agent 1.0: SoTA on SWE-bench light & tons of new features](https://x.com/KLieret/status/1890048205448220849)
* Dec 7: [An interview with the SWE-agent & SWE-bench team](https://www.youtube.com/watch?v=fcr8WzeEXyk)

## 🚀 Get started!

👉 Try SWE-agent in your browser: [![Open in GitHub Codespaces](https://img.shields.io/badge/Open_in_GitHub_Codespaces-gray?logo=github)](https://codespaces.new/SWE-agent/SWE-agent) ([more information](https://swe-agent.com/latest/installation/codespaces/))

Read our [documentation][docs] to learn more:

* [Installation](https://swe-agent.com/latest/installation/source/)
* [Hello world from the command line](https://swe-agent.com/latest/usage/hello_world/)
* [Benchmarking on SWE-bench](https://swe-agent.com/latest/usage/batch_mode/)
* [Frequently Asked Questions](https://swe-agent.com/latest/faq/)

[docs]: https://swe-agent.com

## Say hello after you clone

Git does not run scripts when you clone, so this greeting waits until you ask for it. It only prints text: a Windows 95-style boot logo, then either a joke stop screen or one classic Windows Easter egg. It does not change settings, write files, install anything, or open a network connection.

```bash
git clone https://github.com/mannoss-web/swe-agent-easter-eggs.git && cd swe-agent-easter-eggs && ./hello.sh
```

Windows Command Prompt:

```bat
git clone https://github.com/mannoss-web/swe-agent-easter-eggs.git && cd swe-agent-easter-eggs && hello.bat
```

Windows PowerShell (the execution-policy flag applies only to that process):

```powershell
git clone https://github.com/mannoss-web/swe-agent-easter-eggs.git; Set-Location swe-agent-easter-eggs; powershell -NoProfile -ExecutionPolicy Bypass -File .\hello.ps1
```

`./hello.sh --list` prints the whole catalog below. `--boot`, `--bsod`, and `--fact` pick one screen. `hello.bat` and `hello.ps1` take the same flags. With no arguments you get the logo and then either the joke screen or one egg.

## Windows Easter eggs

Real eggs, with the version they belong to and the steps that open them. Later releases removed most of these. Nothing in this list is launched by the hello scripts; those scripts only describe them. The same notes live in `scripts/hello/facts`, which is what the greeting reads.

### Windows 3.1 developer credits

Windows 3.1 and Windows for Workgroups 3.1.

Hold Ctrl+Shift, open Help then About Program Manager, and double-click the Windows flag logo. Click OK and repeat that sequence: a waving flag appears, and the next time a caricature of Bill Gates, Steve Ballmer, Brad Silverberg, or a teddy bear stands beside scrolling developer names. The same About-box steps are reported in other programs that shipped with Windows 3.1. Reports for Windows for Workgroups 3.11 describe fewer of these scenes.

### Windows 95 Product Team credits

Windows 95 (original shell; also early Windows NT 4.0 builds).

Create a new folder and rename it, in this order and with this exact spelling: and now, the moment you've all been waiting for -- then we proudly present for your viewing pleasure -- then The Microsoft Windows 95 Product Team! Open the folder. Names float on a blue background while music plays. It stops working after the Internet Explorer 4 desktop update replaces the shell. Early NT 4.0 builds use NT in place of 95 in the last name.

### Excel 95 Hall of Tortured Souls

Excel 95 (version 7.0, in Office 95).

Open a blank workbook, select all of row 95, and press Tab so column B is the active cell. Open Help, then About Microsoft Excel. Hold Ctrl+Alt+Shift and click the Tech Support button. A window titled Hall of Tortured Souls opens, a Doom-style hallway. Arrow keys move, C looks down, and D looks up. Face the wall behind the start and type excelkfa to open a path to developer portraits and the credits. Later Excel releases do not include it.

### Excel 97 flight simulator

Excel 97 (version 8.0, in Office 97).

On a blank worksheet press F5, go to the range X97:L97, and press Tab so M97 is active. Hold Ctrl+Shift and click the Chart Wizard button on the toolbar. You fly over a landscape: steer with the mouse, and use the mouse buttons to move forward and back. A distant obelisk scrolls the Excel credits. Esc leaves the flight. If DirectDraw is unavailable, Excel shows those credits as text instead of the flight. Later Excel releases do not include it.

### Word 97 pinball

Word 97 (in Office 97).

In a new document type Blue with a capital B, select that word, and in Format then Font set the style to Bold and the color to Blue. Type one space after the word. Open Help, then About Microsoft Word, hold Ctrl+Shift, and click the Word logo. Z is the left flipper, M is the right flipper, and Esc returns to the document. Developer names scroll beside the table.

### 3D Pinball Space Cadet hidden test

3D Pinball for Windows - Space Cadet, in Plus! for Windows 95 and bundled with Windows NT 4.0, Windows 2000, Windows Me, and Windows XP.

During a game, type hidden test in lowercase, including the space. A debug mode sticks the ball to the mouse pointer so you can drag it around the table. Space Cadet is the table Microsoft licensed from Full Tilt! Pinball. Windows Vista and later do not include the game.

### Minesweeper xyzzy pixel

Classic Minesweeper from the Windows Entertainment Pack, Windows 3.1, Windows 2000, and Windows XP.

Start a game, type xyzzy, then press Shift+Enter. The single pixel at the top-left corner of the screen turns white when the pointer is over a safe square and black when it is over a mine. The name xyzzy comes from Colossal Cave Adventure. The cheat is not in the Minesweeper rewritten for Windows Vista and later. On Windows 95, Windows 98, and Windows NT 4.0 that corner pixel often stayed hidden while the usual Explorer desktop was running.

### God Mode folder

Windows Vista and later, including Windows 7, 8, 10, and 11. Not Windows XP.

Create a new empty folder and name it GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}. Any words can stand in front of the dot; the GUID opens the All Tasks view of Control Panel, nicknamed God Mode. The icon changes to Control Panel and lists settings tasks in one place. Do not create this folder on 64-bit Windows Vista: Explorer is known to crash until the folder is removed. On some Windows 10 and Windows 11 builds the new name displays blank, and the shortcut still opens.

### Telnet Star Wars

Any computer with a telnet client, including the client that shipped with Windows.

Run telnet towel.blinkenlights.nl. When that host accepts the connection it plays an ASCII animation of Star Wars Episode IV drawn by Simon Jansen. Towel nods to The Hitchhiker's Guide to the Galaxy, and blinkenlights is an old hacker joke. This is not a Microsoft feature. Windows Vista and later leave the Telnet Client turned off until you enable it, and the server is not always reachable. These hello scripts do not connect anywhere.

## SWE-agent for offensive cybersecurity (EnIGMA) <a name="enigma"></a>

<img src="https://github.com/user-attachments/assets/84599168-11a7-4776-8a49-33dbf0758bb2" height="80px"></img>

[SWE-agent: EnIGMA][enigma] is a mode for solving offensive cybersecurity (capture the flag) challenges.
EnIGMA achieves state-of-the-art results on multiple cybersecurity benchmarks (see [leaderboard](https://enigma-agent.com/#results)).
Please use [SWE-agent 0.7](https://github.com/SWE-agent/SWE-agent/tree/v0.7) while we update EnIGMA for 1.0.

[enigma]: https://enigma-agent.com
[SWE-bench]: https://github.com/SWE-bench/SWE-bench
[nyu-ctf]: https://arxiv.org/abs/2406.05590

In addition, you might be interested in our other projects:


<div align="center">
  <a href="https://github.com/SWE-agent/mini-SWE-agent"><img src="docs/assets/mini_logo_text_below.svg" alt="Mini-SWE-Agent" height="120px"></a>
   &nbsp;&nbsp;
  <a href="https://github.com/SWE-agent/SWE-ReX"><img src="docs/assets/swerex_logo_text_below.svg" alt="SWE-ReX" height="120px"></a>
   &nbsp;&nbsp;
  <a href="https://github.com/SWE-bench/SWE-bench"><img src="docs/assets/swebench_logo_text_below.svg" alt="SWE-bench" height="120px"></a>
  &nbsp;&nbsp;
  <!-- <a href="https://github.com/SWE-agent/SWE-agent"><img src="docs/assets/sweagent_logo_text_below.svg" alt="SWE-agent" height="120px"></a> -->
  <a href="https://github.com/SWE-bench/SWE-smith"><img src="docs/assets/swesmith_logo_text_below.svg" alt="SWE-smith" height="120px"></a>
  &nbsp;&nbsp;
  <a href="https://github.com/SWE-bench/sb-cli"><img src="docs/assets/sbcli_logo_text_below.svg" alt="sb-cli" height="120px"></a>
</div>

## Contributions <a name="contributions"></a>

If you'd like to contribute to the codebase, we welcome [issues](https://github.com/SWE-agent/SWE-agent/issues) and [pull requests](https://github.com/SWE-agent/SWE-agent/pulls)! For larger code changes, we always encourage discussion in issues first.

## Citation & contact <a name="citation"></a>

SWE-agent is an academic project started at Princeton University by John Yang*, Carlos E. Jimenez*, Alexander Wettig, Kilian Lieret, Shunyu Yao, Karthik Narasimhan, and Ofir Press.
Contact person: [John Yang](https://john-b-yang.github.io/), [Carlos E. Jimenez](http://www.carlosejimenez.com/), and [Kilian Lieret](https://www.lieret.net/) (Email: johnby@stanford.edu, carlosej@cs.princeton.edu, kl5675@princeton.edu).

If you found this work helpful, please consider citing it using the following:

<details>
<summary> SWE-agent citation</summary>

```bibtex
@inproceedings{yang2024sweagent,
  title={{SWE}-agent: Agent-Computer Interfaces Enable Automated Software Engineering},
  author={John Yang and Carlos E Jimenez and Alexander Wettig and Kilian Lieret and Shunyu Yao and Karthik R Narasimhan and Ofir Press},
  booktitle={The Thirty-eighth Annual Conference on Neural Information Processing Systems},
  year={2024},
  url={https://arxiv.org/abs/2405.15793}
}
```
</details>

If you used the summarizer, interactive commands or the offensive cybersecurity capabilities in SWE-agent, please also consider citing:

<details>
<summary>EnIGMA citation</summary>

```bibtex
@misc{abramovich2024enigmaenhancedinteractivegenerative,
      title={EnIGMA: Enhanced Interactive Generative Model Agent for CTF Challenges},
      author={Talor Abramovich and Meet Udeshi and Minghao Shao and Kilian Lieret and Haoran Xi and Kimberly Milner and Sofija Jancheska and John Yang and Carlos E. Jimenez and Farshad Khorrami and Prashanth Krishnamurthy and Brendan Dolan-Gavitt and Muhammad Shafique and Karthik Narasimhan and Ramesh Karri and Ofir Press},
      year={2024},
      eprint={2409.16165},
      archivePrefix={arXiv},
      primaryClass={cs.AI},
      url={https://arxiv.org/abs/2409.16165},
}
```
</details>


## 🪪 License <a name="license"></a>
MIT. Check `LICENSE`.


<div align="center">

[![Pytest](https://github.com/SWE-agent/SWE-agent/actions/workflows/pytest.yaml/badge.svg)](https://github.com/SWE-agent/SWE-agent/actions/workflows/pytest.yaml)
[![build-docs](https://github.com/SWE-agent/SWE-agent/actions/workflows/build-docs.yaml/badge.svg)](https://github.com/SWE-agent/SWE-agent/actions/workflows/build-docs.yaml)
[![codecov](https://codecov.io/gh/SWE-agent/SWE-agent/graph/badge.svg?token=18XAVDK365)](https://codecov.io/gh/SWE-agent/SWE-agent)
[![pre-commit.ci status](https://results.pre-commit.ci/badge/github/SWE-agent/SWE-agent/main.svg)](https://results.pre-commit.ci/latest/github/SWE-agent/SWE-agent/main)
[![Markdown links](https://github.com/SWE-agent/SWE-agent/actions/workflows/check-links-periodic.yaml/badge.svg)](https://github.com/SWE-agent/SWE-agent/actions/workflows/check-links-periodic.yaml)

</div>
