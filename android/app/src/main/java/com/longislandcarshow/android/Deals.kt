package com.longislandcarshow.android

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.OpenInNew
import androidx.compose.material.icons.filled.DirectionsCar
import androidx.compose.material.icons.filled.Language
import androidx.compose.material.icons.filled.LocalGasStation
import androidx.compose.material.icons.filled.LocalOffer
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.unit.dp

data class Deal(
    val id: String,
    val title: String,
    val detail: String,
    val icon: ImageVector,
    val url: String,
    val isReferral: Boolean = true,
    val disclosure: String = "We may earn a reward if you use this link."
)

/** Keep the IDs and wording in step with `PartnerOffer.all` in the iOS app. */
object Deals {
    /** Wording the Amazon Associates program requires wherever its links appear. */
    const val AMAZON_DISCLOSURE = "As an Amazon Associate I earn from qualifying purchases."

    val all = listOf(
        Deal("upside", "Upside", "Save on gas with referral code GBNRJ.", Icons.Filled.LocalGasStation, Links.upside),
        Deal("gasbuddy", "GasBuddy", "Compare nearby fuel prices before heading to a show.", Icons.Filled.LocalGasStation, Links.gasBuddy, isReferral = false),
        Deal("3w_liners", "3W Liners", "Car liner and accessory link for show-day cleanup.", Icons.Filled.DirectionsCar, Links.liners),
        Deal("amazon", "Amazon", "General shopping link for detailing supplies, tools, and travel basics.", Icons.Filled.LocalOffer, Links.amazon, disclosure = AMAZON_DISCLOSURE),
        Deal("comfrt", "Comfrt", "Use discount code KLAIRE10.", Icons.Filled.LocalOffer, Links.comfrt),
        Deal("tesla", "Tesla", "Tesla referral link.", Icons.Filled.DirectionsCar, Links.tesla),
        Deal("visible", "Visible", "Visible wireless referral link.", Icons.Filled.Language, Links.visible)
    )

    /** Deals that can appear between events: only the ones that pay. */
    val eventsList = all.filter { it.isReferral }
}

/** Decides which deal, if any, follows each event. Matches `DealPlacement` on iOS. */
object DealPlacement {
    /** One deal card follows every eighth event. Shorter lists show none. */
    const val EVENTS_PER_DEAL = 8

    /**
     * Maps an event ID to the deal shown right after that event.
     *
     * Each deal appears at most once per list. [day] moves the starting deal along
     * by one each day, so every deal gets a turn in the top slot.
     */
    fun <T> dealsAfter(eventIds: List<String>, deals: List<T>, day: Long): Map<String, T> {
        if (deals.isEmpty()) return emptyMap()
        val slots = minOf(eventIds.size / EVENTS_PER_DEAL, deals.size)
        return (0 until slots).associate { slot ->
            eventIds[(slot + 1) * EVENTS_PER_DEAL - 1] to deals[Math.floorMod(day + slot, deals.size)]
        }
    }
}

/** A paid deal shown between events, labeled so it can't be mistaken for a show. */
@Composable
fun DealCard(deal: Deal, onOpen: () -> Unit) {
    val colors = MaterialTheme.colorScheme
    Card(
        onClick = onOpen,
        modifier = Modifier.fillMaxWidth(),
        shape = RoundedCornerShape(8.dp),
        colors = CardDefaults.cardColors(containerColor = colors.background, contentColor = colors.onBackground),
        border = BorderStroke(1.dp, colors.secondary)
    ) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("Paid link", style = MaterialTheme.typography.labelLarge)
            Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Icon(deal.icon, contentDescription = null)
                Column(Modifier.weight(1f)) {
                    Text(deal.title, style = MaterialTheme.typography.titleLarge)
                    Text(deal.detail, style = MaterialTheme.typography.bodyLarge)
                }
                Icon(Icons.AutoMirrored.Filled.OpenInNew, contentDescription = "Opens the partner's website or app")
            }
            Text(deal.disclosure, style = MaterialTheme.typography.bodyMedium, color = colors.tertiary)
        }
    }
}
