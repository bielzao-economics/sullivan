#' Calcula a expectativa de vida saudável pelo método de Sullivan
#'
#' Esta função implementa o método de Sullivan para decompor a
#' expectativa de vida total em anos vividos com e sem incapacidade,
#' usando tábuas de vida e prevalências por idade.
#'
#' @param lt Data frame com a tábua de vida. Deve conter as colunas:
#'   \code{nLx} (pessoas-anos vividos no intervalo),
#'   \code{lx} (sobreviventes à idade exata x),
#'   \code{ex} (expectativa de vida à idade x).
#' @param pop Vetor numérico com a população total em cada idade.
#'   Deve ter o mesmo comprimento que o número de linhas de \code{lt}.
#' @param evento Vetor numérico com o número de casos da condição
#'   (doença, incapacidade) em cada idade. Deve ter o mesmo
#'   comprimento que \code{pop}.
#'
#' @return Um data frame com as colunas originais de \code{lt} mais:
#'   \item{populacao_referencia}{População por idade}
#'   \item{casos_evento}{Número de casos por idade}
#'   \item{prevalencia}{Proporção de casos (evento/pop)}
#'   \item{Lx_livre}{Pessoas-anos vividos sem a condição}
#'   \item{Tx_livre}{Total de pessoas-anos livres a partir da idade x}
#'   \item{e_livre}{Expectativa de vida livre da condição}
#'   \item{e_com}{Expectativa de vida com a condição (\code{ex - e_livre})}
#'   \item{e_livre_perc}{Percentual da expectativa de vida total que é livre}
#'
#' @references
#' Sullivan, D. F. (1971). A single index of mortality and morbidity.
#' *HSMHA Health Reports*, 86(4), 347-354. \doi{10.2307/4594169}
#'
#' @export
#'
#' @examples
#' # Exemplo básico:
#' lt_exemplo <- data.frame(
#'  idade = c(0,1,5,10,15,20,25,30,35,40,
#'            45,50,55,60,65,70,75,80,85),
#'
#'  nLx = c(98161.87,390843.64,487514.50,486677.81,
#'          484934.56,481646.49,477470.06,472725.09,
#'          466972.59,459433.56,449183.27,435217.18,
#'          416061.40,389704.29,354250.59,307854.70,
#'          249744.55,182269.14,187410.20),
#'
#'  lx = c(100000.00,97916.62,97581.94,97423.86,
#'          97247.26,96726.56,95932.04,95055.99,
#'          94034.05,92754.99,91018.44,88654.87,
#'          85432.00,80992.56,74889.16,66811.08,
#'          56330.80,43567.02,29340.64),
#'
#'  ex = c(72.780755,73.326811,69.573016,64.681850,
#'         59.794770,55.103201,50.538868,45.981601,
#'         41.454148,36.991314,32.649378,28.453169,
#'         24.432237,20.634408,17.112346,13.879114,
#'         10.996184,8.485303,6.387393)
#' )
#'
#' pop_exemplo <- c(2564309,10808936,14201573,7741471,
#'                  2606338,1988657,2056015,2401850,
#'                  2498101,2665232,2693181,2668892,
#'                  2550211,2355323,2166894,1688035,
#'                  1111327,723301,493148
#'                  )
#'
#' evento_exemplo <- c(0,6773,9905,10118,2864,
#'                      6172,12009,18344,31454,70734,
#'                      114411,142446,180937,211934,209495,
#'                      200629,124710,75442,46498)
#'
#'
#' resultado <- sullivan(lt_exemplo, pop_exemplo, evento_exemplo)
#' head(resultado)

sullivan <- function(lt, pop, evento){

  ##### Verificacao Inicial ####

  ## Verifica se a tabua de vida é um dataframe
  if (!is.data.frame(lt)) {
    stop("'lt' deve ser um data frame", call. = FALSE)
  }

  ## Verifica se pop é numérico
  if (!is.numeric(pop)) {
    stop("'pop' deve ser um vetor numerico", call. = FALSE)
  }

  ## Verifica se evento é numérico
  if (!is.numeric(evento)) {
    stop("'evento' deve ser um vetor numerico", call. = FALSE)
  }

  ## Verifica compatibilidade de tamanhos
  if (length(pop) != nrow(lt)) {
    stop("'pop' deve ter o mesmo comprimento que o numero de linhas de 'lt'", call. = FALSE)
  }

  if (length(evento) != nrow(lt)) {
    stop("'evento' deve ter o mesmo comprimento que o numero de linhas de 'lt'", call. = FALSE)
  }

  ##### Verificacao Colunas ####

  ## Colunas necessarias para o metodo de sullivan
  colunas_necessarias <- c('nLx', 'lx', 'ex')

  if (!all(colunas_necessarias %in% names(lt))) {
    colunas_faltantes <- setdiff(
      colunas_necessarias, names(lt)
      )
    stop(
      "Colunas faltantes na tabua de vida: ",
      paste(colunas_faltantes, collapse = ", "),
      call. = FALSE
    )
  }

  if (!all(vapply(lt[colunas_necessarias], is.numeric, logical(1)))) {
    stop("As colunas 'nLx', 'lx' e 'ex' devem ser numericas", call. = FALSE)
  }

  if (any(lt$lx <= 0, na.rm = TRUE)) {
    stop("A coluna 'lx' deve conter apenas valores positivos", call. = FALSE)
  }

  ##### Verificacao dos valores ####

  if (anyNA(pop) || anyNA(evento)) {
    stop("'pop' e 'evento' nao podem conter NA", call. = FALSE)
  }

  if (any(pop <= 0)) {
    stop("'pop' deve conter apenas valores positivos", call. = FALSE)
  }

  if (any(evento < 0) || any(evento > pop)) {
    stop("'evento' deve estar entre 0 e 'pop' em cada idade", call. = FALSE)
  }

  ##### Calculo do metodo ####

  df <- lt

  ## Acrescentando colunas de entrada ao dataframe
  df$populacao_referencia <- pop
  df$casos_evento <- evento

  ## Calcula a prevalencia (proporcao de casos)
  df$prevalencia <- evento / pop

  ## Metricas livres da doenca
  df$Lx_livre <- df$nLx * (1 - df$prevalencia)
  df$Tx_livre <- rev(cumsum(rev(df$Lx_livre)))
  df$e_livre <- df$Tx_livre / df$lx

  ## Metricas com a doenca
  df$e_com <- df$ex - df$e_livre

  ## Percentual livre
  df$e_livre_perc <- 100 * (df$e_livre / df$ex)

  # Retornar o dataframe modificado
  return(df)
}
