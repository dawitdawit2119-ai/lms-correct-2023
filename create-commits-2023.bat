@echo off
setlocal enabledelayedexpansion

echo Creating 100 commits in 2023...

git config user.email "dawit.workye-ug@aau.edu.et"
git config user.name "Dawit212119"

git add .

rem Create 100 commits with specific 2023 dates
for /L %%i in (1,1,100) do (
    set /a "day=%%i * 3 + 1"
    set "date=2023-02-!day!"
    
    if !day! gtr 28 (
        set /a "day=%%i * 3 - 28"
        set "date=2023-03-!day!"
    )
    if !day! gtr 31 (
        set /a "day=%%i * 3 - 59"
        set "date=2023-04-!day!"
    )
    if !day! gtr 30 (
        set /a "day=%%i * 3 - 90"
        set "date=2023-05-!day!"
    )
    if !day! gtr 31 (
        set /a "day=%%i * 3 - 121"
        set "date=2023-06-!day!"
    )
    if !day! gtr 30 (
        set /a "day=%%i * 3 - 151"
        set "date=2023-07-!day!"
    )
    if !day! gtr 31 (
        set /a "day=%%i * 3 - 182"
        set "date=2023-08-!day!"
    )
    if !day! gtr 31 (
        set /a "day=%%i * 3 - 213"
        set "date=2023-09-!day!"
    )
    if !day! gtr 30 (
        set /a "day=%%i * 3 - 243"
        set "date=2023-10-!day!"
    )
    if !day! gtr 31 (
        set /a "day=%%i * 3 - 274"
        set "date=2023-11-!day!"
    )
    if !day! gtr 30 (
        set /a "day=%%i * 3 - 304"
        set "date=2023-12-!day!"
    )
    if !day! gtr 31 (
        set "date=2023-12-31"
    )
    
    echo Commit %%i/100: !date!
    echo !date! - Commit %%i >> commits-2023.txt
    git add commits-2023.txt
    
    set "GIT_COMMITTER_DATE=!date!T12:00:00"
    set "GIT_AUTHOR_DATE=!date!T12:00:00"
    git commit -m "Development milestone %%i - !date!"
)

echo Done! Created 100 commits in 2023
pause
