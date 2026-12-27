import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

ApplicationWindow {
    id: root
    width: 1440; height: 920; minimumWidth: 1050; minimumHeight: 720
    visible: true
    title: "NOVA Desk"
    color: "#090b14"
    property string currentPage: "Обзор"
    property int selectedMinutes: 25
    property bool timerActive: false

    Rectangle { anchors.fill: parent; color: "#090b14" }
    Rectangle {
        width: 600; height: 600; radius: 300; x: parent.width - 520; y: -300
        color: "#39266e"; opacity: 0.20
        layer.enabled: true
        layer.effect: MultiEffect { blurEnabled: true; blur: 1.0 }
    }
    Rectangle {
        width: 460; height: 460; radius: 230; x: -250; y: parent.height - 250
        color: "#124d50"; opacity: 0.13
        layer.enabled: true
        layer.effect: MultiEffect { blurEnabled: true; blur: 1.0 }
    }

    RowLayout {
        anchors.fill: parent; spacing: 0
        Rectangle {
            Layout.preferredWidth: 245; Layout.fillHeight: true
            color: "#0d101b"; border.color: "#202437"; border.width: 1
            ColumnLayout {
                anchors.fill: parent; anchors.margins: 20; spacing: 10
                RowLayout {
                    Layout.bottomMargin: 46; spacing: 11
                    Rectangle {
                        width: 31; height: 31; radius: 10
                        gradient: Gradient { GradientStop { position: 0; color: "#b19aff" } GradientStop { position: 1; color: "#6049c9" } }
                        Text { anchors.centerIn: parent; text: "✦"; color: "white"; font.pixelSize: 19 }
                    }
                    Text { text: "NOVA"; color: "#f4f2ff"; font.pixelSize: 18; font.bold: true; font.letterSpacing: 2 }
                    Text { text: "DESK"; color: "#888da6"; font.pixelSize: 13; font.letterSpacing: 1 }
                }
                Text { text: "WORKSPACE"; color: "#626a84"; font.pixelSize: 10; font.bold: true; font.letterSpacing: 2; Layout.leftMargin: 10 }
                Repeater {
                    model: [{name:"Обзор",glyph:"⌂"},{name:"Мои задачи",glyph:"◷"},{name:"Заметки",glyph:"▤"},{name:"Фокус-сессия",glyph:"◎"}]
                    delegate: Rectangle {
                        Layout.fillWidth: true; height: 45; radius: 10
                        color: root.currentPage === modelData.name ? "#27213f" : navMouse.containsMouse ? "#171b2b" : "transparent"
                        RowLayout { anchors.fill: parent; anchors.leftMargin: 13; spacing: 13
                            Text { text: modelData.glyph; color: root.currentPage === modelData.name ? "#c5b7ff" : "#8c93aa"; font.pixelSize: 20 }
                            Text { text: modelData.name; color: root.currentPage === modelData.name ? "#d4caff" : "#9299b0"; font.pixelSize: 13 }
                            Item { Layout.fillWidth: true }
                            Text { visible: modelData.name === "Мои задачи"; text: desk.tasks.filter(t => !t.done).length; color: "#a99aff"; font.pixelSize: 11 }
                        }
                        MouseArea { id: navMouse; anchors.fill: parent; hoverEnabled: true; onClicked: root.currentPage = modelData.name }
                        Behavior on color { ColorAnimation { duration: 160 } }
                    }
                }
                Item { Layout.fillHeight: true }
                Rectangle { Layout.fillWidth: true; height: 1; color: "#25293a" }
                RowLayout { Layout.topMargin: 10
                    Rectangle { width: 34; height: 34; radius: 11; color: "#7661ce"; Text { anchors.centerIn: parent; text: "N"; color: "white"; font.bold: true } }
                    ColumnLayout { spacing: 3; Text { text: "Твой workspace"; color: "#e7e8f2"; font.pixelSize: 11; font.bold: true } Text { text: "Личное пространство"; color: "#747c96"; font.pixelSize: 10 } }
                }
                Text { text: "NOVA DESK   v2.0.0"; color: "#59617b"; font.pixelSize: 9; Layout.topMargin: 9 }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; spacing: 0
            RowLayout {
                Layout.fillWidth: true; Layout.preferredHeight: 76
                Layout.leftMargin: 44; Layout.rightMargin: 44
                Text { text: "Workspace   /   " + root.currentPage; color: "#9299b0"; font.pixelSize: 12 }
                Item { Layout.fillWidth: true }
                Rectangle { radius: 18; color: "#171b29"; border.color: "#282d40"; width: 150; height: 34
                    Text { anchors.centerIn: parent; text: "●   " + Qt.formatDate(new Date(), "dd MMMM yyyy"); color: "#b4bad0"; font.pixelSize: 10 }
                }
            }
            Rectangle { Layout.fillWidth: true; height: 1; color: "#202437" }
            Flickable {
                Layout.fillWidth: true; Layout.fillHeight: true; clip: true
                contentWidth: width; contentHeight: pageColumn.implicitHeight + 70
                ColumnLayout {
                    id: pageColumn; width: parent.width - 88; anchors.horizontalCenter: parent.horizontalCenter; spacing: 17
                    Item { Layout.fillWidth: true; height: 155
                        Column {
                            anchors.left: parent.left; anchors.verticalCenter: parent.verticalCenter; spacing: 10
                            Text { text: "✦  ТВОЁ ПРОСТРАНСТВО ДЛЯ ИДЕЙ"; color: "#aa95ff"; font.pixelSize: 10; font.bold: true; font.letterSpacing: 2 }
                            Text { text: (new Date().getHours() < 12 ? "Доброе утро" : new Date().getHours() < 18 ? "Добрый день" : "Добрый вечер") + "."; color: "#f5f4ff"; font.pixelSize: 38; font.bold: true; font.letterSpacing: -1 }
                            Text { text: "Меньше хаоса. Больше того, что действительно важно."; color: "#858da7"; font.pixelSize: 13 }
                        }
                        Rectangle { width: 112; height: 112; radius: 56; anchors.right: parent.right; anchors.rightMargin: 70; anchors.verticalCenter: parent.verticalCenter
                            gradient: Gradient { GradientStop { position: 0; color: "#b5a2ff" } GradientStop { position: 0.5; color: "#765de0" } GradientStop { position: 1; color: "#30245e" } }
                            opacity: 0.9
                            Rectangle { width: 148; height: 66; radius: 74; anchors.centerIn: parent; color: "transparent"; border.color: "#a18bff"; opacity: 0.5; rotation: 35 }
                            SequentialAnimation on scale { loops: Animation.Infinite; NumberAnimation { to: 1.06; duration: 1800 }; NumberAnimation { to: 1; duration: 1800 } }
                        }
                    }
                    GridLayout {
                        Layout.fillWidth: true; columns: 3; columnSpacing: 14
                        Repeater {
                            model: [{label:"Задачи",value:desk.tasks.length,sub:"В твоём списке",tone:"#a995ff",symbol:"◷"},{label:"Выполнено",value:desk.tasks.filter(t=>t.done).length,sub:"Отличный прогресс",tone:"#65dfbd",symbol:"✓"},{label:"Фокус сегодня",value:desk.focusMinutes+" мин",sub:"Время для важного",tone:"#7ebaff",symbol:"◎"}]
                            delegate: Rectangle {
                                Layout.fillWidth: true; Layout.preferredHeight: 112; radius: 15; color: "#151a2a"; border.color: "#292e42"
                                ColumnLayout { anchors.fill: parent; anchors.margins: 17; spacing: 7
                                    RowLayout { Layout.fillWidth: true; Text { text: modelData.label; color: "#9ba2b8"; font.pixelSize: 11 } Item { Layout.fillWidth: true } Text { text: modelData.symbol; color: modelData.tone; font.pixelSize: 17 } }
                                    Text { text: modelData.value; color: "#f4f3ff"; font.pixelSize: 27; font.bold: true }
                                    Text { text: modelData.sub; color: "#78819b"; font.pixelSize: 9 }
                                }
                            }
                        }
                    }
                    GridLayout {
                        Layout.fillWidth: true; columns: 2; columnSpacing: 14; rowSpacing: 14
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 350; radius: 15; color: "#151a2a"; border.color: "#292e42"
                            ColumnLayout { anchors.fill: parent; anchors.margins: 20; spacing: 13
                                RowLayout { Layout.fillWidth: true; Text { text: "ТВОЙ ПЛАН"; color: "#858da8"; font.pixelSize: 9; font.bold: true; font.letterSpacing: 2 } Item { Layout.fillWidth: true } Text { text: "Ближайшие задачи"; color: "#f0effa"; font.pixelSize: 16; font.bold: true } }
                                RowLayout {
                                    Layout.fillWidth: true; spacing: 8
                                    TextField { id: taskInput; Layout.fillWidth: true; placeholderText: "Добавить новую задачу..."; color: "white"; font.pixelSize: 11; background: Rectangle { radius: 8; color: "#0d1120"; border.color: "#30364d" }; onAccepted: { desk.addTask(text); text = "" } }
                                    Button { text: "Добавить"; onClicked: { desk.addTask(taskInput.text); taskInput.text = "" }; background: Rectangle { radius: 8; color: "#8069e5" }; contentItem: Text { text: parent.text; color: "white"; font.pixelSize: 10; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter } }
                                }
                                ListView {
                                    Layout.fillWidth: true; Layout.fillHeight: true; clip: true; model: desk.tasks; spacing: 3
                                    delegate: Rectangle {
                                        width: ListView.view.width; height: 39; radius: 7; color: "#ffffff05"
                                        RowLayout { anchors.fill: parent; anchors.leftMargin: 9; anchors.rightMargin: 9
                                            CheckBox { checked: modelData.done; onToggled: desk.toggleTask(modelData.id) }
                                            Text { text: modelData.text; color: modelData.done ? "#6c748e" : "#d6d8e7"; font.pixelSize: 11; Layout.fillWidth: true; elide: Text.ElideRight; font.strikeout: modelData.done }
                                            ToolButton { text: "×"; onClicked: desk.deleteTask(modelData.id); contentItem: Text { text: parent.text; color: "#7e86a0"; font.pixelSize: 18 } }
                                        }
                                    }
                                }
                                Text { visible: desk.tasks.length === 0; text: "Пока всё чисто — добавь первую задачу ✧"; color: "#78819b"; font.pixelSize: 10; Layout.alignment: Qt.AlignHCenter }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true; Layout.preferredHeight: 350; radius: 15; color: "#151a2a"; border.color: "#292e42"
                            ColumnLayout { anchors.fill: parent; anchors.margins: 20; spacing: 10
                                RowLayout { Layout.fillWidth: true; Text { text: "DEEP WORK"; color: "#858da8"; font.pixelSize: 9; font.bold: true; font.letterSpacing: 2 } Item { Layout.fillWidth: true } Text { text: "● READY"; color: "#65dfbd"; font.pixelSize: 9 } }
                                Item { Layout.fillHeight: true; Layout.fillWidth: true
                                    Rectangle { width: 204; height: 204; radius: 102; anchors.centerIn: parent; color: "transparent"; border.width: 5; border.color: "#292d42" }
                                    Rectangle { width: 184; height: 184; radius: 92; anchors.centerIn: parent; color: "#111626"; border.width: 2; border.color: "#917aff" }
                                    Column { anchors.centerIn: parent; spacing: 5
                                        Text { text: "ФОКУС"; color: "#ac99ff"; font.pixelSize: 9; font.letterSpacing: 2; anchors.horizontalCenter: parent.horizontalCenter }
                                        Text { text: { let s=desk.remainingSeconds(); return String(Math.floor(s/60)).padStart(2,"0")+":"+String(s%60).padStart(2,"0") }; color: "#f5f3ff"; font.pixelSize: 37; font.bold: true; anchors.horizontalCenter: parent.horizontalCenter }
                                        Text { text: "минут для себя"; color: "#78819b"; font.pixelSize: 9; anchors.horizontalCenter: parent.horizontalCenter }
                                    }
                                }
                                RowLayout { Layout.alignment: Qt.AlignHCenter
                                    Repeater { model: [25,15,5]; delegate: Button { text: modelData+" мин"; onClicked: { root.selectedMinutes=modelData; desk.resetTimer(modelData) }; background: Rectangle { radius: 7; color: root.selectedMinutes===modelData ? "#332951" : "#1c2132"; border.color: root.selectedMinutes===modelData ? "#8069e5" : "#30364b" }; contentItem: Text { text: parent.text; color: "#c9c1ee"; font.pixelSize: 9; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter } } }
                                }
                                RowLayout { Layout.alignment: Qt.AlignHCenter
                                    Button { text: desk.timerRunning() ? "Пауза" : "Продолжить"; onClicked: desk.timerRunning() ? desk.pauseTimer() : desk.resumeTimer(); background: Rectangle { radius: 8; color: "#8069e5" }; contentItem: Text { text: parent.text; color: "white"; font.pixelSize: 10; padding: 7 } }
                                    Button { text: "Сброс"; onClicked: desk.resetTimer(root.selectedMinutes); background: Rectangle { radius: 8; color: "#252a3b" }; contentItem: Text { text: parent.text; color: "#c8cce0"; font.pixelSize: 10; padding: 7 } }
                                }
                            }
                        }
                    }
                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 155; radius: 15; color: "#1d1932"; border.color: "#3a315d"
                        ColumnLayout { anchors.fill: parent; anchors.margins: 20; spacing: 8
                            Text { text: "БЫСТРАЯ МЫСЛЬ"; color: "#a995ff"; font.pixelSize: 9; font.bold: true; font.letterSpacing: 2 }
                            TextArea { Layout.fillWidth: true; Layout.fillHeight: true; text: desk.note; placeholderText: "Что сейчас у тебя на уме?"; color: "#e9e5ff"; wrapMode: TextEdit.Wrap; font.pixelSize: 12; background: Rectangle { color: "transparent" }; onTextChanged: desk.note = text }
                            Text { text: "Заметки сохраняются на этом компьютере"; color: "#77728f"; font.pixelSize: 9 }
                        }
                    }
                    Text { text: "Сделано для ясных мыслей   ✦   NOVA DESK"; color: "#626a84"; font.pixelSize: 9; Layout.alignment: Qt.AlignHCenter; Layout.topMargin: 5; Layout.bottomMargin: 20 }
                }
            }
        }
    }
    Connections {
        target: desk
        function onTimerFinished() { timerDone.open() }
    }
    Dialog {
        id: timerDone; anchors.centerIn: parent; title: "Сессия завершена"; modal: true
        standardButtons: Dialog.Ok
        Text { text: "Отличная работа! Ты уделил время важному."; color: "#f3f1ff" }
    }
}
