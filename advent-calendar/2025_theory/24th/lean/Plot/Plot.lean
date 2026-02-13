import Plot.Problem
import ProofWidgets

open Lean ProofWidgets Recharts

open scoped Jsx


/-- 与えられた関数 `fn` の `[-3, 3)` 区間上での値のグラフ -/
def Plot (fn : Float → Float) (steps := 100) : Html :=
  -- `[-3, 3)` 区間を `steps` 個に分割する
  let grids := Array.range steps
    |>.map (fun x => x.toFloat / steps.toFloat)
    |>.map (fun x => x * 6.0 - 3.0)

  -- データを JSON に変換
  let y := grids.map fn
  let jsonData : Array Json := grids.zip y
    |>.map (fun (x,y) => json% {x: $(toJson x), y: $(toJson y)});

  -- let domain := some (toJson [-3, 3]);
  let domain := some #[toJson (-3), toJson 3];

  <LineChart width={400} height={400} data={jsonData}>
    <XAxis dataKey?="x" domain?={domain} />
    <YAxis dataKey?="y" domain?={domain} />
    <Line type={.monotone} dataKey="y" stroke="#8884d8" dot?={Bool.false} />
  </LineChart>

#html Plot (fun x => (x - 0.3) ^ 2 + 0.1)
#html Plot (fun x => 0.2 + 0.5 * Float.sin (7 * x))

#check «(2) x² + 2x - 2y - 1»
#html Plot «(1.4) -x - 2»

#check «(2.1)  ½x² + x - ½»
#html Plot «(2.1)  ½x² + x - ½»
