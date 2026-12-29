**Video: Claude Trading Skill India, NIFTY 50 Setup** (in Hinglish, public in January 2027 on [our channel](https://www.youtube.com/@NiftyScannerIN))

# Copy the prompts: NIFTY 50 skills in Claude Code

- [Set-up](#set-up)
- [1. Chart Scanner](#1-chart-scanner)
- [2. Entry Timer](#2-entry-timer)
- [3. Exit Planner](#3-exit-planner)
- [4. Budget Manager](#4-budget-manager)
- [5. Risk Manager](#5-risk-manager)
- [6. Time Machine](#6-time-machine)
- [7. Results Analyst](#7-results-analyst)
- [8. Ask it yourself](#8-ask-it-yourself)
- [The 4 skills we did not run](#the-4-skills-we-did-not-run)

Send the messages in this order. Some of them need a file that an earlier one saved. They all work on one saved old day, 19 October 2026. RELIANCE is only an example. For learning only, not advice.

## Set-up

**You need:** a Windows PC or a Mac, [Python 3.8 or newer](https://www.python.org/downloads/) (free), and [Claude Code](https://code.claude.com/docs/en/quickstart) (needs a paid Claude plan or paid API use).

**Step 1. Get the tool.** Open [this exact version on GitHub](https://github.com/nawed1111/india-trader-skill/tree/cd9767f40241ac914cd13e2a06fd3a60b3af42d4), press **Code**, then **Download ZIP**. Unpack it. Go into the folder where you see its README.

**Step 2. Open a command window in that folder.**

| Window | How |
|---|---|
| PowerShell | Click the address bar of the folder, type `powershell`, press Enter |
| Command Prompt | Click the address bar of the folder, type `cmd`, press Enter |
| Mac Terminal | Open Terminal, type `cd` and a space, drag the folder into the window, press Enter |

**Step 3. Check Python and Claude Code.** Both should show a version number.

PowerShell and Command Prompt (same commands):

```text
python --version
claude --version
```

Mac Terminal:

```bash
python3 --version
claude --version
```

No Claude Code yet? These are the commands from its [official guide](https://code.claude.com/docs/en/quickstart). Afterwards close the window and open it again in the same folder.

PowerShell and Command Prompt (same command):

```text
winget install Anthropic.ClaudeCode
```

Mac Terminal:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

**Step 4. Copy the 7 skills and the saved day into place.** Paste the block for your window, then press Enter. It only copies files inside this folder.

PowerShell ([setup-windows.ps1](setup-windows.ps1)):

```powershell
$s = ".\.claude\skills"; $o = ".\old-day"; $f = ".\tests\fixtures"
New-Item -ItemType Directory $s, $o, "$o\results" -Force | Out-Null
"scanner","entry","exit","budget","risk","analyst","timemachine" | ForEach-Object { Copy-Item ".\bharat-$_" $s -Recurse -Force }
Copy-Item "$f\bharat-scanner\wall5m-2026-10-19.json.gz" "$o\wall.json.gz"
Copy-Item "$f\bharat-entry\RELIANCE-2026-10-19-5m.json" "$o\chart.json"
Copy-Item "$f\bharat-timemachine\RELIANCE-60d5m.json.gz" "$o\history.json.gz"
Copy-Item "$f\bharat-analyst\RELIANCE" "$o\results" -Recurse -Force
```

Command Prompt ([setup-windows-cmd.bat](setup-windows-cmd.bat)):

```bat
xcopy bharat-scanner .claude\skills\bharat-scanner /E /I /Y /Q <nul
xcopy bharat-entry .claude\skills\bharat-entry /E /I /Y /Q <nul
xcopy bharat-exit .claude\skills\bharat-exit /E /I /Y /Q <nul
xcopy bharat-budget .claude\skills\bharat-budget /E /I /Y /Q <nul
xcopy bharat-risk .claude\skills\bharat-risk /E /I /Y /Q <nul
xcopy bharat-analyst .claude\skills\bharat-analyst /E /I /Y /Q <nul
xcopy bharat-timemachine .claude\skills\bharat-timemachine /E /I /Y /Q <nul
if not exist old-day mkdir old-day
copy /Y tests\fixtures\bharat-scanner\wall5m-2026-10-19.json.gz old-day\wall.json.gz
copy /Y tests\fixtures\bharat-entry\RELIANCE-2026-10-19-5m.json old-day\chart.json
copy /Y tests\fixtures\bharat-timemachine\RELIANCE-60d5m.json.gz old-day\history.json.gz
xcopy tests\fixtures\bharat-analyst\RELIANCE old-day\results\RELIANCE /E /I /Y /Q <nul
```

Mac Terminal ([setup-mac.sh](setup-mac.sh)):

```bash
mkdir -p .claude/skills old-day/results
for s in scanner entry exit budget risk analyst timemachine; do cp -R "bharat-$s" .claude/skills/; done
cp tests/fixtures/bharat-scanner/wall5m-2026-10-19.json.gz old-day/wall.json.gz
cp tests/fixtures/bharat-entry/RELIANCE-2026-10-19-5m.json old-day/chart.json
cp tests/fixtures/bharat-timemachine/RELIANCE-60d5m.json.gz old-day/history.json.gz
cp -R tests/fixtures/bharat-analyst/RELIANCE old-day/results/
```

**Step 5. Start Claude Code.** The same in all three windows:

```text
claude
```

The first time it asks you to sign in, then if you trust this folder. Look at the files before you say yes. Now type `/bharat`. Seven names should appear. If not, you are in the wrong folder.

**On Windows, if Claude cannot find Python,** send this:

**Hindi (Hinglish, Roman letters)**

```text
python use karo, python3 nahi
```

**English**

```text
use python, not python3
```

On a Mac the command is `python3`, so you do not need that message.

## 1. Chart Scanner

Where should I look? It checks 50 charts for one pattern.

**Hindi (Hinglish, Roman letters)**

```text
/bharat-scanner purane din ke 50 charts mein opening range breakout dhoondo, file old-day/wall.json.gz hai. 19 Oct 2026 ko 9:35 tak kitne match hue? aur 9:50 tak? chhoti table mein batao, internet mat use karna
```

**English**

```text
/bharat-scanner find opening range breakouts in the 50 charts of an old day, the file is old-day/wall.json.gz. on 19 Oct 2026, how many matched by 9:35? and by 9:50? show me a small table, don't use the internet
```

**What we got:** 50 charts checked. 2 matched by 9:35, 8 matched by 9:50.

**Check:**

- Opening range breakout means this: the tool takes the highest price of the first 15 minutes as a line. A chart matches only when a 5-minute candle closes above that line.
- We ask "by 9:50" (9:50 tak). If you ask "at 9:50", Claude can count only the charts that are above the line at that minute, and that was 7.
- A match is a pattern on a chart. It is not a reason to trade.

## 2. Entry Timer

When? It waits for a candle to finish.

**Hindi (Hinglish, Roman letters)**

```text
/bharat-entry RELIANCE ka chart dekho, file old-day/chart.json hai. 19 Oct 2026 ko 9:35 par entry banti thi kya? aur 9:50 par? 9:50 wali save kar lo
```

**English**

```text
/bharat-entry look at the RELIANCE chart, the file is old-day/chart.json. on 19 Oct 2026, was there an entry at 9:35? and at 9:50? save the 9:50 one
```

**What we got:** At 09:35: waiting, the price was Rs 8.40 below the line. At 09:50: triggered, because a candle had closed above the line. No order was placed.

**Check:**

- At 09:35 one candle was still being made. The tool does not count it until it closes.
- "Triggered" only means the rule was met.
- The second check saves a small file, `trader/entry.json`. Message 3 needs it.

## 3. Exit Planner

Where do I get out? The stop and the target are written down first.

**Hindi (Hinglish, Roman letters)**

```text
/bharat-exit isi entry ka exit plan banao, time wahi 9:50. stop opening range ke beech mein, target utna hi door. ek share par risk kitna hai? save kar lo, chhoti table mein batao
```

**English**

```text
/bharat-exit make an exit plan for this same entry, same time 9:50. put the stop in the middle of the opening range and the target just as far away. what's the risk on one share? save it and show me a small table
```

**What we got:** Entry 1,227.80, stop 1,215.35, target 1,240.25, risk Rs 12.45 on one share.

**Check:**

- Entry minus stop: 1,227.80 - 1,215.35 = 12.45.
- The stop stands in the middle of the first 15 minutes' range. The target is just as far away on the other side.
- A stop is a plan, not a promise. In a fast market the real price can be worse.

## 4. Budget Manager

How many shares fit my loss limit?

**Hindi (Hinglish, Roman letters)**

```text
/bharat-budget ek trade mein 1,000 rupaye se zyada loss nahi chahiye, time 9:51. kitne share le sakte hain? aur charges na hote toh kitne? config nahi hai, example se bana lo aur save karo. bas chhoti table mein jawab do
```

**English**

```text
/bharat-budget I don't want to lose more than 1,000 rupees in one trade, time 9:51. how many shares can I take? and how many if there were no charges? there is no config yet, make it from the example and save it. just give me a small table
```

**What we got:** 73 shares. Without charges it would be 80.

**Check:**

- Without charges: 1,000 / 12.45 = 80.3, so 80 whole shares.
- Brokerage and tax are part of the loss too. That is why the number drops to 73.
- Rs 1,000 is only our example limit.

## 5. Risk Manager

Does this order break a rule?

**Hindi (Hinglish, Roman letters)**

```text
/bharat-risk ye order mere rules mein hai kya? time 9:51. phir ek share badha kar dobara check karo, sirf copy mein. bas chhoti table chahiye, quantity, loss aur PASS ya BLOCK
```

**English**

```text
/bharat-risk is this order inside my rules? time 9:51. then add one share and check again, only in a copy. I just need a small table with quantity, loss and PASS or BLOCK
```

**What we got:** 73 shares: loss Rs 987.73, PASS. 74 shares: loss Rs 1,000.26, BLOCK. Only 26 paise over the limit.

**Check:**

- The limit is the Rs 1,000 from message 4.
- PASS means your own limits are kept. It does not mean the trade is good.
- The extra share is only in a copy. The first order file should stay at 73.

## 6. Time Machine

What could have happened next? It plays the rest of the day 10,000 times.

**Hindi (Hinglish, Roman letters)**

```text
/bharat-timemachine isi plan ko 10,000 baar chala kar dekho, 9:50 se 3:15 tak. history file old-day/history.json.gz hai. target pehle, stop pehle, ya dono nahi? bas teeno percent aur tool ka verdict batao, chhota jawab
```

**English**

```text
/bharat-timemachine play this same plan 10,000 times, from 9:50 to 3:15. the history file is old-day/history.json.gz. target first, stop first, or neither? just the three percentages and the tool's verdict, keep it short
```

**What we got:** Target first 17.0%, stop first 17.7%, neither 65.3%.

**Check:**

- The three numbers add up to 100%.
- These are simulated replays, built from the share's own older candles. They do not tell you what comes next.
- The tool's own words for this result: "Close to a coin flip".

## 7. Results Analyst

How is the company doing? No chart here, only its quarterly results.

**Hindi (Hinglish, Roman letters)**

```text
/bharat-analyst RELIANCE ke 5 quarter ki chhoti table banao, bas bikri, ek year mein kitni badhi, aur EBITDA margin. files old-day/results mein hain, internet mat use karna. phir ek line mein batao kya badla
```

**English**

```text
/bharat-analyst make a small table of 5 quarters of RELIANCE, just sales, growth over one year and EBITDA margin. the files are in old-day/results, don't use the internet. then tell me in one line what changed
```

**What we got:** Sales up 28.6% from the same quarter a year before. EBITDA margin down from 17.7% to 17.0%.

**Check:**

- EBITDA margin is what is left from every Rs 100 of sales before interest, tax and depreciation (wear and tear of machines and buildings).
- Look at the date. The September 2026 results were filed on 30 October 2026, so nobody had them on 19 October.
- The two oldest quarters say n/a for the yearly change, because the quarters before them are not in the file.

## 8. Ask it yourself

Did not understand? Ask in your own words.

**Hindi (Hinglish, Roman letters)**

```text
scanner mein sirf 8 hi kyun match hue? simple hindi mein samjhao, ek example ke saath
```

**English**

```text
why did only 8 match in the scanner? explain it in simple english, with one example
```

**What we got:** A simple answer with RELIANCE as the example: at 09:35 it was below the line, at 09:50 a candle had closed above it.

**Check:**

- The reason should be the rule from message 1: a candle has to close above the line. Touching it is not enough.
- Send this in the same chat, so Claude still knows the scan.

## The 4 skills we did not run

The set-up above leaves these four out.

| Skill | What it does |
|---|---|
| `bharat-alerts` (Price Alerts) | Tells you when a price, a stop or a time is reached. It does not send orders. |
| `bharat-news` (News Monitor) | Shows new company notices from NSE and Yahoo headlines for the shares you follow. It does not repeat the ones you have seen. |
| `bharat-insider` (Insider Tracker) | Shows what company insiders and big investors bought or sold, from public filings. |
| `bharat-broker` (Order Executor) | Writes orders. It starts on paper only. **Once Zerodha is connected it can send real orders.** We did not run it. |

## Good to know

- **What we tested:** all three set-up scripts ran on a Windows PC. For the Mac script we checked only that it copies the right files. We have not tried it on a real Mac.
- **English messages:** the video uses the Hinglish ones. The English ones are our translation and we did not run them, so your answer can look different.
- **The saved day is old Yahoo and NSE data** that comes with the tool. For fresh prices the tool asks Yahoo by program. [Yahoo's terms](https://legal.yahoo.com/us/en/yahoo/terms/otos/index.html) ask for permission before automated collecting. Read them before any live use.
- **Never type an API key, a password or a login code into a chat.**
- **Who made the tool:** India version by [Nawed Anjum](https://github.com/nawed1111/india-trader-skill/tree/cd9767f40241ac914cd13e2a06fd3a60b3af42d4), original by [Jake Schincariol](https://github.com/Jakeschincariol/day-trader-skill). Both are free under the MIT licence. We are not connected with them, or with Anthropic, Yahoo, NSE or Zerodha.

[Back to the main page: prompts of all our Claude videos](../README.md)
