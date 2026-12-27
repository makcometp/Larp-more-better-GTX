# LarpMoreBetter-GTX — оптимизация нативного FPS и выгрузка VRAM/RAM (база: `v0.9.1`, `8e9044a`)

```bat
cargo build --release -p larp
```

## Как запускать (только 1 .bat файл)

1. Скопируйте `target\release\larp_runtime.dll` в `F:\LarpMoreBetter-0.9.1\` (корневой сконвертированный `larp.exe` не перезаписывайте!).
2. Положите **единственный** скрипт **`START-GTX.bat`** рядом с `larp-launcher.exe` и запустите его.

## Что ускоряет нативный FPS и убирает лаги через 30 минут

- **Выгрузка старых локаций (Rust-патч):** в `cardmem/trim/rules.rs`, `resource.rs` и `ownedslab.rs` убрана привязка `idle_frames` к 30 FPS — при 9–16 FPS текстуры, тени и копии пройдённых районов выгружаются за 4–30 секунд вместо 3–12 минут, а очистка VRAM стартует с 60% бюджета (до свопинга WDDM).
- **Чистка кэша RAM/VRAM:** `LARP_RAM_TRIM=1`, `LARP_LOW_MEMORY=1`, `LARP_CARD_BUDGET_PERCENT=85`, `LARP_KEPT_MIP_TTL_S=15`, `LARP_CARD_HEAP_HOLD_S=1`, `LARP_HEAP_HOLD_S=15`.
- **Нативный FPS без FG:** включены `LARP_SHADOW_FAST_LOOKUP`, `LARP_WHOLE_ATOMIC`, `LARP_HEAP_PASS_CLAIM`, `LARP_HOST_OFFLOCK_PREP`, `LARP_ECL_COALESCE`, `LARP_SENDPREP`, `LARP_SUBMIT_POST_OFFLOAD`, `LARP_RECORDER_LEASE_FAST`, `LARP_DEEP_BARRIERS`, `LARP_COPY_BATCH_BARRIERS`, `LARP_ASYNC_RESIDENT`, `LARP_ASYNC_METER`, `LARP_TEXTURE_DETAIL="1 level down"`, `LARP_LOD_SCALE_DEFAULT="0.75"`, `LARP_DOF="0"`, `LARP_VIGNETTE="0"`, `LARP_HAIR_TILE_SHADOWS="0"`, `LARP_ANISO_16="0"`.
- **Облегчение `settings.xml`:** отключены `waterReflectionSSR`, `motionBlur`, `shadowParticleShadows`, `rtDynamicShadows`, `asyncComputeEnabled`, `transferQueuesEnabled`, снижены `ssroSampleCount=1`, `grassLod=0.25`, `lodScale=0.75`, `smallCullThreshold=4.0`, `waterReflectionRes=256x128`, `maxTexUpgradesPerFrame=2`, `decorationResolutionShift=2`, `uiResolution=1920x1080`.
