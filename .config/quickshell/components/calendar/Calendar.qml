import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.config
import qs.components.calendar

ColumnLayout {
    id: root

    property date selectedDate: new Date()
    property int month: new Date().getMonth()
    property int year: new Date().getFullYear()
    property var markedDates: []

    function changeMonth(delta: int): void {
        const d = new Date(year, month + delta, 1);
        month = d.getMonth();
        year = d.getFullYear();
    }

    function goToToday(): void {
        selectedDate = clock.date;
        month = clock.date.getMonth();
        year = clock.date.getFullYear();
    }

    spacing: Config.sizes.margins.large

    SystemClock {
        id: clock
        precision: SystemClock.Hours
    }

    CalendarHeader {
        Layout.fillWidth: true
        month: root.month
        year: root.year
        onPrevious: root.changeMonth(-1)
        onNext: root.changeMonth(1)
        onRefresh: root.goToToday()
    }

    CalendarWeekDays {
        Layout.fillWidth: true
    }

    CalendarGrid {
        Layout.fillWidth: true
        month: root.month
        year: root.year
        today: clock.date
        selectedDate: root.selectedDate
        markedDates: root.markedDates
        onDayClicked: day => root.selectedDate = day
    }
}
