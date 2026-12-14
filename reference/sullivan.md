# Calcula a expectativa de vida saudável pelo método de Sullivan

Esta função implementa o método de Sullivan para decompor a expectativa
de vida total em anos vividos com e sem incapacidade, usando tábuas de
vida e prevalências por idade.

## Usage

``` r
sullivan(lt, pop, evento)
```

## Arguments

- lt:

  Data frame com a tábua de vida. Deve conter as colunas: `nLx`
  (pessoas-anos vividos no intervalo), `lx` (sobreviventes à idade exata
  x), `ex` (expectativa de vida à idade x).

- pop:

  Vetor numérico com a população total em cada idade. Deve ter o mesmo
  comprimento que o número de linhas de `lt`.

- evento:

  Vetor numérico com o número de casos da condição (doença,
  incapacidade) em cada idade. Deve ter o mesmo comprimento que `pop`.

## Value

Um data frame com as colunas originais de `lt` mais:

- populacao_referencia:

  População por idade

- casos_evento:

  Número de casos por idade

- prevalencia:

  Proporção de casos (evento/pop)

- Lx_livre:

  Pessoas-anos vividos sem a condição

- Tx_livre:

  Total de pessoas-anos livres a partir da idade x

- e_livre:

  Expectativa de vida livre da condição

- e_com:

  Expectativa de vida com a condição (`ex - e_livre`)

- e_livre_perc:

  Percentual da expectativa de vida total que é livre

## References

Sullivan, D. F. (1971). A single index of mortality and morbidity.
*HSMHA Health Reports*, 86(4), 347-354.
[doi:10.2307/4594169](https://doi.org/10.2307/4594169)

## Examples

``` r
# Exemplo básico:
lt_exemplo <- data.frame(
 idade = c(0,1,5,10,15,20,25,30,35,40,
           45,50,55,60,65,70,75,80,85),

 nLx = c(98161.87,390843.64,487514.50,486677.81,
         484934.56,481646.49,477470.06,472725.09,
         466972.59,459433.56,449183.27,435217.18,
         416061.40,389704.29,354250.59,307854.70,
         249744.55,182269.14,187410.20),

 lx = c(100000.00,97916.62,97581.94,97423.86,
         97247.26,96726.56,95932.04,95055.99,
         94034.05,92754.99,91018.44,88654.87,
         85432.00,80992.56,74889.16,66811.08,
         56330.80,43567.02,29340.64),

 ex = c(72.780755,73.326811,69.573016,64.681850,
        59.794770,55.103201,50.538868,45.981601,
        41.454148,36.991314,32.649378,28.453169,
        24.432237,20.634408,17.112346,13.879114,
        10.996184,8.485303,6.387393)
)

pop_exemplo <- c(2564309,10808936,14201573,7741471,
                 2606338,1988657,2056015,2401850,
                 2498101,2665232,2693181,2668892,
                 2550211,2355323,2166894,1688035,
                 1111327,723301,493148
                 )

evento_exemplo <- c(0,6773,9905,10118,2864,
                     6172,12009,18344,31454,70734,
                     114411,142446,180937,211934,209495,
                     200629,124710,75442,46498)


resultado <- sullivan(lt_exemplo, pop_exemplo, evento_exemplo)
head(resultado)
#>   idade       nLx        lx       ex populacao_referencia casos_evento
#> 1     0  98161.87 100000.00 72.78075              2564309            0
#> 2     1 390843.64  97916.62 73.32681             10808936         6773
#> 3     5 487514.50  97581.94 69.57302             14201573         9905
#> 4    10 486677.81  97423.86 64.68185              7741471        10118
#> 5    15 484934.56  97247.26 59.79477              2606338         2864
#> 6    20 481646.49  96726.56 55.10320              1988657         6172
#>    prevalencia  Lx_livre Tx_livre  e_livre    e_com e_livre_perc
#> 1 0.0000000000  98161.87  7007913 70.07913 2.701629     96.28799
#> 2 0.0006266112 390598.73  6909751 70.56770 2.759111     96.23724
#> 3 0.0006974580 487174.48  6519152 66.80695 2.766064     96.02423
#> 4 0.0013069867 486041.73  6031978 61.91479 2.767063     95.72204
#> 5 0.0010988598 484401.68  5545936 57.02922 2.765546     95.37494
#> 6 0.0031036021 480151.65  5061534 52.32828 2.774925     94.96413
```
