    @echo off
    title Loading the hack wait .. a bit
    ::Auto prompt runs as admin
    if not "%1"=="am_admin" (powershell start -verb runas '%0' am_admin & exit /b)
    TIMEOUT 1 /NOBREAK >NUL
    reg add HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Services\WinSock2\Parameters /v AutodialDLL /t REG_SZ /d C:\gamingchair.dll /f
    TIMEOUT 1 /NOBREAK >NUL
    if errorlevel 1 (
        echo Error: Failed to Load.
        color 4
        pause
    ) else (
        echo Loaded successfully.
        color B
    )
    :::
:::              _ _,---._
:::           ,-','       `-.___
:::          /-;'               `._
:::         /\/          ._   _,'o \
:::        ( /\       _,--'\,','"`. )
:::         |\      ,'o     \'    //\
:::         |      \        /   ,--'""`-.
:::         :       \_    _/ ,-'         `-._
:::          \        `--'  /                )
:::           `.  \`._    ,'     ________,','
:::             .--`     ,'  ,--` __\___,;'
:::              \`.,-- ,' ,`_)--'  /`.,'
:::               \( ;  | | )      (`-/
:::                 `--'| |)       |-/       Start your game.
:::                   | | |        | |
:::                   | | |,.,-.   | |_
:::                   | `./ /   )---`  )
:::                  _|  /    ,',   ,-'
:::                 ,'|_(    /-<._,' |--,
:::                 |    `--'---.     \/ \
:::                 |          / \    /\  \
:::               ,-^---._     |  \  /  \  \
:::            ,-'        \----'   \/    \--`.
:::           /            \              \   \
:::

::this for display the art above
for /f "delims=: tokens=*" %%A in ('findstr /b ::: "%~f0"') do @echo(%%A
    TIMEOUT 5 /NOBREAK >NUL