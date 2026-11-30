import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    function nextSlide() { presentation.goToNextSlide(); }

    Timer {
        id: advanceTimer
        interval: 6000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: nextSlide()
    }

    Slide {
        Rectangle { anchors.fill: parent; color: "#0f1230" }
        Image { source: "slide1.png"; anchors.fill: parent; fillMode: Image.PreserveAspectFit }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0f1230" }
        Image { source: "slide2.png"; anchors.fill: parent; fillMode: Image.PreserveAspectFit }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0f1230" }
        Image { source: "slide3.png"; anchors.fill: parent; fillMode: Image.PreserveAspectFit }
    }

    function onActivate() { presentation.currentSlide = 0; }
    function onLeave() { }
}
