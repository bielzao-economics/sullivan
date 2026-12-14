# Changelog

## sullivan 0.1.0

- Primeira versão enviada ao CRAN.
- Adiciona a função
  [`sullivan()`](https://bielzao-economics.github.io/sullivan/reference/sullivan.md),
  que implementa o método de Sullivan para estimar a expectativa de vida
  saudável a partir de uma tábua de vida, população e casos de uma
  condição de saúde por idade.
- [`sullivan()`](https://bielzao-economics.github.io/sullivan/reference/sullivan.md)
  retorna também a expectativa de vida com a condição (`e_com`).
- [`sullivan()`](https://bielzao-economics.github.io/sullivan/reference/sullivan.md)
  valida os dados de entrada: `pop` positiva, `evento` entre 0 e `pop`,
  ausência de `NA` e colunas `nLx`, `lx` e `ex` numéricas, com `lx`
  positiva.
- Adiciona a vinheta “Introdução ao Método de Sullivan”.
- Adiciona o site do pacote (pkgdown).
