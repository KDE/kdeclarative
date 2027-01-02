/*
    SPDX-FileCopyrightText: 2027 David Edmundson <davidedmundson@kde.org>

    SPDX-License-Identifier: LGPL-2.0-or-later
*/

// Initially created with Qt Quick Effect Maker (version 0.44)
// This file then contains additional documentation edits

import QtQuick

/*!
    \qmltype Blur
    \inqmlmodule org.kde.graphicaleffects
    \brief Renders a blurred version of a given source.

    The Blur effect renders a blurred version of its source item.
*/
Item {
    id: rootItem

    /*!
        The main source for the effect.
    */
    property Item source: null

    /*!
        Defines the softness of the blur, generally between 0 and 1. A larger value causes the result to appear more blurry.

        \default 0.3
    */
    property real fastBlurAmount: 0.3

    /*!
        Defines a multiplier for extending the blur radius.

        The value ranges from 0.0 (not multiplied) to inf. By default, the property is set to 0.0.
        Increasing the multiplier extends the blur radius, but decreases the blur quality.
    */
    property real blurMultiplier: 0

    BlurHelper {
        id: blurHelper
        anchors.fill: parent
        property int blurMax: 64
        property real blurMultiplier: rootItem.blurMultiplier
    }
    ShaderEffect {
        readonly property alias iSource: rootItem.source
        readonly property alias iSourceBlur1: blurHelper.blurSrc1
        readonly property alias iSourceBlur2: blurHelper.blurSrc2
        readonly property alias iSourceBlur3: blurHelper.blurSrc3
        readonly property alias iSourceBlur4: blurHelper.blurSrc4
        readonly property alias iSourceBlur5: blurHelper.blurSrc5
        readonly property alias fastBlurAmount: rootItem.fastBlurAmount
        readonly property alias blurMultiplier: rootItem.blurMultiplier

        vertexShader: 'qrc:/shaders/blur.vert.qsb'
        fragmentShader: 'qrc:/shaders/blur.frag.qsb'
        anchors.fill: parent
    }
}
