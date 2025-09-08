@echo off
setlocal enabledelayedexpansion

title User Profile Deleter (Selection)
color 0B

echo.
echo =======================================================================
echo ==  CMD Script to Select and Delete a User Profile Folder            ==
echo                           By :Vict0r
echo =======================================================================
echo.

echo Phase 1: Searching for user profile folders...
echo.

set count=0
echo Number  Profile Folder Name
echo ------  -------------------

:: Loop through all directories in C:\Users
for /d %%d in (C:\Users\*) do (
    set "folderName=%%~nxd"

    :: Filter out common system profiles that should not be deleted
    if /i not "!folderName!"=="Public" (
        if /i not "!folderName!"=="Default" (
            if /i not "!folderName!"=="All Users" (
                set /a count+=1
                echo   !count!      !folderName!
                set "profile_!count!=!folderName!"
            )
        )
    )
)

echo.
echo =======================================================================
echo Phase 2: Select a profile to delete
echo.

if %count%==0 (
    echo No deletable user profiles were found.
    goto end
)

set /p choice="Enter the NUMBER of the profile to delete (or press Enter to cancel) Victor says hello :): "

if "%choice%"=="" (
    echo No selection made. Exiting.
    goto end
)

:: Validate that the choice is a valid number
if %choice% GTR %count% (
    echo Invalid number. Exiting.
    goto end
)
if %choice% LSS 1 (
    echo Invalid number. Exiting.
    goto end
)

:: Get the folder name that corresponds to the user's choice
set "FolderToDelete=!profile_%choice%!"
set "ProfilePath=C:\Users\!FolderToDelete!"

echo.
echo You have selected to delete: !FolderToDelete!
echo Full Path: %ProfilePath%
echo.
echo WARNING: This action is permanent and cannot be undone.
echo.
echo Press any key to confirm and delete, or close this window to cancel.
pause >nul

echo.
echo Phase 3: Attempting deletion...

rd /s /q "%ProfilePath%"

:: Check if the deletion was successful
if exist "%ProfilePath%" (
    echo.
    echo [FAILED] The folder "%ProfilePath%" could NOT be deleted.
    echo This confirms a security policy or file lock is preventing the action.
) else (
    echo.
    echo [SUCCESS] The folder "%ProfilePath%" has been deleted.
)

:end
echo.
echo Script finished. Press any key to close this window.
pause >nul