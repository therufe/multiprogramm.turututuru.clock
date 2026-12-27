import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kcmutils as KCM
import org.kde.kirigami as Kirigami

KCM.SimpleKCM {
    property alias cfg_sound: soundCheck.checked

    Kirigami.FormLayout {
        QQC2.CheckBox {
            id: soundCheck
            text: i18n("Воспроизводить звук при клике")
        }
    }
}
