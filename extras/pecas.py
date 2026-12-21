"""Altera uma cópia de uma peça do Omarchy. Uso: pecas.py <peça> <pasta da cópia>.
Cada alteração exige encontrar o texto original: se o Omarchy tiver mudado, pára sem escrever nada."""
import sys
from pathlib import Path

RELOGIO = '''
    // Barro: relógio e data. Só texto, não toca na palavra-passe.
    Column {
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottom: inputField.top
      anchors.bottomMargin: Math.round(parent.height * 0.08)
      spacing: Style.space(4)

      Timer {
        interval: 1000
        repeat: true
        triggeredOnStart: true
        running: root.loadBackground
        onTriggered: {
          var agora = new Date()
          var lingua = Qt.locale(Commons.I18n.formatLocale)
          barroHora.text = Qt.formatTime(agora, "HH:mm")
          barroData.text = agora.toLocaleDateString(lingua, Locale.LongFormat)
        }
      }

      Text {
        id: barroHora
        anchors.horizontalCenter: parent.horizontalCenter
        textFormat: Text.PlainText
        color: Commons.Color.lock.text
        font.family: Style.font.family
        font.pixelSize: Math.round(root.height * 0.13)
        font.weight: Font.Light
        style: Text.Raised
        styleColor: "#66000000"
      }

      Text {
        id: barroData
        anchors.horizontalCenter: parent.horizontalCenter
        textFormat: Text.PlainText
        color: Commons.Color.lock.text
        opacity: 0.85
        font.family: Style.font.family
        font.pixelSize: Math.round(root.height * 0.022)
      }
    }

    BorderSurface {
      id: inputField'''

PECAS = {
    "lock": [("LockView.qml", "blurMax: 128", "blurMax: 56"),
             ("LockView.qml", "\n    BorderSurface {\n      id: inputField", RELOGIO)],
    "notifications": [
        ("Service.qml", "readonly property int arriveDuration: 250", "readonly property int arriveDuration: 520"),
        ("Service.qml", "readonly property int leaveDuration: 200", "readonly property int leaveDuration: 340"),
        ("Toast.qml", '  scale: scene ? scene.at(row.key, "scale") : 1',
         '  scale: scene ? scene.at(row.key, "scale") : 1\n'
         '  // Barro: entra e sai a deslizar pela direita, ao ritmo da própria opacidade.\n'
         '  transform: Translate { x: card.scene && (card.scene.fresh[card.row.key] || card.scene.leaving[card.row.key]) ? (1 - card.opacity) * card.width : 0 }'),
    ],
    "background": [("Background.qml", "duration: Style.duration(840)\n    easing.type: Easing.OutCubic",
                    "duration: Style.duration(2200)\n    easing.type: Easing.InOutCubic")],
}

def aplicar(peca, pasta):
    novos = {}
    for ficheiro, antes, depois in PECAS[peca]:
        caminho = Path(pasta) / ficheiro
        texto = novos.get(caminho) or caminho.read_text()
        if texto.count(antes) != 1:
            sys.exit(f"{peca}: o Omarchy mudou ({ficheiro}); não alterei nada.")
        novos[caminho] = texto.replace(antes, depois)
    for caminho, texto in novos.items():
        caminho.write_text(texto)

if __name__ == "__main__":
    aplicar(sys.argv[1], sys.argv[2])
