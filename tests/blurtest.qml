/*
    SPDX-FileCopyrightText: 2027 David Edmundson <davidedmundson@kde.org>

    SPDX-License-Identifier: LGPL-2.0-or-later
*/

import QtQuick
import QtQuick.Controls as Controls
import QtQuick.Layouts
import org.kde.graphicaleffects

Window {
    width: 400
    height: 400
    visible: true
    title: "Blur Effect Test"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Image {
                id: sourceImage
                anchors.fill: parent
                source: "testimage.png"
                fillMode: Image.PreserveAspectFit
            }

            Blur {
                anchors.fill: parent
                source: sourceImage
                fastBlurAmount: fastBlurSlider.value
                blurMultiplier: blurMultiplierSlider.value
            }
        }

        Controls.Label {
            text: "fastBlurAmount: " + fastBlurSlider.value.toFixed(2)
        }

        Controls.Slider {
            id: fastBlurSlider
            Layout.fillWidth: true
            from: 0.0
            to: 1.0
            stepSize: 0.01
            value: 0.5
        }

        Controls.Label {
            text: "blurMultiplier: " + blurMultiplierSlider.value.toFixed(2)
        }

        Controls.Slider {
            id: blurMultiplierSlider
            Layout.fillWidth: true
            from: 0.0
            to: 2.0
            stepSize: 0.05
            value: 0.0
        }
    }
}
