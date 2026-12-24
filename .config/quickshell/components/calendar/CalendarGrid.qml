import QtQuick
import QtQuick.Layouts
import qs.config
import qs.components.calendar

GridLayout {
    id: root

    required property int month
    required property int year
    required property date today
    required property date selectedDate
    property var markedDates: [] // ["2026-12-25", ...]

    // dia da semana do dia 1 (0 = domingo)
    readonly property int offset: new Date(year, month, 1).getDay()
    readonly property int daysInMonth: new Date(year, month + 1, 0).getDate()

    signal dayClicked(date day)

    columns: 7
    rowSpacing: Config.sizes.margins.small
    columnSpacing: Config.sizes.margins.small
    uniformCellWidths: true

    Repeater {
        model: Math.ceil((root.offset + root.daysInMonth) / 7) * 7

        CalendarDay {
            required property int index

            Layout.fillWidth: true
            day: new Date(root.year, root.month, 1 - root.offset + index)
            inMonth: day.getMonth() === root.month
            isToday: day.toDateString() === root.today.toDateString()
            isSelected: day.toDateString() === root.selectedDate.toDateString()
            isMarked: root.markedDates.includes(Qt.formatDate(day, "yyyy-MM-dd"))
            onClicked: root.dayClicked(day)
        }
    }
}
