**Video: [Kite MCP Setup: how to lock orders in Claude](https://youtu.be/lyBk4S1s83I)** (in Hinglish, public from 31 December 2026)

# Copy the prompts: Kite MCP with Claude

- [Set-up](#set-up)
- [1. Top 5 holdings](#1-top-5-holdings)
- [2. What if the biggest one falls 10%](#2-what-if-the-biggest-one-falls-10)
- [3. Sector chart](#3-sector-chart)
- [4. Profit and loss](#4-profit-and-loss)
- [5. NIFTY chart](#5-nifty-chart)
- [6. Sample portfolio](#6-sample-portfolio)
- [7. Log out](#7-log-out)

**Block the order tools first.** Kite MCP connects Claude to your real Zerodha account, and it can send orders. For learning only, not advice.

## Set-up

There is no command to type. You do this in Claude, so it is the same on Windows and on a Mac.

1. In Claude, open the connector settings and add a custom connector.
2. Paste this address. Check it against [Zerodha's guide](https://mcp.kite.trade/clients/claude-web/) first.

```text
https://mcp.kite.trade/mcp
```

3. Sign in on Zerodha's own page. Never type your password or code into the chat.
4. **Before your first question,** open the tool permissions of this connector. Set **orders**, **gtt** and **alerts** to **Blocked**.
5. Open a new chat.

Why Blocked, and not only "Needs approval"? A normal order asks for your yes. But [Zerodha's guide](https://mcp.kite.trade/reference/order-approvals/) says GTT and alert orders are outside that approval step, and one tick on the approval page can allow later orders without asking. GTT is an order that waits for a price. Writing "no orders" in a prompt is not a lock either.

## 1. Top 5 holdings

How much of your money sits in your 5 biggest shares?

**Hindi (Hinglish, Roman letters)**

```text
Kite MCP se my holdings check karo:
1. Pehle saari holdings check karo, sirf first page nahi. Phir only top 5 stocks, name aur portfolio weight %
2. Simple bar chart banao
3. Last line: total stocks aur top 5 ka total %
4. No rupee amount, no profit or loss, no orders
```

**English**

```text
Use Kite MCP to check my holdings. Check all pages of my holdings first. Show only my top 5 stocks with name and portfolio weight %, make a simple bar chart, and end with the number of stocks and the top 5 total %. No rupee amounts, no profit or loss, no orders.
```

**Check:**

- Compare the number of shares with your Kite app. A long list has more than one page.
- The 5 weights should add up to the last line.

## 2. What if the biggest one falls 10%

Only one share falls. What happens to the whole?

**Hindi (Hinglish, Roman letters)**

```text
What-if: only my biggest holding 10% down, baaki stocks same. Portfolio aur total profit kitne % change hoga? Only % show karo.
```

**English**

```text
What if only my biggest holding falls 10% and the rest stay the same? By how many % do my portfolio and my total profit change? Show only %.
```

**Check:**

- If a share is 30% of your portfolio and it falls 10%, the portfolio falls 3%. Do the same sum with your own weight.

## 3. Sector chart

Are many of your shares in the same kind of business?

**Hindi (Hinglish, Roman letters)**

```text
My holdings ka sector wise pie chart banao. Jis stock ka sector sure nahi, use Not sure likho. No buy or sell advice.
```

**English**

```text
Make a sector-wise pie chart of my holdings. If you are not sure of a sector, write Not sure. No buy or sell advice.
```

**Check:**

- "Not sure" is a good answer. A guessed sector is not.

## 4. Profit and loss

Which holdings are up and which are down?

**Hindi (Hinglish, Roman letters)**

```text
Top 3 profit aur top 3 loss holdings show karo, only %.
```

**English**

```text
Show my top 3 holdings in profit and top 3 in loss, only %.
```

**Check:**

- Compare the percent numbers with your Kite app.

## 5. NIFTY chart

One month of the index in one line. These are old closing prices.

**Hindi (Hinglish, Roman letters)**

```text
Kite MCP se NIFTY 50 ka October 2026 chart banao. Daily closing price ka line chart, highest aur lowest day mark karo. Only market data, no orders.
```

**English**

```text
Use Kite MCP to chart NIFTY 50 for October 2026. Line chart of daily closing prices, mark the highest and lowest day. Only market data, no orders.
```

**Check:**

- The chart starts and ends in October 2026.
- The highest and the lowest day are both marked.

## 6. Sample portfolio

No Zerodha account needed. We made these amounts up.

**Hindi (Hinglish, Roman letters)**

```text
Ye sample portfolio hai, Kite MCP use mat karo: Reliance 1,20,000, HDFC Bank 85,000, Infosys 65,000, ITC 30,000. Har stock ka weight % bar chart mein dikhao.
```

**English**

```text
This is a sample portfolio, do not use Kite MCP: Reliance 1,20,000, HDFC Bank 85,000, Infosys 65,000, ITC 30,000. Show each stock's weight % in a bar chart.
```

**Check:**

- The total is Rs 3,00,000. Reliance is 40%, HDFC Bank 28.3%, Infosys 21.7%, ITC 10%.

## 7. Log out

Send this when you are done.

**Hindi (Hinglish, Roman letters)**

```text
Kite MCP se logout karo, phir session status check karo.
```

**English**

```text
Log out of Kite MCP, then check the session status.
```

**Check:**

- The status should say you are not logged in.

## When you want to stop

Send prompt 7, remove the connector in Claude, and also revoke its access on the Zerodha side. The video shows both.

## Good to know

- Buttons can move. The video's screens are from 28 December 2026.
- Your holdings are private. Think before you share a screenshot of an answer.
- More help: [custom connectors in Claude](https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp).
- We are not connected with Zerodha or Anthropic.

[Back to the main page: prompts of all our Claude videos](../README.md)
