# ArcadeDuck 1.0.0 para Chimera

Core exclusivo de arcade para o [Chimera de 12/12](https://github.com/ToolAssisted-run/chimera/commit/414da0c9bec8a994f3ed41e0c2044f04c3d8afdb). Usa o [ArcadeDuck 1.0.0](https://github.com/StillJC/ArcadeDuck/tree/5afb4e04e8d1c232afc0e0d008e124bc1779cf66) em um único módulo Waterbox.

## Instalação

1. Baixe o artefato **ArcadeDuck-1.0.0** da compilação no GitHub Actions.
2. Extraia o arquivo **arcadeduck.chimeraCore** na pasta **cores** do Chimera de 12/12.
3. Crie um projeto com o core **ArcadeDuck** e selecione a placa do jogo.
4. Adicione o ZIP do jogo com o nome original do MAME. Se houver CHD, adicione-o ao mesmo campo. Selecione o ZIP de firmware da placa quando solicitado.

| Placa | Jogo de exemplo | Firmware |
| --- | --- | --- |
| Namco System 11 | tekken2.zip | namcoc76.zip |
| Capcom ZN-2 | sfex2.zip | coh3002c.zip |

O menu lista as 18 placas declaradas na base da versão 1.0.0. A presença de uma placa no menu não garante o funcionamento de todos os jogos, controles especiais ou periféricos. O core não oferece comunicação em rede. ROMs e firmwares não acompanham o pacote.

## Créditos

Integração baseada no [core de Sergio Martin](https://github.com/ToolAssisted-run/chimera-core-duckstation). O ArcadeDuck de StillJC deriva da versão GPL do DuckStation. Consulte [LICENSE](LICENSE) e [as licenças do pacote](waterbox/package-licenses.json).

Não ofereço suporte nem me responsabilizo pelo uso do código.
