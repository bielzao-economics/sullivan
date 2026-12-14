# Introdução ao Método de Sullivan

## O que é o Método de Sullivan?

O método de Sullivan é uma técnica demográfica para decompor a
expectativa de vida total em anos vividos com e sem uma determinada
condição de saúde. Ele combina tábuas de vida com dados de prevalência
por idade para estimar a expectativa de vida saudável.

Para usar a função sullivan(), você precisa de:

1.  Tábua de vida com colunas nLx, lx e ex
2.  População por idade
3.  Número de casos da condição por idade

## Exemplo Básico

``` r

library(sullivan)

# Tábua de vida exemplo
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
  
  ex = c(72.78, 73.33, 69.57, 64.68,
         59.79, 55.10, 50.54, 45.98,
         41.45, 36.99, 32.65, 28.45,
         24.43, 20.63, 17.11, 13.88,
         11.00, 8.49, 6.39)
)

# População e casos de incapacidade
pop_exemplo <- c(2564309, 10808936, 14201573, 7741471,
                 2606338, 1988657, 2056015, 2401850,
                 2498101, 2665232, 2693181, 2668892,
                 2550211, 2355323, 2166894, 1688035,
                 1111327, 723301, 493148)

evento_exemplo <- c(0, 6773, 9905, 10118, 2864,
                    6172, 12009, 18344, 31454, 70734,
                    114411, 142446, 180937, 211934, 209495,
                    200629, 124710, 75442, 46498)

# Aplicar o método de Sullivan
resultado <- sullivan(lt_exemplo, pop_exemplo, evento_exemplo)

# Ver os primeiros resultados
head(resultado)
```

    ##   idade       nLx        lx    ex populacao_referencia casos_evento
    ## 1     0  98161.87 100000.00 72.78              2564309            0
    ## 2     1 390843.64  97916.62 73.33             10808936         6773
    ## 3     5 487514.50  97581.94 69.57             14201573         9905
    ## 4    10 486677.81  97423.86 64.68              7741471        10118
    ## 5    15 484934.56  97247.26 59.79              2606338         2864
    ## 6    20 481646.49  96726.56 55.10              1988657         6172
    ##    prevalencia  Lx_livre Tx_livre  e_livre    e_com e_livre_perc
    ## 1 0.0000000000  98161.87  7007913 70.07913 2.700874     96.28899
    ## 2 0.0006266112 390598.73  6909751 70.56770 2.762300     96.23306
    ## 3 0.0006974580 487174.48  6519152 66.80695 2.763048     96.02839
    ## 4 0.0013069867 486041.73  6031978 61.91479 2.765213     95.72478
    ## 5 0.0010988598 484401.68  5545936 57.02922 2.760776     95.38255
    ## 6 0.0031036021 480151.65  5061534 52.32828 2.771724     94.96965
