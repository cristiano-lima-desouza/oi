# Programa simples em RISC-V para imprimir um escudo ASCII do Vasco da Gama.
# Compatível com simuladores que implementam as ecalls do RARS/Venus:
#   a7 = 4  -> imprime string apontada por a0
#   a7 = 10 -> encerra o programa

.data
escudo_vasco:
    .ascii "\n"
    .ascii "        .----------------------------.\n"
    .ascii "       /        VASCO DA GAMA        \\\n"
    .ascii "      /--------------------------------\\\n"
    .ascii "      |                                |\n"
    .ascii "      |  CRVG                 ////     |\n"
    .ascii "      |                      ////      |\n"
    .ascii "      |        +            ////       |\n"
    .ascii "      |        |           ////        |\n"
    .ascii "      |      --+--        ////         |\n"
    .ascii "      |        |         ////          |\n"
    .ascii "      |        +        ////           |\n"
    .ascii "      |                ////            |\n"
    .ascii "      |               ////             |\n"
    .ascii "      |                                |\n"
    .ascii "      '-----------.        .-----------'\n"
    .ascii "                   \\      /\n"
    .ascii "                    \\    /\n"
    .ascii "                     \\  /\n"
    .ascii "                      \\/\n"
    .asciz "\n"

.text
.globl main
main:
    la a0, escudo_vasco  # carrega o endereco da string
    li a7, 4             # syscall: imprimir string
    ecall

    li a7, 10            # syscall: encerrar programa
    ecall
