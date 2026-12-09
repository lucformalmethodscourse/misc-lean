import Lake
open Lake DSL

package «misc-lean» where
  srcDir := "src"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.19.0"

@[default_target]
lean_lib AdditiveEvenMul where
  roots := #[`additive_even_mul]
