def «(1) |x| + |y| - 2» (x : Float) (y: Float) : Float :=
  Float.abs x + Float.abs y - 2.0

#check «(1) |x| + |y| - 2»

def «(1a) -|x| + 2» (x : Float) := -Float.abs x + 2.0
def «(1b) |x| - 2» (x : Float) := Float.abs x - 2.0

def «(1.1) -x + 2» (x : Float) : Float := -x + 2.0
def «(1.2) x + 2» (x : Float) : Float := x + 2.0
def «(1.3) x - 2» (x : Float) : Float := x - 2.0
def «(1.4) -x - 2» (x : Float) : Float := -x - 2.0


def «(2) x² + 2x - 2y - 1» (x : Float) (y: Float) : Float :=
  x*x + 2.0*x - 2.0*y - 1.0

#check «(2) x² + 2x - 2y - 1»

-- OK?
def «(2.1)  ½x² + x - ½» (x : Float) : Float := 0.5*x*x + x - 0.5
