-- import LeanPlot.Algebra
-- open LeanPlot.Algebra

import LeanPlot.DSL
import LeanPlot.API
import LeanPlot.Debug
open LeanPlot.API
open LeanPlot.Debug

-- set_option diagnostics true

-- #plot (
--   line "y"  (fun x : Float => x) +
--   line "y²" (fun x => x*x)
-- )

-- #html plotMany #[("sin", fun x => Float.sin x), ("cos", fun x => Float.cos x)]
-- #html withSavePNG (plotMany #[("y", fun x => x), ("y²", fun x => x*x)]) "algebra-plot" "algebra_plot.png"
#html withSavePNG (plot fun x => x) "algebra-plot" "algebra_plot.png"
#check plot (fun x => x)
#check withSavePNG
