
# sullivan

<!-- badges: start -->

[![R-CMD-check](https://github.com/bielzao-economics/sullivan/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/bielzao-economics/sullivan/actions/workflows/R-CMD-check.yaml)
[![pkgdown](https://github.com/bielzao-economics/sullivan/actions/workflows/pkgdown.yaml/badge.svg)](https://github.com/bielzao-economics/sullivan/actions/workflows/pkgdown.yaml)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![License:
MIT](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)
<!-- badges: end -->

## Visão geral

O **sullivan** implementa o [método de
Sullivan](https://bielzao-economics.github.io/sullivan/articles/introducao_sullivan.html)
para decompor a expectativa de vida total em anos vividos **com** e
**sem** uma condição de saúde (incapacidade, doença, dependência),
combinando uma tábua de vida com as prevalências da condição por idade.
O resultado é uma estimativa da expectativa de vida saudável (*health
expectancy*) e do percentual da vida restante livre da condição.

O pacote foi desenvolvido no âmbito do Mestrado em Demografia (Unicamp)
por Gabriel Alves da Costa, sob orientação de Luciana Correia Alves.

## Instalação

Você pode instalar a versão de desenvolvimento do sullivan a partir do
[GitHub](https://github.com/) com:

``` r
# install.packages("remotes")
remotes::install_github("bielzao-economics/sullivan")
```

## Exemplo

Um exemplo básico de como aplicar o método a uma tábua de vida:

``` r
library(sullivan)

lt_exemplo <- data.frame(
  idade = c(0, 1, 5, 10, 15, 20, 25, 30, 35, 40,
            45, 50, 55, 60, 65, 70, 75, 80, 85),
  nLx = c(98161.87, 390843.64, 487514.50, 486677.81,
          484934.56, 481646.49, 477470.06, 472725.09,
          466972.59, 459433.56, 449183.27, 435217.18,
          416061.40, 389704.29, 354250.59, 307854.70,
          249744.55, 182269.14, 187410.20),
  lx = c(100000.00, 97916.62, 97581.94, 97423.86,
         97247.26, 96726.56, 95932.04, 95055.99,
         94034.05, 92754.99, 91018.44, 88654.87,
         85432.00, 80992.56, 74889.16, 66811.08,
         56330.80, 43567.02, 29340.64),
  ex = c(72.78, 73.33, 69.57, 64.68, 59.79, 55.10,
         50.54, 45.98, 41.45, 36.99, 32.65, 28.45,
         24.43, 20.63, 17.11, 13.88, 11.00, 8.49, 6.39)
)

pop_exemplo <- c(2564309, 10808936, 14201573, 7741471,
                 2606338, 1988657, 2056015, 2401850,
                 2498101, 2665232, 2693181, 2668892,
                 2550211, 2355323, 2166894, 1688035,
                 1111327, 723301, 493148)

evento_exemplo <- c(0, 6773, 9905, 10118, 2864,
                     6172, 12009, 18344, 31454, 70734,
                     114411, 142446, 180937, 211934, 209495,
                     200629, 124710, 75442, 46498)

resultado <- sullivan(lt_exemplo, pop_exemplo, evento_exemplo)
head(resultado[, c("idade", "ex", "prevalencia", "e_livre", "e_livre_perc")])
#>   idade    ex  prevalencia  e_livre e_livre_perc
#> 1     0 72.78 0.0000000000 70.07913     96.28899
#> 2     1 73.33 0.0006266112 70.56770     96.23306
#> 3     5 69.57 0.0006974580 66.80695     96.02839
#> 4    10 64.68 0.0013069867 61.91479     95.72478
#> 5    15 59.79 0.0010988598 57.02922     95.38255
#> 6    20 55.10 0.0031036021 52.32828     94.96965
```

## Saiba mais

-   [Site do pacote](https://bielzao-economics.github.io/sullivan/) —
    referência de funções, vinhetas e changelog.
-   [Introdução ao Método de
    Sullivan](https://bielzao-economics.github.io/sullivan/articles/introducao_sullivan.html)
    — vinheta com a explicação do método e um exemplo completo.

## Como contribuir

Sugestões, relatos de bugs e pull requests são bem-vindos em
<https://github.com/bielzao-economics/sullivan/issues>.

## Licença

MIT © Gabriel Alves da Costa e Luciana Correia Alves
