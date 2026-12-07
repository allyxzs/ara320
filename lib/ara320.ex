defmodule ARA320 do
  @moduledoc "Linear regression and descriptive statistics for numeric series."
  def analyze(xs, ys) when length(xs) == length(ys) and length(xs) >= 2 do
    n=length(xs); mx=Enum.sum(xs)/n; my=Enum.sum(ys)/n
    sxx=Enum.reduce(xs,0.0,fn x,a->a+:math.pow(x-mx,2) end)
    syy=Enum.reduce(ys,0.0,fn y,a->a+:math.pow(y-my,2) end)
    sxy=Enum.zip(xs,ys)|>Enum.reduce(0.0,fn {x,y},a->a+(x-mx)*(y-my) end)
    if sxx==0.0, do: raise(ArgumentError,"os valores de x precisam variar")
    slope=sxy/sxx; intercept=my-slope*mx
    fitted=Enum.map(xs,fn x->slope*x+intercept end)
    residual=Enum.zip(ys,fitted)|>Enum.reduce(0.0,fn {y,p},a->a+:math.pow(y-p,2) end)
    %{count:n,mean_x:mx,mean_y:my,slope:slope,intercept:intercept,r_squared:if(syy==0.0,do: 1.0,else: 1-residual/syy),correlation:if(sxx*syy==0.0,do: 0.0,else: sxy/:math.sqrt(sxx*syy)),residual_sum_squares:residual,fitted:fitted}
  end
  def predict(model,x), do: model.slope*x+model.intercept
end
