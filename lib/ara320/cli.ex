defmodule ARA320.CLI do
  def main(args) do
    {opts,rest,invalid}=OptionParser.parse(args, strict: [x: :string,y: :string,predict: :float,json: :boolean])
    with true <- rest==[] || {:error,"argumento inesperado"}, true <- invalid==[] || {:error,"opção inválida"},
         {:ok,xs} <- numbers(opts[:x],"--x"), {:ok,ys} <- numbers(opts[:y],"--y"),
         true <- length(xs)==length(ys) || {:error,"--x e --y precisam ter o mesmo tamanho"},
         model <- ARA320.analyze(xs,ys) do
      result=if opts[:predict],do: Map.put(model,:prediction,ARA320.predict(model,opts[:predict])),else: model
      if opts[:json],do: IO.puts(json(result)),else: print(result)
    else
      {:error,msg}->IO.puts(:stderr,"Erro: #{msg}"); usage()
      false->usage()
    end
  rescue
    e in ArgumentError -> IO.puts(:stderr,"Erro: #{Exception.message(e)}")
  end
  defp numbers(nil,key),do: {:error,"informe #{key} como lista separada por vírgulas"}
  defp numbers(text,key) do
    try do {:ok,String.split(text,",")|>Enum.map(&String.to_float/1)} rescue _ -> {:error,"valores inválidos em #{key}"} end
  end
  defp print(m) do
    IO.puts("╭──────────────────────────────────────────────╮\n│ ARA 320 · SERIESCOPE · REGRESSÃO LINEAR      │\n╰──────────────────────────────────────────────╯")
    IO.puts("Pontos: #{m.count} | y = #{fmt(m.slope)}x + #{fmt(m.intercept)}")
    IO.puts("Correlação r: #{fmt(m.correlation)} | R²: #{fmt(m.r_squared)} | SSE: #{fmt(m.residual_sum_squares)}")
    if m[:prediction],do: IO.puts("Previsão: #{fmt(m.prediction)}")
  end
  defp fmt(x),do: :erlang.float_to_binary(x,decimals: 6)
  defp json(v) when is_map(v),do: "{"<>Enum.map_join(v,",",fn {k,x}->"\"#{k}\":"<>json(x) end)<>"}"
  defp json(v) when is_list(v),do: "["<>Enum.map_join(v,",",&json/1)<> "]"
  defp json(v) when is_number(v),do: to_string(v)
  defp usage,do: IO.puts("Uso: ara320 --x 1,2,3 --y 2,4,5 [--predict 4] [--json]")
end
