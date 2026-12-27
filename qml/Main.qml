import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

ApplicationWindow {
    id: root
    width: 1440
    height: 920
    минimumWidth: 1080
    минimumHeight: 720
    visible: true
    title: "NOVA Desk"
    color: "#0b0e13"

    property string currentPage: "Обзор"
    property int selectedMinutes: 25

    component GlassPanel: Rectangle {
        radius: 18
        color: "#b91a2029"
        border.width: 1
        border.color: "#35ffffff"
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#c51e2530" }
            GradientStop { position: 0.55; color: "#a8171d27" }
            GradientStop { position: 1.0; color: "#b5121720" }
        }
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 1
            height: 1
            radius: 1
            color: "#28ffffff"
        }
    }

    component Eyebrow: Text {
        color: "#87919d"
        font.family: "Segoe UI"
        font.pixelSize: 10
        font.weight: Font.DemiBold
        font.letterSpacing: 1.5
    }

    component QuietButton: Button {
        id: control
        implicitHeight: 36
        contentItem: Text {
            text: control.text
            color: control.hovered ? "#f5f7fa" : "#c0c7d0"
            font.family: "Segoe UI"
            font.pixelSize: 11
            font.weight: Font.Medium
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
        background: Rectangle {
            radius: 9
            color: control.down ? "#454050" : control.hovered ? "#303642" : "#202630"
            border.color: control.hovered ? "#596575" : "#303844"
        }
    }

    Rectangle {
        anchors.fill: parent
        color: "#0b0e13"
    }

    // Restrained ambient light: the panels carry the glass effect, not neon decoration.
    Rectangle {
        width: 620
        height: 620
        radius: 310
        x: parent.width - 430
        y: -360
        opacity: 0.18
        color: "#465b79"
        layer.enabled: true
        layer.effect: MultiEffect {
            blurEnabled: true
            blur: 1.0
            blurMax: 64
        }
    }
    Rectangle {
        width: 520
        height: 520
        radius: 260
        x: -340
        y: parent.height - 310
        opacity: 0.12
        color: "#5c526f"
        layer.enabled: true
        layer.effect: MultiEffect {
            blurEnabled: true
            blur: 1.0
            blurMax: 64
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // Sidebar
        Rectangle {
            Layout.preferredWidth: 238
            Layout.fillHeight: true
            color: "#8f11161d"
            border.color: "#20ffffff"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.leftMargin: 22
                anchors.rightMargin: 18
                anchors.topMargin: 26
                anchors.bottomMargin: 18
                spacing: 8

                RowLayout {
                    Layout.bottomMargin: 42
                    spacing: 10
                    Rectangle {
                        width: 30
                        height: 30
                        radius: 9
                        color: "#d9e2ec"
                        Text {
                            anchors.centerIn: parent
                            text: "N"
                            color: "#171c24"
                            font.family: "Segoe UI"
                            font.pixelSize: 16
                            font.weight: Font.Bold
                        }
                    }
                    Text {
                        text: "nova"
                        color: "#edf1f5"
                        font.family: "Segoe UI"
                        font.pixelSize: 19
                        font.weight: Font.DemiBold
                        font.letterSpacing: -0.5
                    }
                    Text {
                        text: "DESK"
                        color: "#788391"
                        font.family: "Segoe UI"
                        font.pixelSize: 9
                        font.weight: Font.DemiBold
                        font.letterSpacing: 1.8
                        Layout.alignment: Qt.AlignBottom
                        Layout.bottomMargin: 4
                    }
                }

                Eyebrow { text: "РАБОЧЕЕ ПРОСТРАНСТВО"; Layout.leftMargin: 10; Layout.bottomMargin: 8 }

                Repeater {
                    model: [
                        { name: "Обзор", glyph: "⌂" },
                        { name: "Мои задачи", glyph: "☷" },
                        { name: "Заметки", glyph: "▤" },
                        { name: "Фокус", glyph: "◷" }
                    ]
                    delegate: Rectangle {
                        Layout.fillWidth: true
                        height: 42
                        radius: 10
                        color: root.currentPage === modelData.name ? "#343d49" : navMouse.containsMouse ? "#1b222c" : "transparent"
                        border.color: root.currentPage === modelData.name ? "#354555" : "transparent"

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 12
                            spacing: 12
                            Text {
                                text: modelData.glyph
                                color: root.currentPage === modelData.name ? "#e7edf4" : "#8793a1"
                                font.pixelSize: 17
                                Layout.preferredWidth: 18
                                horizontalAlignment: Text.AlignHCenter
                            }
                            Text {
                                text: modelData.name
                                color: root.currentPage === modelData.name ? "#f0f3f6" : "#a0a9b5"
                                font.family: "Segoe UI"
                                font.pixelSize: 12
                                font.weight: root.currentPage === modelData.name ? Font.DemiBold : Font.Normal
                            }
                            Item { Layout.fillWidth: true }
                            Text {
                                visible: modelData.name === "Мои задачи" && desk.tasks.filter(t => !t.done).length > 0
                                text: desk.tasks.filter(t => !t.done).length
                                color: "#b5c3d2"
                                font.pixelSize: 10
                            }
                        }
                        MouseArea {
                            id: navMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: root.currentPage = modelData.name
                        }
                        Behavior on color { ColorAnimation { duration: 130 } }
                    }
                }

                Item { Layout.fillHeight: true }

                GlassPanel {
                    Layout.fillWidth: true
                    height: 72
                    Column {
                        anchors.left: parent.left
                        anchors.leftMargin: 13
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 5
                        Text {
                            text: "ЛИЧНОЕ ПРОСТРАНСТВО"
                            color: "#dce3eb"
                            font.family: "Segoe UI"
                            font.pixelSize: 10
                            font.weight: Font.DemiBold
                            font.letterSpacing: 0.8
                        }
                        Text {
                            text: "Работай в своём ритме."
                            color: "#8995a3"
                            font.family: "Segoe UI"
                            font.pixelSize: 10
                        }
                    }
                }
                Text {
                    text: "NOVA DESK  ·  2.1"
                    color: "#586370"
                    font.family: "Segoe UI"
                    font.pixelSize: 9
                    Layout.topMargin: 8
                }
            }
        }

        // Main content
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            RowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 66
                Layout.leftMargin: 38
                Layout.rightMargin: 38
                Text {
                    text: "Workspace   /   " + root.currentPage
                    color: "#8994a1"
                    font.family: "Segoe UI"
                    font.pixelSize: 11
                }
                Item { Layout.fillWidth: true }
                Text {
                    text: Qt.formatDate(new Date(), "dddd, d MMMM")
                    color: "#9da8b4"
                    font.family: "Segoe UI"
                    font.pixelSize: 11
                }
                Rectangle {
                    width: 30
                    height: 30
                    radius: 15
                    color: "#27313c"
                    border.color: "#526171"
                    Text {
                        anchors.centerIn: parent
                        text: "N"
                        color: "#e5ebf1"
                        font.family: "Segoe UI"
                        font.pixelSize: 11
                        font.weight: Font.DemiBold
                    }
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#1d2731"
            }

            Flickable {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                contentWidth: width
                contentHeight: contentColumn.implicitHeight + 60

                ColumnLayout {
                    id: contentColumn
                    width: parent.width - 76
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 18

                    Item {
                        Layout.fillWidth: true
                        height: 142
                        Column {
                            anchors.left: parent.left
                            anchors.verticalCenter: parent.verticalCenter
                            spacing: 9
                            Eyebrow { text: Qt.formatDate(new Date(), "dddd  ·  d MMMM yyyy").toUpperCase() }
                            Text {
                                text: "Место для хороших идей."
                                color: "#f0f3f6"
                                font.family: "Segoe UI"
                                font.pixelSize: 31
                                font.weight: Font.DemiBold
                                font.letterSpacing: -1.1
                            }
                            Text {
                                text: "Спокойное место, чтобы думать, планировать и делать."
                                color: "#929eaa"
                                font.family: "Segoe UI"
                                font.pixelSize: 12
                            }
                        }
                        Rectangle {
                            anchors.right: parent.right
                            anchors.rightMargin: 16
                            anchors.verticalCenter: parent.verticalCenter
                            width: 1
                            height: 72
                            color: "#536170"
                            opacity: 0.55
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 3
                        columnSpacing: 12
                        Repeater {
                            model: [
                                { label: "АКТИВНЫЕ ЗАДАЧИ", value: desk.tasks.filter(t => !t.done).length, note: "Ещё предстоит сделать" },
                                { label: "ВЫПОЛНЕНО", value: desk.tasks.filter(t => t.done).length, note: "Каждый шаг имеет значение" },
                                { label: "ВРЕМЯ ФОКУСА", value: desk.focusMinutes + " мин", note: "Время на важное" }
                            ]
                            delegate: GlassPanel {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 104
                                ColumnLayout {
                                    anchors.fill: parent
                                    anchors.margins: 16
                                    spacing: 6
                                    Eyebrow { text: modelData.label }
                                    Text {
                                        text: modelData.value
                                        color: "#f0f3f6"
                                        font.family: "Segoe UI"
                                        font.pixelSize: 25
                                        font.weight: Font.DemiBold
                                    }
                                    Text {
                                        text: modelData.note
                                        color: "#8793a0"
                                        font.family: "Segoe UI"
                                        font.pixelSize: 10
                                    }
                                }
                            }
                        }
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        columnSpacing: 12
                        rowSpacing: 12

                        GlassPanel {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 356
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                spacing: 12
                                RowLayout {
                                    Layout.fillWidth: true
                                    ColumnLayout {
                                        spacing: 3
                                        Text {
                                            text: "Задачи"
                                            color: "#edf1f5"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 15
                                            font.weight: Font.DemiBold
                                        }
                                        Text {
                                            text: "Держи следующий шаг перед глазами."
                                            color: "#85919e"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 10
                                        }
                                    }
                                    Item { Layout.fillWidth: true }
                                    Text {
                                        text: desk.tasks.length + " всего"
                                        color: "#8c98a5"
                                        font.family: "Segoe UI"
                                        font.pixelSize: 10
                                    }
                                }
                                RowLayout {
                                    Layout.fillWidth: true
                                    spacing: 8
                                    TextField {
                                        id: taskInput
                                        Layout.fillWidth: true
                                        implicitHeight: 37
                                        placeholderText: "Добавить задачу..."
                                        color: "#edf1f5"
                                        placeholderTextColor: "#697582"
                                        font.family: "Segoe UI"
                                        font.pixelSize: 11
                                        leftPadding: 12
                                        background: Rectangle {
                                            radius: 9
                                            color: "#7d0e141b"
                                            border.color: taskInput.activeФокус ? "#71869b" : "#35414e"
                                        }
                                        onAccepted: {
                                            desk.addTask(text)
                                            text = ""
                                        }
                                    }
                                    Button {
                                        text: "Добавить"
                                        onClicked: {
                                            desk.addTask(taskInput.text)
                                            taskInput.text = ""
                                        }
                                        contentItem: Text {
                                            text: "Добавить"
                                            color: "#101820"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 11
                                            font.weight: Font.DemiBold
                                            horizontalAlignment: Text.AlignHCenter
                                            verticalAlignment: Text.AlignVCenter
                                        }
                                        background: Rectangle {
                                            radius: 9
                                            color: "#d4dde5"
                                        }
                                    }
                                }
                                ListView {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    clip: true
                                    model: desk.tasks
                                    spacing: 4
                                    delegate: Rectangle {
                                        width: ListView.view.width
                                        height: 39
                                        radius: 8
                                        color: taskHover.containsMouse ? "#252e38" : "#441c2530"
                                        RowLayout {
                                            anchors.fill: parent
                                            anchors.leftMargin: 8
                                            anchors.rightMargin: 7
                                            CheckBox {
                                                checked: modelData.done
                                                onToggled: desk.toggleTask(modelData.id)
                                            }
                                            Text {
                                                text: modelData.text
                                                color: modelData.done ? "#687583" : "#d6dde4"
                                                font.family: "Segoe UI"
                                                font.pixelSize: 11
                                                Layout.fillWidth: true
                                                elide: Text.ElideRight
                                                font.strikeout: modelData.done
                                            }
                                            ToolButton {
                                                text: "×"
                                                onClicked: desk.deleteTask(modelData.id)
                                                contentItem: Text {
                                                    text: "×"
                                                    color: "#8793a0"
                                                    font.pixelSize: 17
                                                    horizontalAlignment: Text.AlignHCenter
                                                    verticalAlignment: Text.AlignVCenter
                                                }
                                            }
                                        }
                                        MouseArea {
                                            id: taskHover
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            z: -1
                                        }
                                    }
                                }
                                Text {
                                    visible: desk.tasks.length === 0
                                    text: "Nothing here yet. Добавить one small next step."
                                    color: "#7f8b98"
                                    font.family: "Segoe UI"
                                    font.pixelSize: 10
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }
                        }

                        GlassPanel {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 356
                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                spacing: 10
                                RowLayout {
                                    Layout.fillWidth: true
                                    ColumnLayout {
                                        spacing: 3
                                        Text {
                                            text: "Фокус"
                                            color: "#edf1f5"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 15
                                            font.weight: Font.DemiBold
                                        }
                                        Text {
                                            text: "По одному делу за раз."
                                            color: "#85919e"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 10
                                        }
                                    }
                                    Item { Layout.fillWidth: true }
                                    Rectangle {
                                        radius: 10
                                        color: desk.running ? "#263e37" : "#252d36"
                                        border.color: desk.running ? "#456c5e" : "#3c4855"
                                        width: 64
                                        height: 24
                                        Text {
                                            anchors.centerIn: parent
                                            text: desk.running ? "ИДЁТ" : "ГОТОВ"
                                            color: desk.running ? "#a5d4bd" : "#a6b1bc"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 8
                                            font.weight: Font.DemiBold
                                        }
                                    }
                                }
                                Item {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Rectangle {
                                        width: 190
                                        height: 190
                                        radius: 95
                                        anchors.centerIn: parent
                                        color: "#33151d26"
                                        border.width: 1
                                        border.color: "#4b6478"
                                    }
                                    Rectangle {
                                        width: 174
                                        height: 174
                                        radius: 87
                                        anchors.centerIn: parent
                                        color: "#331b2530"
                                        border.width: 1
                                        border.color: "#527a91"
                                    }
                                    Column {
                                        anchors.centerIn: parent
                                        spacing: 5
                                        Text {
                                            text: "ВРЕМЯ СОСРЕДОТОЧИТЬСЯ"
                                            color: "#9aa9b6"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 8
                                            font.letterSpacing: 1.4
                                            anchors.horizontalCenter: parent.horizontalCenter
                                        }
                                        Text {
                                            text: {
                                                let s = desk.remainingSeconds
                                                return String(Math.floor(s / 60)).padСтарт(2, "0") + ":" + String(s % 60).padСтарт(2, "0")
                                            }
                                            color: "#f0f3f6"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 35
                                            font.weight: Font.Light
                                            anchors.horizontalCenter: parent.horizontalCenter
                                        }
                                        Text {
                                            text: "не отвлекайся"
                                            color: "#8795a2"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 9
                                            anchors.horizontalCenter: parent.horizontalCenter
                                        }
                                    }
                                }
                                RowLayout {
                                    Layout.alignment: Qt.AlignHCenter
                                    spacing: 6
                                    Repeater {
                                        model: [25, 15, 5]
                                        delegate: Button {
                                            text: modelData + " мин"
                                            onClicked: {
                                                root.selectedMinutes = modelData
                                                desk.resetTimer(modelData)
                                            }
                                            contentItem: Text {
                                                text: parent.text
                                                color: root.selectedMinutes === modelData ? "#edf2f6" : "#9ca8b4"
                                                font.family: "Segoe UI"
                                                font.pixelSize: 9
                                                horizontalAlignment: Text.AlignHCenter
                                                verticalAlignment: Text.AlignVCenter
                                            }
                                            background: Rectangle {
                                                radius: 8
                                                color: root.selectedMinutes === modelData ? "#3a4857" : "#202832"
                                                border.color: root.selectedMinutes === modelData ? "#64798d" : "#34404c"
                                            }
                                        }
                                    }
                                }
                                RowLayout {
                                    Layout.alignment: Qt.AlignHCenter
                                    Button {
                                        text: desk.running ? "Пауза" : "Старт"
                                        onClicked: desk.running ? desk.pauseTimer() : desk.resumeTimer()
                                        contentItem: Text {
                                            text: parent.text
                                            color: "#101820"
                                            font.family: "Segoe UI"
                                            font.pixelSize: 10
                                            font.weight: Font.DemiBold
                                            horizontalAlignment: Text.AlignHCenter
                                            verticalAlignment: Text.AlignVCenter
                                        }
                                        background: Rectangle {
                                            radius: 8
                                            color: "#d4dde5"
                                        }
                                    }
                                    QuietButton {
                                        text: "Сброс"
                                        onClicked: desk.resetTimer(root.selectedMinutes)
                                    }
                                }
                            }
                        }
                    }

                    GlassPanel {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 148
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 18
                            spacing: 7
                            RowLayout {
                                Layout.fillWidth: true
                                Text {
                                    text: "Быстрая заметка"
                                    color: "#edf1f5"
                                    font.family: "Segoe UI"
                                    font.pixelSize: 14
                                    font.weight: Font.DemiBold
                                }
                                Item { Layout.fillWidth: true }
                                Text {
                                    text: "СОХРАНЯЕТСЯ ЛОКАЛЬНО"
                                    color: "#84919e"
                                    font.family: "Segoe UI"
                                    font.pixelSize: 8
                                    font.letterSpacing: 1
                                }
                            }
                            TextArea {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                text: desk.note
                                placeholderText: "Запиши сюда свою мысль..."
                                color: "#dce3e9"
                                placeholderTextColor: "#697582"
                                wrapMode: TextEdit.Wrap
                                font.family: "Segoe UI"
                                font.pixelSize: 11
                                background: Rectangle {
                                    color: "#44131a22"
                                    radius: 8
                                }
                                onTextChanged: desk.note = text
                            }
                        }
                    }

                    Text {
                        text: "NOVA DESK  /  БОЛЬШЕ ПРОСТРАНСТВА ДЛЯ МЫСЛЕЙ"
                        color: "#5d6976"
                        font.family: "Segoe UI"
                        font.pixelSize: 8
                        font.letterSpacing: 1.2
                        Layout.alignment: Qt.AlignHCenter
                        Layout.topMargin: 2
                        Layout.bottomMargin: 18
                    }
                }
            }
        }
    }

    Connections {
        target: desk
        function onTimerFinished() { timerDone.open() }
    }

    Dialog {
        id: timerDone
        anchors.centerIn: parent
        title: "Сессия завершена"
        modal: true
        standardButtons: Dialog.Ok
        Text {
            text: "Отличная работа. Ты нашёл время для важного."
            color: "#edf1f5"
        }
    }
}
