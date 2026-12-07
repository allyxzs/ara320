defmodule ARA320.MixProject do
  use Mix.Project
  def project, do: [app: :ara320, version: "1.0.0", elixir: "~> 1.14", escript: [main_module: ARA320.CLI], deps: []]
  def application, do: [extra_applications: [:logger]]
end
