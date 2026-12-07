<div align="center"><img src="assets/logo.svg" width="540" alt="ARA 320 Seriescope" />
<h1>ARA 320 · Seriescope</h1><p><strong>Encontre a tendência. Meça o ajuste. Projete o próximo ponto.</strong></p>
<img src="https://img.shields.io/badge/Elixir-1.14%2B-6E4AA3?style=for-the-badge&logo=elixir" /> <img src="https://img.shields.io/badge/estatística-regressão%20linear-20B99A?style=for-the-badge" /></div>

O **ARA 320** transforma duas listas numéricas em uma leitura estatística: ajusta uma reta por mínimos quadrados, mede correlação e qualidade do ajuste e pode prever `y` para um novo `x`.

## Uma série ganha forma

![Captura do Seriescope analisando uma série linear](assets/screenshot.svg)

### Reta de regressão surgindo sobre os dados

![GIF da regressão linear ajustando uma reta aos pontos](assets/regression.gif)

## Métricas

- **Inclinação e intercepto:** modelo `y = mx + b` calculado por mínimos quadrados.
- **Correlação de Pearson (`r`):** direção e intensidade da relação linear.
- **Coeficiente de determinação (`R²`):** fração da variação de `y` explicada pela reta.
- **Soma dos quadrados dos resíduos (SSE):** distância total entre observações e previsões do modelo.
- **Previsão:** estima `y` para um `x` informado; use com cautela fora da faixa observada.

## Instalação

Requer Elixir 1.14+ e Mix. O projeto não usa dependências externas.

```bash
git clone https://github.com/allyxzs/ara320.git
cd ara320
mix escript.build
```

## Exemplos

```bash
./ara320 --x 1,2,3,4 --y 2,3,5,4
./ara320 --x 1,2,3,4 --y 2,3,5,4 --predict 5
./ara320 --x 1,2,3,4 --y 2,3,5,4 --json
```

Para os dados do exemplo, o ajuste é `y = 0.800000x + 1.500000`, com `r = 0.800000` e `R² = 0.640000`.

## Formato dos dados

- `--x`: valores independentes separados por vírgula.
- `--y`: observações correspondentes, na mesma ordem e quantidade.
- Informe ao menos dois pares e garanta que os valores de `x` variem.
- `--predict`: valor de `x` para estimar `y`.
- `--json`: imprime as métricas e os valores ajustados em formato de mapa.

## Matemática usada

Para cada par `(xᵢ,yᵢ)`, o Seriescope calcula as médias, a covariância e a variância de `x`. A inclinação é `m = Σ((xᵢ−x̄)(yᵢ−ȳ)) / Σ((xᵢ−x̄)²)` e o intercepto é `b = ȳ−m x̄`. `R²` é calculado a partir dos resíduos do ajuste.

Regressão descreve associação linear; não demonstra causalidade. Previsões muito além dos dados observados podem ser pouco confiáveis.

## Estrutura

```text
mix.exs
lib/ara320.ex       # regressão, correlação e previsão
lib/ara320/cli.ex   # CLI e relatórios
assets/             # logo, captura e GIF
```

Licença [MIT](LICENSE).
