@echo off

set "source=%~dp0admx"
set "dest=C:\Windows\PolicyDefinitions"

xcopy "%source%" "%dest%\" /s /y /i

echo Copy completed.
pause