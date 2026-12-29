$s = ".\.claude\skills"; $o = ".\old-day"; $f = ".\tests\fixtures"
New-Item -ItemType Directory $s, $o, "$o\results" -Force | Out-Null
"scanner","entry","exit","budget","risk","analyst","timemachine" | ForEach-Object { Copy-Item ".\bharat-$_" $s -Recurse -Force }
Copy-Item "$f\bharat-scanner\wall5m-2026-10-19.json.gz" "$o\wall.json.gz"
Copy-Item "$f\bharat-entry\RELIANCE-2026-10-19-5m.json" "$o\chart.json"
Copy-Item "$f\bharat-timemachine\RELIANCE-60d5m.json.gz" "$o\history.json.gz"
Copy-Item "$f\bharat-analyst\RELIANCE" "$o\results" -Recurse -Force
