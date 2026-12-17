import QtQuick
import Quickshell

Text { 
	SystemClock {
		id: clock
		precision: SystemClock.Minutes
	}
	
	
	text: Qt.formatDateTime(clock.date, "HH:mm")
	font.family: Theme.font 
	font.pixelSize: Theme.fontSizeLg
	font.bold: false
	color: Theme.primary

	Behavior on color {
		ColorAnimation {duration: 200 }
 }
}
