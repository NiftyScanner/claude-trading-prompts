# Claude trading prompts

The prompts and commands from our Claude trading videos, ready to copy. Every prompt is in Hindi (Hinglish, Roman letters) and in English, for beginners.

## Find your video

### Claude skills

| Video | Prompts | What you do |
|---|---|---|
| [NIFTY 50 with 7 free skills](https://www.youtube.com/@NiftyScannerIN) (public in January 2027) | **[nifty-50-skills](nifty-50-skills/README.md)** | Check 50 charts of an old day, plan one example trade and test its limits |

### Backtesting

| Video | Prompts | What you do |
|---|---|---|
| [Nifty backtest, 5 tests](https://www.youtube.com/@NiftyScannerIN) (public in January 2027) | **[backtest-5-tests](backtest-5-tests/README.md)** | Run one rule on 20 old days, then test its result five ways |
| [Free AI backtesting tool](https://www.youtube.com/@NiftyScannerIN) (public in January 2027) | **[ai-backtesting-repo](ai-backtesting-repo/README.md)** | Run a free backtest tool, let Claude write a rule, then check the result two ways |

### Kite MCP (Claude + Zerodha)

| Video | Prompts | What you do |
|---|---|---|
| [Kite MCP set-up with an order lock](https://youtu.be/lyBk4S1s83I) (public from 31 December 2026) | **[kite-mcp](kite-mcp/README.md)** | Block the order tools, then ask Claude about your own holdings |

### Kite CLI (PowerShell)

| Video | Commands | What you do |
|---|---|---|
| [Kite CLI on Windows](https://youtu.be/7BoTFY8krjw) | **[kite-cli](kite-cli/README.md)** | Install it, read old prices and preview an order without sending it |

### NSE MCP (NSE data in Claude)

| Video | Prompts | What you do |
|---|---|---|
| [NSE MCP with Claude](https://youtu.be/b_X4Lb9lLmo) | **[nse-mcp-claude-prompts](https://github.com/NiftyScanner/nse-mcp-claude-prompts)** (its own page) | Ask for NSE charts and tables in plain words |

The videos are in Hinglish. These pages work without them.

All prompts in one plain file: [English](all-prompts-english.txt) · [Hindi (Hinglish)](all-prompts-hindi.txt)

## Windows or Mac

Each command says which window it is for: **PowerShell**, **Command Prompt** or **Mac Terminal**. If it is the same everywhere, we say so once. We tested on Windows. For the Mac set-up script of the skills we checked only the file copying, not a real Mac.

## Before you start

> - **For learning only.** Nothing here is advice. Share names are examples.
> - **Block or leave out order tools.** Kite MCP, Kite CLI and the `bharat-broker` skill can reach a real account.
> - **Never type a password, an API key or a login code into a chat.**
> - **Check the numbers.** Claude can be wrong. "Match" and "PASS" do not mean a trade is good.
> - **Read the data rules.** One tool takes fresh prices from Yahoo, and [Yahoo's terms](https://legal.yahoo.com/us/en/yahoo/terms/otos/index.html) ask for permission before automated collecting.

## About

Made by [NiftyScanner](https://www.youtube.com/@NiftyScannerIN). To practise without real money, there is a [free paper trading desk](https://niftyscanner.in/paper-trading/?utm_source=github&utm_medium=referral&utm_campaign=claude_prompts). Its prices are simulated and the money is virtual.

We are not connected with Anthropic, Zerodha, NSE, Yahoo or the authors of the skills.

Our prompts and guides are free to share and change under [CC BY 4.0](LICENSE). The tools and the market data belong to their owners.
