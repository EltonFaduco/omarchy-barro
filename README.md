# Barro

Tema cinematográfico para [Omarchy](https://omarchy.org): preto quente, cal e terracota, com pinturas que acompanham o dia.

![Os três fundos: noite, tarde e manhã](docs/fundos.jpg)

| Barro Noite | Barro Cal |
| --- | --- |
| ![Maquete escura](docs/noite.png) | ![Maquete clara](docs/cal.png) |

## Instalar

```bash
git clone https://github.com/EltonFaduco/omarchy-barro.git
cd omarchy-barro
./install.sh --horas
omarchy theme set "Barro Noite"
```

Sem `--horas`, o fundo só muda quando tu o mudares.

## Extras (opcional)

`extras/instalar.sh` junta relógio ao ecrã de bloqueio, notificações a deslizar, fundido lento entre fundos e saudação no terminal. `extras/remover.sh` desfaz.

Para o bloqueio, as notificações e o fundo são criadas cópias tuas das peças do Omarchy, que deixam de receber actualizações até as removeres. Depois de instalar, testa com `omarchy-shell lock preview`.

## Fundo conforme a hora

| Horas | Fundo |
| --- | --- |
| 06:00 às 11:59 | manhã |
| 12:00 às 17:59 | tarde |
| 18:00 às 05:59 | noite |

A verificação corre a cada 15 minutos e só actua com um tema Barro activo. Para desligar: `./uninstall.sh`.

## English

A warm cinematic Omarchy theme in dark and light, with wallpapers that follow the time of day. Download the repository, run `./install.sh --horas`, then `omarchy theme set "Barro Noite"`.

## Licença

Código e paletas: MIT. Imagens: ver [LICENSE](LICENSE).
