import QtQuick 2.1
import qb.components 1.0

/// Which bins do you have? Every waste type in the calendar with a switch; a type that is off is not shown anywhere

Screen {
	id: wastecollectionBinsScreen
	screenTitle: "Welke bakken heb je?"

	hasBackButton : true

	// a fixed copy while the screen is open: app.wasteKinds is made again after every change, which would rebuild the switches
	property variant kinds: []

	onShown: {
		kinds = [];
		kinds = app.wasteKinds;
	}

	Text {
		id: binsHelp
		width: isNxt ? 960 : 750
		wrapMode: Text.WordWrap
		text: (kinds.length > 0) ? "Zet uit wat je niet hebt. Dat zie je dan nergens meer op de Toon. Komt er iets nieuws in je kalender, dan staat dat vanzelf aan."
				: "Er zijn nog geen ophaaldagen. Vul eerst je gegevens in bij de instellingen en druk op Opslaan; daarna staan je bakken hier."
		font {
			family: qfont.regular.name
			pixelSize: isNxt ? 20 : 16
		}
		color: "#000000"
		anchors {
			left: parent.left
			leftMargin: isNxt ? 32 : 25
			top: parent.top
			topMargin: isNxt ? 14 : 11
		}
	}

	Flickable {
		id: binsFlick
		clip: true
		contentWidth: width
		contentHeight: binsGrid.height
		flickableDirection: Flickable.VerticalFlick
		anchors {
			left: binsHelp.left
			right: parent.right
			top: binsHelp.bottom
			topMargin: isNxt ? 14 : 11
			bottom: parent.bottom
		}

		Grid {
			id: binsGrid
			columns: 2
			columnSpacing: isNxt ? 20 : 16
			rowSpacing: isNxt ? 8 : 6

			Repeater {
				model: kinds

				Rectangle {
					width: isNxt ? 470 : 367
					height: isNxt ? 64 : 50
					radius: 4
					color: "#FFFFFF"

					Image {
						id: binIcon
						width: isNxt ? 54 : 42
						height: width
						fillMode: Image.PreserveAspectFit
						smooth: true
						source: app.wasteIconURL(modelData.code)
						anchors {
							left: parent.left
							leftMargin: 5
							verticalCenter: parent.verticalCenter
						}
					}

					Text {
						id: binName
						text: modelData.name
						elide: Text.ElideRight
						font {
							family: qfont.semiBold.name
							pixelSize: isNxt ? 18 : 15
						}
						color: "#000000"
						anchors {
							left: binIcon.right
							leftMargin: 10
							right: binToggle.left
							rightMargin: 10
							bottom: parent.verticalCenter
						}
					}

					Text {
						text: "Volgende: " + app.formatWasteDate(modelData.date)
						font {
							family: qfont.regular.name
							pixelSize: isNxt ? 16 : 13
						}
						color: "#606060"
						anchors {
							left: binName.left
							top: parent.verticalCenter
						}
					}

					OnOffToggle {
						id: binToggle
						height: isNxt ? 45 : 36
						leftIsSwitchedOn: false
						anchors {
							right: parent.right
							rightMargin: 5
							verticalCenter: parent.verticalCenter
						}
						Component.onCompleted: isSwitchedOn = !app.isWasteKindHidden(modelData.code)
						onSelectedChangedByUser: app.setWasteKindHidden(modelData.code, !isSwitchedOn)
					}
				}
			}
		}
	}
}
