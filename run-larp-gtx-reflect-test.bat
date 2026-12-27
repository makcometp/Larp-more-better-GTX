@echo off
setlocal
cd /d "%~dp0"

rem LarpMoreBetter-GTX v1.1 - A/B reflect-test
rem Engine-only safe overrides: does NOT touch game, graphics, RT, or upscaler settings.
rem Also removes previously added aggressive/experimental overrides from [overrides].

echo Applying safe engine-only profile (A/B reflect-test) to lmb.toml [overrides]...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$q = [char]34; $p = Join-Path $PWD 'lmb.toml'; $bak = Join-Path $PWD 'lmb.toml.gtx.bak'; if ((Test-Path $p) -and -not (Test-Path $bak)) { Copy-Item $p $bak }; $kv = [ordered]@{'LARP_COPY_MEMO'='1'; 'LARP_COPY_SLAB_BUDGET'='1'; 'LARP_REUSABLE_SLAB_BUDGET'='1'; 'LARP_RT_NVAPI_NATIVE'='0'; 'LARP_RT_NVAPI_ELIDE_COPIES'='0'; 'LARP_GI_STABLE_PROBES'='1'}; $drop = @('LARP_COPY_SLABS_MB', 'LARP_DOF', 'LARP_VIGNETTE', 'LARP_AIM_VIGNETTE', 'LARP_RT_GI_ULTRA', 'LARP_RT_ULTRA', 'LARP_LOW_MEMORY', 'LARP_CARD_BUDGET_PERCENT', 'LARP_TEX_UPLOAD_BOUND_MB', 'LARP_WC_KEEP', 'LARP_INFLATE_CACHE_MB', 'LARP_SHED_DXIL', 'LARP_RT_POSITIONS_MB', 'LARP_RT_SPARE_SLABS', 'LARP_SHADOW_FAST_LOOKUP', 'LARP_WHOLE_ATOMIC', 'LARP_HEAP_PASS_CLAIM', 'LARP_HOST_OFFLOCK_PREP', 'LARP_SMART_SPLIT', 'LARP_ECL_COALESCE', 'LARP_SENDPREP', 'LARP_SUBMIT_POST_OFFLOAD', 'LARP_RECORDER_LEASE_FAST'); $enc = New-Object System.Text.UTF8Encoding($false); $lines = if (Test-Path $p) { [System.IO.File]::ReadAllLines($p, $enc) } else { @() }; $out = New-Object System.Collections.Generic.List[string]; $inOv = $false; $sawOv = $false; $inserted = $false; foreach ($l in $lines) { $t = $l.Trim(); if ($t -match '^\[.+\]$') { if ($inOv -and -not $inserted) { foreach ($k in $kv.Keys) { $out.Add($k + ' = ' + $q + $kv[$k] + $q) }; $inserted = $true }; if ($t -eq '[overrides]') { $inOv = $true; $sawOv = $true } else { $inOv = $false }; $out.Add($l); continue }; if ($inOv -and $t -match '^([A-Za-z0-9_]+)\s*=') { $k = $Matches[1]; if ($kv.Contains($k) -or ($drop -contains $k)) { continue } }; $out.Add($l) }; if ($inOv -and -not $inserted) { foreach ($k in $kv.Keys) { $out.Add($k + ' = ' + $q + $kv[$k] + $q) }; $inserted = $true }; if (-not $sawOv) { if ($out.Count -gt 0 -and $out[$out.Count - 1].Trim() -ne '') { $out.Add('') }; $out.Add('[overrides]'); foreach ($k in $kv.Keys) { $out.Add($k + ' = ' + $q + $kv[$k] + $q) } }; [System.IO.File]::WriteAllLines($p, $out, $enc)"
if errorlevel 1 (
    echo [ERROR] Failed to update lmb.toml.
    pause
    exit /b 1
)

if exist "%~dp0larp-launcher.exe" (
    start "" "%~dp0larp-launcher.exe"
) else if exist "%~dp0launcher.cmd" (
    call "%~dp0launcher.cmd"
) else (
    echo [ERROR] larp-launcher.exe not found in this folder.
    echo Copy this .bat file next to larp-launcher.exe and lmb.toml.
    pause
    exit /b 1
)
