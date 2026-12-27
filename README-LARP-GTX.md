# LarpMoreBetter-GTX v1.0 (база: `larp-more-better v0.9.1 hotfix`, `8e9044a`)

```bat
cargo build --release -p larp
```

## Что исправлено и оптимизировано
1. **`crates/larp-gpu/src/draw.rs` — расширен `Memo` (64 → 256 слотов):**
   - `MEMO_SLOTS` увеличен с `64` до `256` (`occupied: [u64; 4]`, хэш-сдвиг `h >> 56`).
   - Обновлены хелперы `set_occupied` / `clear_occupied` / `clear()` и оба юнит-теста (`fed_memo_tests`).
   - В 4 раза меньше коллизий кэша теневых буферов внутри command list при активном `LARP_COPY_MEMO=1` (упор в ЦП на GTX 1660 SUPER).
2. **`lmb-gtx-maxfps.toml` и `run-larp-gtx-maxfps.bat` (CRLF):**
   - Снимают тяжёлые не-дефолтные оверрайды `LARP_RT_GI_ULTRA="0"` и `LARP_RT_ULTRA="off"` (при этом защитные NaN-фиксы `rtultra.rs` остаются включёнными).
   - Отключают `LARP_DOF`, `LARP_VIGNETTE`, `LARP_AIM_VIGNETTE`.
   - Зажимают RT-пул под 6 ГБ (`LARP_RT_POSITIONS_MB=256`, `LARP_RT_SPARE_SLABS=2`) без мёртвого ключа `LARP_COPY_SLABS_MB`.
   - Включают 12 встроенных в `v0.9.1` CPU/VRAM-оптимизаций (`LARP_COPY_MEMO`, `LARP_COPY_SLAB_BUDGET`, `LARP_REUSABLE_SLAB_BUDGET`, `LARP_SHADOW_FAST_LOOKUP`, `LARP_WHOLE_ATOMIC`, `LARP_HEAP_PASS_CLAIM`, `LARP_HOST_OFFLOCK_PREP`, `LARP_SMART_SPLIT`, `LARP_ECL_COALESCE`, `LARP_SENDPREP`, `LARP_SUBMIT_POST_OFFLOAD`, `LARP_RECORDER_LEASE_FAST`).
3. **`lmb-gtx-reflect-test.toml` и `run-larp-gtx-reflect-test.bat` (CRLF):**
   - A/B-профиль для диагностики артефактов отражений и пиксельных «столбов» в гараже на GTX 1660 SUPER (Turing): отключает `LARP_RT_NVAPI_NATIVE=0` и `LARP_RT_NVAPI_ELIDE_COPIES=0`, включает `LARP_GI_STABLE_PROBES=1`.

## Важно
- `settings.ini`, `launcher-config.json`, `optimize-gtx-settings.bat` и настройки апскейлера **не изменяются**.
- Запрещённые флаги (`LARP_F16_NATIVE`, `LARP_PIXEL_WAVE_SKIP`, `LARP_TEXTURE_ASYNC_UPLOAD`) **не включены**.
- `env.ini` игнорируется при наличии `lmb.toml`, а все значения в `[overrides]` обязаны быть строками в кавычках.
- В Linux-песочнице нет Windows-компилятора `rustc`/DXC и живого запуска `larp.exe`: сборку и визуальную проверку отражений необходимо выполнить на Windows.
