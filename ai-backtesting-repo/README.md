**Video: Free AI Backtesting Tool: NIFTY Strategy Test Kaise Kare?** (in Hinglish, public in January 2027 on [our channel](https://www.youtube.com/@NiftyScannerIN))

# AI backtesting with a free GitHub repo: all commands and messages

- [What the repo gives you](#what-the-repo-gives-you)
- [What you need](#what-you-need)
- [Set-up](#set-up)
- [1. Look at the data](#1-look-at-the-data)
- [2. Run a ready rule and get the report](#2-run-a-ready-rule-and-get-the-report)
- [3. The window with buttons](#3-the-window-with-buttons)
- [4. Your own rule](#4-your-own-rule)
- [5. Your own data](#5-your-own-data)
- [6. The AI skill writes a rule](#6-the-ai-skill-writes-a-rule)
- [7. Our two checks](#7-our-two-checks)
- [Credit and licence](#credit-and-licence)

A backtest runs a rule on old data to see what would have happened. No real money, no orders. For learning only, not advice. Nobody should trade a rule because of this page.

## What the repo gives you

- About one month of old NIFTY data, no broker login
- Candles from 1 minute to 1 day
- Two ready rules (EMA crossover and Supertrend) and a template for your own
- A list of every trade and a report with charts, in three pages
- A window with buttons
- Two skills for Claude Code: one writes and tests a rule, one asks about the risk before you change a rule

## What you need

- A Windows PC or a Mac. We tested on Windows only.
- [Python 3.12](https://www.python.org/downloads/release/python-31210/) (free, we used 3.12.10). Newer or older versions may not work with this set.
- [Claude Code](https://code.claude.com/docs/en/quickstart) (needs a paid Claude plan or paid API use).
- The tool: [AI-Backtesting-Setup by Niket Ghurde](https://github.com/Nikghu/AI-Backtesting-Setup/tree/2f73d78133bbfaa5a5e596b641c221bc99f4c445) (free, MIT licence, exactly this version). We have no connection with its author.

## Set-up

**Step 1. Get the tool.** Open the link above, press **Code**, then **Download ZIP**. Unpack it. Go into the folder where you see its README.

**Step 2. Open a command window in that folder.** Windows: click the address bar of the folder, type `powershell`, press Enter. Mac: open Terminal, type `cd` and a space, drag the folder into the window, press Enter.

**Step 3. Install, one line after the other.** The tool's own README asks for an older pandas-ta that can no longer be downloaded. This set works. The README of the tool also asks for Python 3.9; we tested the commands on this page with Python 3.12. `points_list.py` is our own file and not part of the tool: it makes the trade list for the two checks.

PowerShell:

```powershell
py -3.12 --version
py -3.12 -m venv .venv
$p = ".\.venv\Scripts\python.exe"
& $p -m pip install numpy==2.2.6 pandas==2.3.3 pyarrow==25.0.1 requests==2.34.2 pandas-ta==0.4.71b0
& $p -m pip check
Invoke-WebRequest https://raw.githubusercontent.com/NiftyScanner/claude-trading-prompts/main/backtest-5-tests/points_list.py -OutFile points_list.py -UseBasicParsing
```

Mac Terminal (not tested by us):

```bash
python3.12 --version
python3.12 -m venv .venv
p=.venv/bin/python
$p -m pip install numpy==2.2.6 pandas==2.3.3 pyarrow==25.0.1 requests==2.34.2 pandas-ta==0.4.71b0
$p -m pip check
curl -fsSLO https://raw.githubusercontent.com/NiftyScanner/claude-trading-prompts/main/backtest-5-tests/points_list.py
```

`$p` is only a short name for the tool's own Python: `.\.venv\Scripts\python.exe` on Windows, `.venv/bin/python` on a Mac. If you open a new window later, go to the same folder and set `$p` (Mac: `p`) again first.

## 1. Look at the data

PowerShell:

```powershell
& $p -m ai_engine.run_backtest --probe --data data/sample_NIFTY.feather
```

Mac Terminal (not tested by us):

```bash
$p -m ai_engine.run_backtest --probe --data data/sample_NIFTY.feather
```

## 2. Run a ready rule and get the report

PowerShell:

```powershell
& $p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir base
```

Mac Terminal (not tested by us):

```bash
$p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir base
```

You should see 77 trades and a total of 51.60 points. Other numbers? Check that `--instrument Spot --lot-size 1` stands in your command. The report is an `.html` file in the folder `base`; open it in your browser. The `.csv` file beside it opens in Excel.

## 3. The window with buttons

Install two more packages once, then open the window:

PowerShell:

```powershell
& $p -m pip install PyQt5==5.15.13 plotly==7.3.0
& $p -m mt_quant_system.main
```

Mac Terminal (not tested by us):

```bash
$p -m pip install PyQt5==5.15.13 plotly==7.3.0
$p -m mt_quant_system.main
```

Choose the data file, the rule and the dates. Set **Lot Size 1 first, then Spot**. Press **Run Backtest**. The window closes after the run and nothing opens by itself: the report is in the folder `output`.

## 4. Your own rule

Copy the template:

PowerShell:

```powershell
Copy-Item mt_quant_system/strategies/template_strategy.py mt_quant_system/strategies/my_rule.py
```

Mac Terminal (not tested by us):

```bash
cp mt_quant_system/strategies/template_strategy.py mt_quant_system/strategies/my_rule.py
```

Open `my_rule.py`, change the class name to `MyRule`, and write your condition in Python. The example of the video, not a suggestion:

```python
df['rsi'] = ta.rsi(df['close'], length=14)
df.loc[df['rsi'] > 60, 'signal'] = 1
```

Open the window again. `MyRule` stands in the list by itself.

## 5. Your own data

The columns and the file format are written in the repo's own [data/README.md](https://github.com/Nikghu/AI-Backtesting-Setup/blob/2f73d78133bbfaa5a5e596b641c221bc99f4c445/data/README.md). Use only data you are allowed to use.

## 6. The AI skill writes a rule

Start Claude Code in the folder of the tool, the one with its README:

PowerShell:

```powershell
claude
```

Mac Terminal (not tested by us):

```bash
claude
```

Look at the files before you say that you trust the folder. Then send one message. On a Mac write `.venv/bin/python` in place of `.venv/Scripts/python.exe`.

**Hindi (Hinglish, Roman letters)**, the message of the video:

```text
/ai-backtest NIFTY ke liye ek intraday rule banao, RSI aur trend ke saath. win rate 50% se upar, kam se kam 20 trades. Spot, lot 1. sirf 3 koshish karna. python yahan hai: .venv/Scripts/python.exe. aakhir mein 5 line mein batao
```

**English**

```text
/ai-backtest make an intraday rule for NIFTY, with RSI and the trend. win rate above 50%, at least 20 trades. Spot, lot 1. only 3 tries. python is here: .venv/Scripts/python.exe. at the end tell me in 5 lines
```

Claude writes a rule, tests it, looks at the result and tries again, three times at most. Your answer will be different from ours.

**What we got in the run of the video:** no rule passed. We asked for more than 50% wins.

| Try | Trades | Wins | Points |
|---|---|---|---|
| 1 | 35 | 48.57% | -13.45 |
| 2 | 35 | 48.57% | -13.45 |
| 3 | 42 | 45.24% | -260.85 |

Claude said it straight: "Koi pass nahi hua" (none passed). It also said that one month of data is too little, and that a pass from tuning on this same month could not be trusted.

**The same request, other runs:** before the video we ran almost the same message three times on the same 20 days. Each time one rule passed (56.00%, 55.56% and 52.94% wins; 25, 45 and 34 trades). Same data, other result every time. So a pass proves nothing by itself.

**Permissions:** our window ran in Claude's auto mode. In normal mode Claude asks before it runs a command. Read the command before you say yes.

**Check:** Trying again and again on the same 20 days can find a rule that fits by luck. Test it on new data before you believe it. A win rate above 50% alone does not mean a gain.

## 7. Our two checks

First make the second report: same rule, same data, only the end of the day is 3:00 and not 3:15. Then make both lists.

PowerShell:

```powershell
& $p points_list.py base
& $p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir compare --stop-time 15:00
& $p points_list.py compare
```

Mac Terminal (not tested by us):

```bash
$p points_list.py base
$p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir compare --stop-time 15:00
$p points_list.py compare
```

Copy the lists out of the tool's folder, so Claude sees only the lists:

PowerShell:

```powershell
Copy-Item points ..\backtest-lists -Recurse
cd ..\backtest-lists
claude
```

Mac Terminal (not tested by us):

```bash
cp -R points ../backtest-lists
cd ../backtest-lists
claude
```

**Check 1: the biggest win**

```text
base.csv ek backtest ke trades ki list hai, har trade ke points ke saath. sabse badi jeet hata du to total kitna bachta hai? kaunsi trade hai wo? 2 line mein
```

In English:

```text
base.csv is the list of trades of one backtest, with the points of every trade. if I take out the biggest win, how much of the total is left? which trade is it? in 2 lines
```

You should find: 51.60 - 368.80 = -317.20 points. It is trade 12.

**Check 2: fifteen minutes earlier**

```text
compare.csv usi rule ki list hai, bas khuli trade 3:15 ki jagah 3:00 par band hui. dono ka total kya hai, aur kaunsi ek trade sabse zyada badli? 4 line mein
```

In English:

```text
compare.csv is the list of the same rule, only that a trade still open is closed at 3:00 and not at 3:15. what is the total of both, and which single trade changed the most? in 4 lines
```

You should find: +51.60 points with 77 trades, and -188.70 points with 69 trades. Trade 12 went from 368.80 to 122.70. Do not pick the time that looks best: that is the mistake this check shows.

More checks (costs, number of days): [backtest-5-tests](../backtest-5-tests/README.md).

## Credit and licence

- The tool: [AI-Backtesting-Setup by Niket Ghurde](https://github.com/Nikghu/AI-Backtesting-Setup/tree/2f73d78133bbfaa5a5e596b641c221bc99f4c445), MIT licence. We have no connection with its author, NSE or Anthropic.
- The old data comes with the tool, 25 May to 22 June 2026, 20 trading days. Its page says it is for demo and testing and does not say who owns it. No price is on this page. All results are before tax and charges. Old results do not tell you what comes next.
