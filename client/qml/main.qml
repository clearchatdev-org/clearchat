import QtQuick 
import QtQuick.Window 
import QtQuick.Controls.Material

ApplicationWindow {
    id: window

    minimumWidth: 640
    minimumHeight: 480
    visible: true

    Material.theme: Material.System
    Material.accent: Material.Teal

    title: "Clearchat"

    FontLoader {
        id: fontOne
        source: "fonts/Atkinson_Hyperlegible/AtkinsonHyperlegible-Regular.ttf"
    }

    Pane { 
        id: titleBar
        Material.elevation: 6           
        width: parent.width
        height: 40
    }

    Row {
        id: bar
        
        x: 10
        y: 5

        spacing: 10

        Text {
            text: "CC"
            font.family: fontOne.font.family
            font.pixelSize: 24

            Material.elevation: 6

            color: "teal"
        }

        Button {            
            id: chatButton  
            highlighted: true

            height: 30
            text: qsTr("CHAT")
            font: fontOne.font

            onClicked: {
                chatButton.highlighted = true;
                settingsButton.highlighted = false;
                accountButton.highlighted = false;
            }

        }
        Button {
            id: accountButton
            height: 30

            text: qsTr("ACCOUNT")
            font: fontOne.font

            onClicked: {
                accountButton.highlighted = true;
                settingsButton.highlighted = false;
                chatButton.highlighted = false;
            }
        }
    } 
    
    Button {
        id: settingsButton
      
        x: parent.width - settingsButton.width - 20
        y: 5

        height: 30
        
        text: qsTr("SETTINGS")
        font: fontOne.font

        onClicked: {
            settingsButton.highlighted = true;
            accountButton.highlighted = false;
            chatButton.highlighted = false;
        }
    }

    Button {
        id: themeChanger
        highlighted: true

        x: parent.width - themeChanger.width - 20
        y: parent.height - themeChanger.height - 10

        height: 30

        text: qsTr("Theme: System")
        font: fontOne.font

        states: [
            State {
                name: "System"
                PropertyChanges {themeChanger.text: qsTr("Theme: System")}
                PropertyChanges {window.Material.theme: Material.System}
            },
            State {
                name: "Light"
                PropertyChanges {themeChanger.text: qsTr("Theme: Light")}
                PropertyChanges {window.Material.theme: Material.Light}
            },
            State {
                name: "Dark"
                PropertyChanges {themeChanger.text: qsTr("Theme: Dark")}
                PropertyChanges {window.Material.theme: Material.Dark}
            }
        ]

        state: "System"

        onClicked: {
            if (state == "System")
                state = "Light"  
            else if (state == "Light")
                state = "Dark"
            else
                state = "System"
        }
    }

}

