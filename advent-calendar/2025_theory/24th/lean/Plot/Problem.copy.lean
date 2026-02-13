-- import LeanPlot.Algebra
-- open LeanPlot.Algebra

-- import LeanPlot.DSL
-- import LeanPlot.API
-- import LeanPlot.Debug
-- open LeanPlot.API
-- open LeanPlot.Debug

-- set_option diagnostics true

-- #plot (
--   line "y"  (fun x : Float => x) +
--   line "y²" (fun x => x*x)
-- )

-- There is "Number" type ?

-- #html plotMany #[("sin", fun x => Float.sin x), ("cos", fun x => Float.cos x)]
-- #html withSavePNG (plotMany #[("y", fun x => x), ("y²", fun x => x*x)]) "algebra-plot" "algebra_plot.png"
-- #html withSavePNG (plot fun x => x) "algebra-plot" "algebra_plot.png"

def «(1) |x| + |y| - 2» (x : Float) (y: Float) : Float :=
  Float.abs x + Float.abs y - 2.0

#check «(1) |x| + |y| - 2»


def «(2) x² + 2x - 2y - 1» (x : Float) (y: Float) : Float :=
  x*x + 2.0*x - 2.0*y - 1.0

#check «(2) x² + 2x - 2y - 1»
