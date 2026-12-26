package com.longislandcarshow.android

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class DealsTest {
    private fun ids(count: Int) = (1..count).map { "$it" }

    @Test
    fun listsShorterThanOneIntervalShowNoDeals() {
        assertTrue(DealPlacement.dealsAfter(ids(7), listOf("a"), 0).isEmpty())
        assertTrue(DealPlacement.dealsAfter(ids(0), listOf("a"), 0).isEmpty())
        assertTrue(DealPlacement.dealsAfter(ids(8), emptyList<String>(), 0).isEmpty())
    }

    @Test
    fun dealsFollowEveryEighthEventAndNeverRepeat() {
        assertEquals(mapOf("8" to "a", "16" to "b"), DealPlacement.dealsAfter(ids(23), listOf("a", "b", "c"), 0))
        assertEquals(mapOf("8" to "a", "16" to "b"), DealPlacement.dealsAfter(ids(100), listOf("a", "b"), 0))
    }

    @Test
    fun topDealRotatesDaily() {
        val top = (0L..3L).map { DealPlacement.dealsAfter(ids(8), listOf("a", "b", "c"), it)["8"] }
        assertEquals(listOf("a", "b", "c", "a"), top)
    }

    @Test
    fun onlyPaidDealsJoinTheEventsList() {
        assertEquals(Deals.all.size, Deals.all.map { it.id }.toSet().size)
        assertFalse(Deals.eventsList.any { it.id == "gasbuddy" })
        assertEquals(Deals.AMAZON_DISCLOSURE, Deals.all.first { it.id == "amazon" }.disclosure)
    }
}
