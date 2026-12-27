import QtQuick
import QtMultimedia

Item {
    id: clock

    property bool soundEnabled: false

    readonly property var soundFiles: [
        Qt.resolvedUrl("../sounds/sound_1.mp3"),
        Qt.resolvedUrl("../sounds/sound_2.mp3"),
        Qt.resolvedUrl("../sounds/sound_3.mp3"),
        Qt.resolvedUrl("../sounds/sound_4.mp3"),
        Qt.resolvedUrl("../sounds/sound_5.mp3"),
        Qt.resolvedUrl("../sounds/sound_6.mp3"),
        Qt.resolvedUrl("../sounds/sound_7.mp3"),
        Qt.resolvedUrl("../sounds/sound_8.mp3"),
        Qt.resolvedUrl("../sounds/sound_9.mp3"),
        Qt.resolvedUrl("../sounds/sound_10.mp3"),
        Qt.resolvedUrl("../sounds/sound_11.mp3"),
        Qt.resolvedUrl("../sounds/sound_12.mp3"),
        Qt.resolvedUrl("../sounds/sound_13.mp3")
    ]

    property date now: new Date()

    readonly property real minuteAngle: now.getMinutes() * 6
    readonly property real hourAngle: (now.getHours() % 12) * 30 + now.getMinutes() * 0.5

    function playSound() {
        if (!soundEnabled) {
            return
        }

        if (player.playbackState !== MediaPlayer.StoppedState) {
            player.stop()
        }

        const index = Math.floor(Math.random() * soundFiles.length)
        player.source = soundFiles[index]
        player.play()
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: clock.now = new Date()
    }

    MediaPlayer {
        id: player
        audioOutput: AudioOutput {
            volume: 1.0
        }
        onErrorOccurred: function (error, errorString) {
            if (error !== MediaPlayer.NoError) {
                console.warn("не получается проиграть звук:", errorString)
            }
        }
    }

    Item {
        id: face
        readonly property real side: Math.min(clock.width, clock.height)
        width: side
        height: side
        anchors.centerIn: parent

        Image {
            id: dial
            anchors.fill: parent
            source: "../images/clock.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
            mipmap: true
        }

        Image {
            id: hourHand
            anchors.centerIn: parent
            width: face.width * 28 / 292
            height: face.height
            source: "../images/clock_hour_hand.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
            mipmap: true
            rotation: clock.hourAngle
        }

        Image {
            id: minuteHand
            anchors.centerIn: parent
            width: face.width * 28 / 292
            height: face.height
            source: "../images/clock_minute_hand.png"
            fillMode: Image.PreserveAspectFit
            smooth: true
            mipmap: true
            rotation: clock.minuteAngle
        }
    }

    MouseArea {
        id: clickArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: clock.playSound()
    }
}
