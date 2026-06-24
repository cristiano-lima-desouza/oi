# Escudo do Vasco em RISC-V Assembly

Programa simples em Assembly RISC-V que imprime uma representação em ASCII do escudo do Vasco da Gama na tela.

## Prévia da saída

```text
        .----------------------------.
       /        VASCO DA GAMA        \
      /--------------------------------\
      |                                |
      |  CRVG                 ////     |
      |                      ////      |
      |        +            ////       |
      |        |           ////        |
      |      --+--        ////         |
      |        |         ////          |
      |        +        ////           |
      |                ////            |
      |               ////             |
      |                                |
      '-----------.        .-----------'
                   \      /
                    \    /
                     \  /
                      \/
```

## Como executar

Use um simulador RISC-V compatível com as chamadas de sistema do RARS/Venus.

### RARS

1. Abra o arquivo `main.s` no RARS.
2. Clique em **Assemble**.
3. Clique em **Run**.

### Linha de comando com RARS

```bash
java -jar rars.jar main.s
```

O programa usa:

- `a7 = 4` para imprimir a string apontada por `a0`.
- `a7 = 10` para encerrar a execução.
