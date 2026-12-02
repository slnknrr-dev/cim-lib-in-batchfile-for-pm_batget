@rem cim: library; public: .cim.get .cim.ps .cim.clean
@for %%L in (:.cim.get :.cim.ps :.cim.clean) do @if "%~1" == "%%L" (@shift /1&@goto %%L)
@goto cim

@rem cim(): N in env:ERRORLEVEL
@rem   wmiLibraryNotACommand()
:cim
@echo %~n0: WMI helpers for banix commands; a library, not a command>&2
@set "ERRORLEVEL=2"&@goto .std.err.out

@rem cim.get(class, props, where): N in env:.cim.n  S in env:.cim[k].<prop>
@rem   readWmiInstancesThroughWmicOrPowerShell(className, commaProps, wqlFilter)
:.cim
  :.cim.get
@for /f "delims==" %%V in ('@set .cim[ 2^>NUL') do @set "%%V="
@set ".cim.n=0"&@set ".cim.first="
@for /f "delims=," %%P in ("%~2") do @set ".cim.first=%%P"
@set ".cim.x=%WinDir%\System32\wbem\wmic.exe"
  @if NOT exist "%.cim.x%" (@goto .cim.get.ps)
  @if "%~3" == "" (@set .cim.q=path %~1 get %~2 /value) else (@set .cim.q=path %~1 where "%~3" get %~2 /value)
@for /f "tokens=1* delims==" %%A in ('@call "%.cim.x%" %.cim.q% 2^>NUL ^| "%WinDir%\System32\find.exe" "="') do @set ".cim.k=%%A"&@set ".cim.v=%%B"&@call :.cim.row
@goto .cim.get.end
  :.cim.get.ps
@set ".cim.x=%WinDir%\System32\WindowsPowerShell\v1.0\powershell.exe"
  @if NOT exist "%.cim.x%" (@goto .cim.get.end)
@set "BANIX_CIM_CLASS=%~1"&@set "BANIX_CIM_PROPS=%~2"&@set "BANIX_CIM_WHERE=%~3"
@for /f "tokens=1* delims==" %%A in ('""%.cim.x%" -NoProfile -NonInteractive -EncodedCommand JABQAHIAbwBnAHIAZQBzAHMAUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABjAD0AJABlAG4AdgA6AEIAQQBOAEkAWABfAEMASQBNAF8AQwBMAEEAUwBTADsAJAB3AD0AJABlAG4AdgA6AEIAQQBOAEkAWABfAEMASQBNAF8AVwBIAEUAUgBFADsAJABwAHMAPQAkAGUAbgB2ADoAQgBBAE4ASQBYAF8AQwBJAE0AXwBQAFIATwBQAFMAIAAtAHMAcABsAGkAdAAgACcALAAnAAoAdAByAHkAewBpAGYAKAAkAHcAKQB7ACQAcgA9AEcAZQB0AC0AVwBtAGkATwBiAGoAZQBjAHQAIAAtAEMAbABhAHMAcwAgACQAYwAgAC0ARgBpAGwAdABlAHIAIAAkAHcAIAAtAEUAcgByAG8AcgBBAGMAdABpAG8AbgAgAFMAdABvAHAAfQBlAGwAcwBlAHsAJAByAD0ARwBlAHQALQBXAG0AaQBPAGIAagBlAGMAdAAgAC0AQwBsAGEAcwBzACAAJABjACAALQBFAHIAcgBvAHIAQQBjAHQAaQBvAG4AIABTAHQAbwBwAH0AfQBjAGEAdABjAGgAewBlAHgAaQB0ACAAMQB9AAoAZgBvAHIAZQBhAGMAaAAoACQAbwAgAGkAbgAgAEAAKAAkAHIAKQApAHsAaQBmACgAJABvACAALQBlAHEAIAAkAG4AdQBsAGwAKQB7AGMAbwBuAHQAaQBuAHUAZQB9ADsAZgBvAHIAZQBhAGMAaAAoACQAcAAgAGkAbgAgACQAcABzACkAewAkAHYAPQAkAG8ALgAkAHAAOwBpAGYAKAAkAHYAIAAtAGkAcwAgAFsAYQByAHIAYQB5AF0AKQB7ACQAdgA9ACQAdgAgAC0AagBvAGkAbgAgACcAOwAnAH0AOwAkAHAAKwAnAD0AJwArACQAdgB9AH0ACgA=" 2^>NUL') do @set ".cim.k=%%A"&@set ".cim.v=%%B"&@call :.cim.row
@set "BANIX_CIM_CLASS="&@set "BANIX_CIM_PROPS="&@set "BANIX_CIM_WHERE="
  :.cim.get.end
@for %%V in (.cim.x .cim.q .cim.k .cim.v .cim.first) do @set "%%V="
@goto :eof
  :.cim.row
  @if /i "%.cim.k%" == "%.cim.first%" (@set /a ".cim.n+=1")
  @if "%.cim.n%" == "0" (@set ".cim.n=1")
  @if NOT defined .cim.v (@goto :eof)
@for /f "delims=" %%T in ("%.cim.v%") do @set ".cim[%.cim.n%].%.cim.k%=%%T"
@goto :eof

@rem cim.ps(): S in env:.cim.ps
@rem   powerShellPathIfPresent()
:.cim.ps
@set ".cim.ps=%WinDir%\System32\WindowsPowerShell\v1.0\powershell.exe"
  @if NOT exist "%.cim.ps%" (@set ".cim.ps=")
@goto :eof

@rem cim.clean(): void
@rem   removeLibraryVariables()
:.cim.clean
@for /f "delims==" %%V in ('@set .cim 2^>NUL') do @set "%%V="
@goto :eof

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
