@echo off
rem Run this inside the tool's folder, the one with its README and the bharat- folders.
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
