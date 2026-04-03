-- ============================================================
-- lakefile.lean — Proyecto BM-SG Lean 4
-- ============================================================
-- INSTRUCCIONES DE SETUP COMPLETAS:
--
-- Paso 1: Instalar elan (gestor de versiones Lean)
--   curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
--   source ~/.profile  (o reiniciar terminal)
--
-- Paso 2: Crear proyecto
--   mkdir BmSg_Formal && cd BmSg_Formal
--   lake init BmSg_Formal math
--   (elegir "math" para incluir Mathlib4 automáticamente)
--
-- Paso 3: Copiar archivos
--   cp BmSg_L1_Rigidity.lean BmSg_Formal/BmSg/
--   cp BmSg_L2_P2C.lean      BmSg_Formal/BmSg/
--   cp BmSg_L3_P3C.lean      BmSg_Formal/BmSg/
--
-- Paso 4: Compilar (primera vez tarda ~15 min por Mathlib)
--   lake exe cache get   ← IMPORTANTE: descarga Mathlib compilado
--   lake build
--
-- Paso 5: Verificar resultados
--   Buscar en output:
--     ✅ "Build completed successfully" = todo bien
--     ⚠ "sorry" warnings = esperados en L2 y L3
--     ❌ "error" = hay que reportar cuál
-- ============================================================

import Lake
open Lake DSL

package «BmSg» where
  name := "BmSg"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git"

lean_lib «BmSg» where
  -- Archivos del proyecto
  globs := #[.path `BmSg_L1_Rigidity,
             .path `BmSg_L2_P2C,
             .path `BmSg_L3_P3C]
