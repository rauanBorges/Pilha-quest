# Pilha Quest

Jogo educativo de química sobre pilhas, NOX e eletroquímica.

- **Modo Torre:** 10 aulas com exemplo resolvido, treino e batalha.
- **Modo Infinito:** 100 andares, 3 vidas e banco de 214 questões.
- **Multiplayer:** salas com código de 4 números, até 4 jogadores. Usa o servidor público e gratuito da HiveMQ, como no Ereré Boys. Todos precisam da mesma versão do app e de internet.

O APK é gerado automaticamente pelo GitHub Actions a cada push na `main`.
Baixe a versão mais recente na aba **Releases**.

O jogo inteiro fica em `www/index.html` e funciona sem internet (menos o multiplayer).
`icons/debug.keystore` é a chave de teste que assina o APK. Sendo sempre a mesma, uma versão nova instala por cima da antiga sem apagar o progresso.
