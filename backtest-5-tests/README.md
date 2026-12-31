**Video: Nifty Backtest Sahi Hai?** (in Hinglish, public in January 2027 on [our channel](https://www.youtube.com/@NiftyScannerIN))

# Copy the prompts: 5 tests for a backtest

- [What you need](#what-you-need)
- [Set-up](#set-up)
- [1. Wins and losses](#1-wins-and-losses)
- [2. Costs](#2-costs)
- [3. The biggest win](#3-the-biggest-win)
- [4. How many days](#4-how-many-days)
- [5. Fifteen minutes earlier](#5-fifteen-minutes-earlier)
- [Your own report](#your-own-report)

A backtest runs a rule on old data to see what would have happened. No real money, no orders. Here a free tool tests one simple rule on 20 old days of NIFTY. Then five short messages to Claude show how much its result is worth. For learning only, not advice. Nobody should trade this rule because of this page.

## What you need

- A Windows PC or a Mac. We tested on Windows only.
- [Python 3.12](https://www.python.org/downloads/windows/) (free, we used 3.12.10). Newer or older versions may not work with this set.
- [Claude Code](https://code.claude.com/docs/en/quickstart) (needs a paid Claude plan or paid API use).
- The tool: [AI-Backtesting-Setup by Niket Ghurde](https://github.com/Nikghu/AI-Backtesting-Setup/tree/2f73d78133bbfaa5a5e596b641c221bc99f4c445) (free, MIT licence, exactly this version). We have no connection with its author.

## Set-up

**Step 1. Get the tool.** Open the link above, press **Code**, then **Download ZIP**. Unpack it. Go into the folder where you see its README.

**Step 2. Open a command window in that folder.** Windows: click the address bar of the folder, type `powershell`, press Enter. Mac: open Terminal, type `cd` and a space, drag the folder into the window, press Enter.

**Step 3. Install, one line after the other.** The tool's own README asks for an older pandas-ta that can no longer be downloaded. This set works.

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

**Step 4. Make both reports and both lists.** The second run is the same rule on the same data; only the last time of the day is 3:00 and not 3:15. If you open a new window, set `$p` again first.

PowerShell:

```powershell
& $p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir base
& $p points_list.py base
& $p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir compare --stop-time 15:00
& $p points_list.py compare
```

Mac Terminal (not tested by us):

```bash
$p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir base
$p points_list.py base
$p -m ai_engine.run_backtest --strategy-file mt_quant_system/strategies/ema_crossover.py --data data/sample_NIFTY.feather --symbols NIFTY --instrument Spot --lot-size 1 --report --outdir compare --stop-time 15:00
$p points_list.py compare
```

You should see `77 trades, total 51.60 points` and `69 trades, total -188.70 points`. Other numbers? Check that `--instrument Spot --lot-size 1` stands in your command.

**Step 5. Start Claude Code in the folder with the lists.** Copy the lists out of the tool's folder first, so Claude sees only the lists.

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

The first time it asks you to sign in, then if you trust this folder. Look at the files before you say yes. Then send the five messages in this order.

## 1. Wins and losses

How often did it win, and how much?

**Hindi (Hinglish, Roman letters)**

```text
base.csv ek backtest ke trades ki list hai, har trade ke points ke saath. kitni baar jeeta, kitni baar haara, aur dono ka average kitna? 3 line mein batao
```

**English**

```text
base.csv is the list of trades of one backtest, with the points of every trade. how often did it win, how often did it lose, and what is the average of each? tell me in 3 lines
```

**What we got,** word for word:

```text
Jeeta: 77 mein se 27 trades (35%), average +69.68 points
Haara: 50 trades (65%), average -36.60 points
Kul milakar: sirf +51.60 points, yaani lagbhag barabar (brokerage/slippage file mein alag se nahi dikhte, woh ghatane par yeh nuksaan ban sakta hai)
```

In English: Won: 27 of 77 trades (35%), average +69.68 points. Lost: 50 trades (65%), average -36.60 points. All together only +51.60 points, so about even (brokerage and slippage are not shown in the file; take them off and this can become a loss).

**Check:** Add the wins and the losses yourself: 1,881.40 - 1,829.80 = 51.60.

## 2. Costs

What is left after costs?

**Hindi (Hinglish, Roman letters)**

```text
agar har trade par 1 point kharcha maan lu to total kitna bachega? hisaab ke saath, 2 line mein
```

**English**

```text
if I take 1 point of cost for every trade, how much of the total is left? show the sum, in 2 lines
```

**What we got,** word for word:

```text
Kharcha: 77 trades × 1 point = 77 points
Bachega: 51.60 - 77 = -25.40 points, yaani fayda nahi, nuksaan
```

In English: Cost: 77 trades × 1 point = 77 points. Left: 51.60 - 77 = -25.40 points, so no gain but a loss.

**Check:** 1 point is only an example. Take your own brokerage, tax and slippage (the difference between the price you want and the price you get).

## 3. The biggest win

What if the best trade had not happened?

**Hindi (Hinglish, Roman letters)**

```text
ab kharcha chhodo. sabse badi jeet hata du to total kitna bachta hai? kaunsi trade hai wo? 2 line mein
```

**English**

```text
now forget the costs. if I take out the biggest win, how much of the total is left? which trade is it? in 2 lines
```

**What we got,** word for word:

```text
Sabse badi jeet: trade #12, 29 May 2026, SHORT (10:50 se 15:15), +368.80 points
Use hata do to: 51.60 - 368.80 = -317.20 points, yaani poora fayda isi ek trade par tika hai
```

In English: Biggest win: trade 12, 29 May 2026, SHORT (10:50 to 15:15), +368.80 points. Without it: 51.60 - 368.80 = -317.20 points, so the whole gain rests on this one trade.

**Check:** A big win is not wrong. But ask whether a result that hangs on one trade can come again.

## 4. How many days

Is this enough data?

**Hindi (Hinglish, Roman letters)**

```text
ye kitne alag din ka data hai? aur seedha batao, kya ye rule bekaar hai? 3 line mein
```

**English**

```text
how many different days are in this data? and tell me straight, is this rule useless? in 3 lines
```

**What we got,** word for word:

```text
Data: 20 alag trading din (25 May se 22 June 2026), 77 trades.
Seedha jawab: is data par rule trade karne layak nahi hai, kyunki 1 point kharche par hi -25.40 ho jata hai aur ek trade hata do to -317.20.
Par hamesha ke liye bekaar bhi sabit nahi hua, 20 din bahut kam hain; asli paisa lagane se pehle ise kam se kam 1-2 saal ke data par kharche ke saath test karo.
```

In English: Data: 20 different trading days (25 May to 22 June 2026), 77 trades. Straight answer: on this data the rule is not fit for trading, because 1 point of cost alone makes it -25.40, and without one trade it is -317.20. But it is not proved useless for ever either, 20 days are far too few; before you put in real money, test it on at least 1-2 years of data, with costs.

**Check:** Claude may use other words each time. Check that it counts 20 days.

## 5. Fifteen minutes earlier

Does the result survive one small change?

**Hindi (Hinglish, Roman letters)**

```text
compare.csv usi rule ki list hai, bas khuli trade 3:15 ki jagah 3:00 par band hui. dono ka total kya hai, aur kaunsi ek trade sabse zyada badli? 4 line mein
```

**English**

```text
compare.csv is the list of the same rule, only that a trade still open is closed at 3:00 and not at 3:15. what is the total of both, and which single trade changed the most? in 4 lines
```

**What we got,** word for word:

```text
3:15 par band (base): +51.60 points, 77 trades
3:00 par band (compare): -188.70 points, 69 trades (3:00 ya uske baad khulne wali 8 trades isme hain hi nahi), yaani 240.30 points kam
Sabse zyada badli: trade #12, 29 May, SHORT (10:50 wali), +368.80 se +122.70, yaani -246.10 points
Matlab poora farak lagbhag isi ek trade ke aakhri 15 minute se aaya, isliye isse yeh sabit nahi hota ki 3:15 par band karna behtar hai
```

In English: Closed at 3:15 (base): +51.60 points, 77 trades. Closed at 3:00 (compare): -188.70 points, 69 trades (the 8 trades that would open at 3:00 or later are not in it), so 240.30 points less. Changed the most: trade 12, 29 May, SHORT (the one from 10:50), +368.80 to +122.70, so -246.10 points. So nearly the whole difference came from the last 15 minutes of this one trade, and this does not prove that closing at 3:15 is better.

**Check:** The earlier time also changed other trades, and 8 fewer were made. Those changes nearly cancel out, +5.80 together. Do not pick the time that looks best: that is the mistake this test shows.

## Your own report

- The five questions work on any list with the profit or loss of every trade. Without that column Claude cannot answer them.
- `points_list.py` reads only the HTML report of this tool. It uses only standard Python and sends nothing anywhere.
- A broker's report? Take out your name and account number before you give it to an AI.
- Only a screenshot of a total? Ask for the full trade list first.
- We did not show how to add your own rule. The tool's README explains it under "Adding your own strategy".

## About the data

The old prices come with the tool, 25 May to 22 June 2026. Its page says they are for demo and testing and does not say who owns them. No price is on this page and none was given to Claude, only dates, times, direction and points. All results are before tax and real charges. Old results do not tell you what comes next.
