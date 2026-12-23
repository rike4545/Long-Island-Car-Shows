package com.longislandcarshow.android

import java.time.LocalDateTime
import org.junit.Assert.assertEquals
import org.junit.Test

class GoogleCalendarClientTest {
    private fun parse(start: String, title: String, description: String = "") =
        GoogleCalendarClient.parseIcs(
            "BEGIN:VEVENT\r\nDTSTART$start\r\nSUMMARY:$title\r\nDESCRIPTION:$description\r\nEND:VEVENT\r\n"
        ).single()

    @Test
    fun declaredTypeBeatsTitleKeywords() {
        val title = "Spring Car Show and Swap Meet"
        assertEquals(EventType.CarShow, parse(":20270502T120000Z", title, "Type: Car Show\\nVenue: College").type)
        assertEquals(EventType.CruiseNight, parse(":20270502T120000Z", "Ford Night", "Type: Cruise Night\\nVenue: Lot").type)
    }

    @Test
    fun titleDecidesWhenNoTypeIsDeclared() {
        assertEquals(EventType.CruiseNight, parse(":20270502T120000Z", "Cars & Coffee").type)
    }

    @Test
    fun utcTimesBecomeNewYorkTime() {
        // 9 PM on March 26 in New York is already March 27 in UTC.
        assertEquals(LocalDateTime.of(2027, 3, 26, 21, 0), parse(":20270327T010000Z", "Meet-up").startsAt)
        assertEquals(LocalDateTime.of(2026, 11, 21, 0, 0), parse(":20261121T050000Z", "Poker Run").startsAt)
    }

    @Test
    fun eventsWithoutAStartTimeShowOnlyTheDate() {
        assertEquals("Sun, May 2", parse(";VALUE=DATE:20270502", "Show").dateText)
        assertEquals("Sat, Nov 21", parse(":20261121T050000Z", "Poker Run").dateText)
        assertEquals("Fri, Mar 26 • 9:00 PM", parse(":20270327T010000Z", "Meet-up").dateText)
    }
}
