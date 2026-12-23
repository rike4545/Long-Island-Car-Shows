package com.longislandcarshow.android

import android.Manifest
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.CalendarContract
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Article
import androidx.compose.material.icons.filled.Build
import androidx.compose.material.icons.filled.CalendarMonth
import androidx.compose.material.icons.filled.DirectionsCar
import androidx.compose.material.icons.filled.Edit
import androidx.compose.material.icons.filled.Favorite
import androidx.compose.material.icons.filled.FavoriteBorder
import androidx.compose.material.icons.filled.Groups
import androidx.compose.material.icons.filled.Info
import androidx.compose.material.icons.filled.Language
import androidx.compose.material.icons.filled.Launch
import androidx.compose.material.icons.filled.LocalGasStation
import androidx.compose.material.icons.filled.LocalOffer
import androidx.compose.material.icons.filled.Map
import androidx.compose.material.icons.filled.Notifications
import androidx.compose.material.icons.filled.Palette
import androidx.compose.material.icons.filled.Person
import androidx.compose.material.icons.filled.Refresh
import androidx.compose.material.icons.filled.Save
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Settings
import androidx.compose.material.icons.filled.Share
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.AssistChip
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Divider
import androidx.compose.material3.ElevatedCard
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Tab
import androidx.compose.material3.TabRow
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.lifecycle.viewModelScope
import com.google.zxing.BarcodeFormat
import com.google.zxing.MultiFormatWriter
import com.google.zxing.common.BitMatrix
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.LocalTime
import java.time.ZoneId
import java.time.ZoneOffset
import java.time.format.DateTimeFormatter
import java.util.Locale
import java.util.UUID

class MainActivity : ComponentActivity() {
    private val notificationPermission = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { granted ->
        Toast.makeText(this, if (granted) "Notifications enabled" else "Notifications unchanged", Toast.LENGTH_SHORT).show()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            LongIslandCarShowTheme {
                val context = LocalContext.current
                val model: CarShowViewModel = viewModel(
                    factory = CarShowViewModel.Factory(context.applicationContext)
                )
                LongIslandCarShowApp(
                    model = model,
                    requestNotifications = {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                            notificationPermission.launch(Manifest.permission.POST_NOTIFICATIONS)
                        }
                    }
                )
            }
        }
    }
}

private val RacingGreen = Color(0xFF0C1F14)
private val DeepGreen = Color(0xFF071510)
private val ChromeGold = Color(0xFFB8A96A)
private val PlateCream = Color(0xFFEDE8D8)
private val Paper = Color(0xFFFFFCF0)
private val Ink = Color(0xFF0C1F14)
private val Barlow = FontFamily(
    Font(R.font.barlow_condensed_regular, FontWeight.Normal),
    Font(R.font.barlow_condensed_semibold, FontWeight.SemiBold),
    Font(R.font.barlow_condensed_bold, FontWeight.Bold),
    Font(R.font.barlow_condensed_extrabold, FontWeight.ExtraBold)
)

@Composable
private fun LongIslandCarShowTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = androidx.compose.material3.lightColorScheme(
            primary = RacingGreen,
            secondary = ChromeGold,
            tertiary = Color(0xFF5B6E5E),
            background = PlateCream,
            surface = Paper,
            onPrimary = PlateCream,
            onSecondary = DeepGreen,
            onBackground = Ink,
            onSurface = Ink
        ),
        typography = MaterialTheme.typography.copy(
            displaySmall = MaterialTheme.typography.displaySmall.copy(fontFamily = Barlow, fontWeight = FontWeight.ExtraBold),
            headlineMedium = MaterialTheme.typography.headlineMedium.copy(fontFamily = Barlow, fontWeight = FontWeight.ExtraBold),
            titleLarge = MaterialTheme.typography.titleLarge.copy(fontFamily = Barlow, fontWeight = FontWeight.Bold),
            titleMedium = MaterialTheme.typography.titleMedium.copy(fontFamily = Barlow, fontWeight = FontWeight.SemiBold),
            bodyLarge = MaterialTheme.typography.bodyLarge.copy(fontFamily = Barlow),
            bodyMedium = MaterialTheme.typography.bodyMedium.copy(fontFamily = Barlow),
            labelLarge = MaterialTheme.typography.labelLarge.copy(fontFamily = Barlow, fontWeight = FontWeight.Bold)
        ),
        content = content
    )
}

enum class EventType(val label: String) {
    CarShow("Car Shows"),
    CruiseNight("Cruise Nights")
}

data class CarEvent(
    val id: String,
    val type: EventType,
    val title: String,
    val venue: String,
    val city: String,
    val state: String = "NY",
    val address: String = "",
    val startsAt: LocalDateTime,
    val rainDate: LocalDate? = null,
    val contactPhone: String = "",
    val entryFee: String = "",
    val showCarFee: String = "",
    val hasVendors: Boolean = false,
    val notes: String = "",
    val websiteUrl: String = Links.calendarPdf,
    val source: String = "Long Island Car Club Council"
) {
    val fullAddress: String
        get() = listOf(address.ifBlank { venue }, city, state).filter { it.isNotBlank() }.joinToString(", ")

    /** The calendar stores a show with no stated time at midnight. */
    val hasStartTime: Boolean
        get() = startsAt.toLocalTime() != LocalTime.MIDNIGHT

    val dateText: String
        get() = startsAt.format(if (hasStartTime) longDate else dateOnly)
}

data class CarProfile(
    val name: String = "",
    val year: String = "",
    val make: String = "",
    val model: String = "",
    val color: String = "",
    val club: String = "",
    val story: String = ""
) {
    val title: String
        get() = listOf(year, make, model).filter { it.isNotBlank() }.joinToString(" ").ifBlank { "My Car" }
}

object Links {
    const val website = "https://www.longislandcarclubs.org/"
    const val vanderbiltCarClubs = "https://www.vanderbiltcupraces.com/car_clubs"
    const val vanderbiltEvents = "https://www.vanderbiltcupraces.com/events"
    const val calendarPdf = "https://www.longislandcarclubs.org/_files/ugd/5a19f9_f497df0965f84ea4a6d66c019966690d.pdf"
    const val calendarEmbed = "https://calendar.google.com/calendar/embed?src=0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399%40group.calendar.google.com&ctz=America%2FNew_York"
    const val calendarFeed = "https://calendar.google.com/calendar/ical/0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399@group.calendar.google.com/public/basic.ics"
    const val eventForm = "https://docs.google.com/forms/d/e/1FAIpQLSe5iK4IcA28TKTeooyYLxqCrWiYfB_WZbex8THXH1f5SDWcGg/viewform"
    const val amazon = "https://amzn.to/3OuvArV"
    const val tesla = "https://ts.la/bryan627261"
    const val visible = "https://www.visible.com/get/?3SL9ZDM"
    const val liners = "https://3wlinerscom.sjv.io/6yB3QN"
    const val comfrt = "https://comfrt.com/KLAIRE10"
    const val upside = "https://upside.app.link/GBNRJ"
    const val gasBuddy = "https://www.gasbuddy.com/"
    const val blsAuto = "https://www.bls.gov/iag/tgs/iagauto.htm"
    const val cafe = "https://www.nhtsa.gov/fuel-economy"
    const val rightToRepair = "https://www.ftc.gov/news-events/news/press-releases/2022/10/ftc-approves-final-orders-right-repair-cases-against-harley-davidson-mwe-investments-weber"
    const val insuranceLaw = "https://law.justia.com/codes/new-york/isc/article-26/2610/"
    const val gasSavings = "https://dos.ny.gov/node/42786"
    const val dragStrip = "https://riverheadlocal.com/2019/04/17/u-s-motorsports-association-agrees-with-local-advocates-long-island-needs-a-drag-strip/"
    const val trafficLaws = "https://trafficsafety.ny.gov/v-t-laws"
}

class CarShowViewModel(context: Context) : ViewModel() {
    private val prefs: SharedPreferences = context.getSharedPreferences("long_island_car_show", Context.MODE_PRIVATE)

    var selectedTab by mutableStateOf(AppTab.Events)
    var events by mutableStateOf(SampleEvents.events)
        private set
    var isRefreshing by mutableStateOf(false)
        private set
    var refreshMessage by mutableStateOf("Built-in calendar ready. Tap refresh to sync the public calendar.")
        private set
    var favorites by mutableStateOf(prefs.getStringSet("favorites", emptySet()) ?: emptySet())
        private set
    var profile by mutableStateOf(loadProfile())
        private set
    var largeText by mutableStateOf(prefs.getBoolean("largeText", false))
        private set
    var reduceMotion by mutableStateOf(prefs.getBoolean("reduceMotion", false))
    private set
    private var didManualRefresh = false

    init {
        refreshCalendar()
    }

    fun refreshCalendar(manual: Boolean = false) {
        if (manual) didManualRefresh = true
        viewModelScope.launch {
            isRefreshing = true
            val remoteEvents = runCatching { GoogleCalendarClient.fetch() }.getOrDefault(emptyList())
            events = (SampleEvents.events + remoteEvents)
                .distinctBy { signature(it) }
                .sortedBy { it.startsAt }
            refreshMessage = if (remoteEvents.isEmpty()) {
                if (didManualRefresh) {
                    "Built-in calendar ready. Public calendar did not respond."
                } else {
                    "Built-in calendar ready. Public calendar will sync when available."
                }
            } else {
                "Synced ${remoteEvents.size} Google Calendar events"
            }
            isRefreshing = false
        }
    }

    fun toggleFavorite(event: CarEvent) {
        val updated = if (favorites.contains(event.id)) favorites - event.id else favorites + event.id
        favorites = updated
        prefs.edit().putStringSet("favorites", updated).apply()
    }

    fun updateProfile(updated: CarProfile) {
        profile = updated
        prefs.edit()
            .putString("profile.name", updated.name)
            .putString("profile.year", updated.year)
            .putString("profile.make", updated.make)
            .putString("profile.model", updated.model)
            .putString("profile.color", updated.color)
            .putString("profile.club", updated.club)
            .putString("profile.story", updated.story)
            .apply()
    }

    fun updateLargeText(value: Boolean) {
        largeText = value
        prefs.edit().putBoolean("largeText", value).apply()
    }

    fun updateReduceMotion(value: Boolean) {
        reduceMotion = value
        prefs.edit().putBoolean("reduceMotion", value).apply()
    }

    private fun loadProfile() = CarProfile(
        name = prefs.getString("profile.name", "") ?: "",
        year = prefs.getString("profile.year", "") ?: "",
        make = prefs.getString("profile.make", "") ?: "",
        model = prefs.getString("profile.model", "") ?: "",
        color = prefs.getString("profile.color", "") ?: "",
        club = prefs.getString("profile.club", "") ?: "",
        story = prefs.getString("profile.story", "") ?: ""
    )

    private fun signature(event: CarEvent) = "${event.title.lowercase()}|${event.startsAt.toLocalDate()}|${event.city.lowercase()}"

    class Factory(private val context: Context) : ViewModelProvider.Factory {
        @Suppress("UNCHECKED_CAST")
        override fun <T : ViewModel> create(modelClass: Class<T>): T = CarShowViewModel(context) as T
    }
}

enum class AppTab(val label: String, val icon: ImageVector) {
    Events("Events", Icons.Filled.DirectionsCar),
    Favorites("Saved", Icons.Filled.Favorite),
    MyCar("My Car", Icons.Filled.Person),
    Submit("Submit", Icons.Filled.Add),
    Settings("More", Icons.Filled.Settings)
}

@Composable
fun LongIslandCarShowApp(model: CarShowViewModel, requestNotifications: () -> Unit) {
    Scaffold(
        bottomBar = {
            NavigationBar(containerColor = DeepGreen, contentColor = PlateCream) {
                AppTab.entries.forEach { tab ->
                    NavigationBarItem(
                        selected = model.selectedTab == tab,
                        onClick = { model.selectedTab = tab },
                        icon = { Icon(tab.icon, contentDescription = tab.label) },
                        label = { Text(tab.label) }
                    )
                }
            }
        }
    ) { padding ->
        Box(
            Modifier
                .fillMaxSize()
                .background(Brush.verticalGradient(listOf(Paper, PlateCream)))
                .padding(padding)
        ) {
            when (model.selectedTab) {
                AppTab.Events -> EventsScreen(model)
                AppTab.Favorites -> FavoritesScreen(model)
                AppTab.MyCar -> MyCarScreen(model)
                AppTab.Submit -> SubmitEventScreen()
                AppTab.Settings -> MoreScreen(model, requestNotifications)
            }
        }
    }
}

@Composable
private fun ScreenChrome(title: String, subtitle: String, content: @Composable ColumnScope.() -> Unit) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        HeaderCard(title, subtitle)
        content()
        Spacer(Modifier.height(24.dp))
    }
}

@Composable
private fun HeaderCard(title: String, subtitle: String) {
    ElevatedCard(
        colors = CardDefaults.elevatedCardColors(containerColor = RacingGreen),
        shape = RoundedCornerShape(8.dp)
    ) {
        Row(
            Modifier
                .fillMaxWidth()
                .padding(16.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(14.dp)
        ) {
            Image(
                painter = painterResource(R.drawable.event_placeholder),
                contentDescription = null,
                contentScale = ContentScale.Crop,
                modifier = Modifier
                    .size(76.dp)
                    .clip(RoundedCornerShape(6.dp))
                    .border(1.dp, ChromeGold, RoundedCornerShape(6.dp))
            )
            Column(Modifier.weight(1f)) {
                Text(title, style = MaterialTheme.typography.headlineMedium, color = PlateCream)
                Text(subtitle, style = MaterialTheme.typography.bodyLarge, color = Color(0xFFD8D1AA))
            }
        }
    }
}

@Composable
private fun EventsScreen(model: CarShowViewModel) {
    var selectedType by remember { mutableStateOf(EventType.CarShow) }
    var upcomingOnly by remember { mutableStateOf(true) }
    var query by remember { mutableStateOf("") }
    var detail by remember { mutableStateOf<CarEvent?>(null) }
    val today = LocalDate.now()
    val filtered = model.events
        .filter { it.type == selectedType }
        .filter { !upcomingOnly || !it.startsAt.toLocalDate().isBefore(today) }
        .filter {
            query.isBlank() ||
                listOf(it.title, it.venue, it.city, it.notes).any { field -> field.contains(query, ignoreCase = true) }
        }
        .sortedBy { it.startsAt }
    // Someone searching wants a particular show, so search results stay free of deals.
    val dealsByEventId = if (query.isBlank()) {
        DealPlacement.dealsAfter(filtered.map { it.id }, Deals.eventsList, today.toEpochDay())
    } else {
        emptyMap()
    }
    val context = LocalContext.current

    Column(Modifier.fillMaxSize()) {
        LazyColumn(
            contentPadding = PaddingValues(16.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            item {
                HeaderCard(
                    "Long Island Car Show",
                    "${filtered.size} ${selectedType.label.lowercase(Locale.US)} loaded"
                )
            }
            item {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    EventType.entries.forEach { type ->
                        FilterChip(
                            selected = selectedType == type,
                            onClick = { selectedType = type },
                            label = { Text(type.label) }
                        )
                    }
                }
            }
            item {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                    OutlinedTextField(
                        value = query,
                        onValueChange = { query = it },
                        leadingIcon = { Icon(Icons.Filled.Search, null) },
                        label = { Text("Search") },
                        modifier = Modifier.weight(1f),
                        singleLine = true
                    )
                    FilterChip(
                        selected = upcomingOnly,
                        onClick = { upcomingOnly = !upcomingOnly },
                        label = { Text(if (upcomingOnly) "Upcoming" else "All") }
                    )
                    IconButton(onClick = { model.refreshCalendar(manual = true) }) {
                        Icon(Icons.Filled.Refresh, contentDescription = "Refresh")
                    }
                }
                Text(model.refreshMessage, color = Color(0xFF506458), modifier = Modifier.padding(top = 6.dp))
            }
            item {
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    MetricChip("Next", filtered.firstOrNull()?.startsAt?.format(shortDate) ?: "TBA")
                    MetricChip("Saved", model.favorites.size.toString())
                    MetricChip("Source", if (model.isRefreshing) "Syncing" else "Ready")
                }
            }
            if (filtered.isEmpty()) {
                item {
                    InfoCard(Icons.Filled.CalendarMonth, "No events found", "Try the other event type, switch from Upcoming to All, or clear your search.")
                }
            }
            items(filtered, key = { it.id }) { event ->
                Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    EventRow(
                        event = event,
                        isFavorite = model.favorites.contains(event.id),
                        onFavorite = { model.toggleFavorite(event) },
                        onOpen = { detail = event }
                    )
                    dealsByEventId[event.id]?.let { deal ->
                        DealCard(deal, onOpen = { context.openUrl(deal.url) })
                    }
                }
            }
        }
    }

    detail?.let { event ->
        EventDetailDialog(
            event = event,
            isFavorite = model.favorites.contains(event.id),
            onDismiss = { detail = null },
            onFavorite = { model.toggleFavorite(event) }
        )
    }
}

@Composable
private fun FavoritesScreen(model: CarShowViewModel) {
    var detail by remember { mutableStateOf<CarEvent?>(null) }
    val saved = model.events.filter { model.favorites.contains(it.id) }.sortedBy { it.startsAt }
    ScreenChrome("Saved Events", "Your shortlist for show season") {
        if (saved.isEmpty()) {
            InfoCard(Icons.Filled.FavoriteBorder, "No saved events yet", "Tap the heart on any event to keep it handy.")
        } else {
            saved.forEach { event ->
                EventRow(
                    event = event,
                    isFavorite = true,
                    onFavorite = { model.toggleFavorite(event) },
                    onOpen = { detail = event }
                )
            }
        }
    }
    detail?.let { event ->
        EventDetailDialog(event, true, onDismiss = { detail = null }, onFavorite = { model.toggleFavorite(event) })
    }
}

@Composable
private fun MyCarScreen(model: CarShowViewModel) {
    var editing by remember { mutableStateOf(false) }
    var draft by remember(model.profile) { mutableStateOf(model.profile) }
    ScreenChrome("My Car", "Build a show-day card and QR contact profile") {
        ElevatedCard(shape = RoundedCornerShape(8.dp), colors = CardDefaults.elevatedCardColors(containerColor = Paper)) {
            Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Column(Modifier.weight(1f)) {
                        Text(model.profile.title, style = MaterialTheme.typography.headlineMedium)
                        Text(model.profile.name.ifBlank { "Owner not set" }, color = Color(0xFF506458))
                    }
                    IconButton(onClick = { editing = !editing }) {
                        Icon(if (editing) Icons.Filled.Save else Icons.Filled.Edit, contentDescription = null)
                    }
                }
                if (editing) {
                    ProfileField("Owner", draft.name) { draft = draft.copy(name = it) }
                    ProfileField("Year", draft.year) { draft = draft.copy(year = it) }
                    ProfileField("Make", draft.make) { draft = draft.copy(make = it) }
                    ProfileField("Model", draft.model) { draft = draft.copy(model = it) }
                    ProfileField("Color", draft.color) { draft = draft.copy(color = it) }
                    ProfileField("Club", draft.club) { draft = draft.copy(club = it) }
                    ProfileField("Story", draft.story) { draft = draft.copy(story = it) }
                    Button(onClick = {
                        model.updateProfile(draft)
                        editing = false
                    }) {
                        Icon(Icons.Filled.Save, null)
                        Spacer(Modifier.width(8.dp))
                        Text("Save Profile")
                    }
                } else {
                    ProfileLine("Color", model.profile.color)
                    ProfileLine("Club", model.profile.club)
                    ProfileLine("Story", model.profile.story)
                }
            }
        }
        val payload = "https://www.longislandcarclubs.org/?car=${Uri.encode(model.profile.title)}&owner=${Uri.encode(model.profile.name)}"
        val qr = remember(payload) { qrBitmap(payload, 512) }
        ElevatedCard(shape = RoundedCornerShape(8.dp), colors = CardDefaults.elevatedCardColors(containerColor = Color.White)) {
            Column(Modifier.padding(16.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                Text("Meet Card", style = MaterialTheme.typography.titleLarge)
                Image(qr.asImageBitmap(), contentDescription = "QR code", modifier = Modifier.size(220.dp))
                Text(payload, maxLines = 2, overflow = TextOverflow.Ellipsis, color = Color(0xFF506458))
            }
        }
    }
}

@Composable
private fun SubmitEventScreen() {
    val context = LocalContext.current
    ScreenChrome("Add Event", "Send a show, cruise night, or fundraiser for review") {
        InfoCard(Icons.Filled.Add, "Event Intake", "Open the official intake form to submit dates, venue details, rain date, contacts, and notes.")
        Button(onClick = { context.openUrl(Links.eventForm) }, modifier = Modifier.fillMaxWidth()) {
            Icon(Icons.Filled.Launch, null)
            Spacer(Modifier.width(8.dp))
            Text("Open Event Intake Form")
        }
        OutlinedButton(onClick = { context.openUrl(Links.calendarEmbed) }, modifier = Modifier.fillMaxWidth()) {
            Icon(Icons.Filled.CalendarMonth, null)
            Spacer(Modifier.width(8.dp))
            Text("Open Public Calendar")
        }
    }
}

@Composable
private fun MoreScreen(model: CarShowViewModel, requestNotifications: () -> Unit) {
    var page by remember { mutableStateOf(0) }
    val titles = listOf("Settings", "Clubs", "Advocacy", "Offers")
    ScreenChrome("More", "Settings, clubs, policy resources, and partner links") {
        TabRow(selectedTabIndex = page, containerColor = Color.Transparent) {
            titles.forEachIndexed { index, title ->
                Tab(selected = page == index, onClick = { page = index }, text = { Text(title) })
            }
        }
        when (page) {
            0 -> SettingsPanel(model, requestNotifications)
            1 -> ClubsPanel()
            2 -> AdvocacyPanel()
            3 -> OffersPanel()
        }
    }
}

@Composable
private fun SettingsPanel(model: CarShowViewModel, requestNotifications: () -> Unit) {
    val context = LocalContext.current
    SettingsRow(Icons.Filled.Palette, "Large Text", "Use roomier labels and body copy") {
        Switch(checked = model.largeText, onCheckedChange = model::updateLargeText)
    }
    SettingsRow(Icons.Filled.Build, "Reduce Motion", "Keep transitions calm") {
        Switch(checked = model.reduceMotion, onCheckedChange = model::updateReduceMotion)
    }
    SettingsRow(Icons.Filled.Notifications, "Notifications", "Allow event reminder prompts") {
        Button(onClick = requestNotifications) { Text("Allow") }
    }
    LinkRow(Icons.Filled.Language, "Website", Links.website)
    LinkRow(Icons.Filled.CalendarMonth, "2026 Calendar PDF", Links.calendarPdf)
    LinkRow(Icons.Filled.Refresh, "Refresh Events", "") { model.refreshCalendar(manual = true) }
    Text("Android fork 1.0 • ${model.events.size} events loaded", color = Color(0xFF506458))
    OutlinedButton(onClick = { context.openAppSettings() }, modifier = Modifier.fillMaxWidth()) {
        Icon(Icons.Filled.Settings, null)
        Spacer(Modifier.width(8.dp))
        Text("Open Android App Settings")
    }
}

@Composable
private fun ClubsPanel() {
    LinkRow(Icons.Filled.Groups, "Vanderbilt Cup Races Car Club Directory", Links.vanderbiltCarClubs)
    LinkRow(Icons.Filled.Language, "Long Island Car Club Council", Links.website)
    InfoCard(Icons.Filled.Groups, "Club Directory", "Use these references to find Long Island clubs, marque groups, councils, and organizers.")
}

@Composable
private fun AdvocacyPanel() {
    val links = listOf(
        Triple(Icons.Filled.Article, "Automotive Industry Data", Links.blsAuto),
        Triple(Icons.Filled.LocalGasStation, "Fuel Economy Rules", Links.cafe),
        Triple(Icons.Filled.LocalGasStation, "Gas Savings", Links.gasSavings),
        Triple(Icons.Filled.Build, "Right to Repair", Links.rightToRepair),
        Triple(Icons.Filled.Article, "NY Insurance Law 2610", Links.insuranceLaw),
        Triple(Icons.Filled.DirectionsCar, "Long Island Drag Strip Coverage", Links.dragStrip),
        Triple(Icons.Filled.Map, "NY Traffic Laws", Links.trafficLaws)
    )
    links.forEach { LinkRow(it.first, it.second, it.third) }
}

@Composable
private fun OffersPanel() {
    val context = LocalContext.current
    Deals.all.forEach { deal ->
        SettingsRow(deal.icon, deal.title, if (deal.isReferral) "Referral • ${deal.detail}" else deal.detail) {
            IconButton(onClick = { context.openUrl(deal.url) }) {
                Icon(Icons.Filled.Launch, contentDescription = "Open ${deal.title}")
            }
        }
    }
    Text(
        "We may earn a reward if you use links marked Referral. ${Deals.AMAZON_DISCLOSURE} Offer terms, prices, and availability can change on the partner sites.",
        color = Color(0xFF506458)
    )
}

@Composable
private fun EventRow(event: CarEvent, isFavorite: Boolean, onFavorite: () -> Unit, onOpen: () -> Unit) {
    ElevatedCard(
        modifier = Modifier
            .fillMaxWidth()
            .clickable(onClick = onOpen),
        shape = RoundedCornerShape(8.dp),
        colors = CardDefaults.elevatedCardColors(containerColor = Paper)
    ) {
        Row(Modifier.padding(12.dp), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Box(
                Modifier
                    .size(78.dp)
                    .clip(RoundedCornerShape(6.dp))
                    .background(RacingGreen),
                contentAlignment = Alignment.Center
            ) {
                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                    Text(event.startsAt.month.name.take(3), color = ChromeGold, fontWeight = FontWeight.Bold)
                    Text(event.startsAt.dayOfMonth.toString(), color = PlateCream, style = MaterialTheme.typography.headlineMedium)
                }
            }
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text(event.title, style = MaterialTheme.typography.titleLarge, maxLines = 2, overflow = TextOverflow.Ellipsis)
                Text("${event.venue} • ${event.city}", color = Color(0xFF506458), maxLines = 1, overflow = TextOverflow.Ellipsis)
                Text(event.dateText, color = RacingGreen, fontWeight = FontWeight.SemiBold)
            }
            IconButton(onClick = onFavorite) {
                Icon(if (isFavorite) Icons.Filled.Favorite else Icons.Filled.FavoriteBorder, contentDescription = null, tint = if (isFavorite) Color(0xFF9E1B32) else RacingGreen)
            }
        }
    }
}

@Composable
private fun EventDetailDialog(event: CarEvent, isFavorite: Boolean, onDismiss: () -> Unit, onFavorite: () -> Unit) {
    val context = LocalContext.current
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text(event.title) },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Text(event.dateText)
                Text(event.fullAddress)
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    AssistChip(onClick = {}, label = { Text(event.type.label) })
                    if (event.hasVendors) AssistChip(onClick = {}, label = { Text("Vendors") })
                    if (event.entryFee.isNotBlank()) AssistChip(onClick = {}, label = { Text(event.entryFee) })
                    if (event.showCarFee.isNotBlank()) AssistChip(onClick = {}, label = { Text(event.showCarFee) })
                }
                if (event.rainDate != null) Text("Rain date: ${event.rainDate.format(shortDate)}")
                if (event.contactPhone.isNotBlank()) Text("Contact: ${event.contactPhone}")
                if (event.notes.isNotBlank()) Text(event.notes)
                Divider()
                Text("Source: ${event.source}", color = Color(0xFF506458))
            }
        },
        confirmButton = {
            Button(onClick = { context.addToCalendar(event) }) {
                Icon(Icons.Filled.CalendarMonth, null)
                Spacer(Modifier.width(6.dp))
                Text("Calendar")
            }
        },
        dismissButton = {
            Row {
                IconButton(onClick = onFavorite) {
                    Icon(if (isFavorite) Icons.Filled.Favorite else Icons.Filled.FavoriteBorder, null)
                }
                IconButton(onClick = { context.openMaps(event.fullAddress) }) {
                    Icon(Icons.Filled.Map, null)
                }
                IconButton(onClick = { context.share(event.shareText()) }) {
                    Icon(Icons.Filled.Share, null)
                }
                IconButton(onClick = { context.openUrl(event.websiteUrl) }) {
                    Icon(Icons.Filled.Launch, null)
                }
            }
        }
    )
}

@Composable
private fun MetricChip(label: String, value: String) {
    Surface(color = RacingGreen, contentColor = PlateCream, shape = RoundedCornerShape(100.dp)) {
        Text("$label: $value", modifier = Modifier.padding(horizontal = 12.dp, vertical = 8.dp), fontWeight = FontWeight.Bold)
    }
}

@Composable
private fun InfoCard(icon: ImageVector, title: String, body: String) {
    Card(shape = RoundedCornerShape(8.dp), colors = CardDefaults.cardColors(containerColor = Color(0xFFFFFBEB))) {
        Row(Modifier.padding(16.dp), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Icon(icon, null, tint = RacingGreen)
            Column {
                Text(title, style = MaterialTheme.typography.titleLarge)
                Text(body, color = Color(0xFF506458))
            }
        }
    }
}

@Composable
private fun SettingsRow(icon: ImageVector, title: String, detail: String, trailing: @Composable () -> Unit) {
    ElevatedCard(shape = RoundedCornerShape(8.dp), colors = CardDefaults.elevatedCardColors(containerColor = Paper)) {
        Row(Modifier.padding(14.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Icon(icon, null, tint = RacingGreen)
            Column(Modifier.weight(1f)) {
                Text(title, style = MaterialTheme.typography.titleLarge)
                Text(detail, color = Color(0xFF506458))
            }
            trailing()
        }
    }
}

@Composable
private fun LinkRow(icon: ImageVector, title: String, url: String, customAction: (() -> Unit)? = null) {
    val context = LocalContext.current
    SettingsRow(icon, title, if (url.isBlank()) "Tap to run" else url) {
        IconButton(onClick = customAction ?: { context.openUrl(url) }) {
            Icon(Icons.Filled.Launch, contentDescription = "Open")
        }
    }
}

@Composable
private fun ProfileField(label: String, value: String, onChange: (String) -> Unit) {
    OutlinedTextField(
        value = value,
        onValueChange = onChange,
        label = { Text(label) },
        modifier = Modifier.fillMaxWidth(),
        keyboardOptions = KeyboardOptions(capitalization = KeyboardCapitalization.Words)
    )
}

@Composable
private fun ProfileLine(label: String, value: String) {
    if (value.isNotBlank()) {
        Text("$label: $value")
    }
}

private val shortDate = DateTimeFormatter.ofPattern("MMM d", Locale.US)
private val dateOnly = DateTimeFormatter.ofPattern("EEE, MMM d", Locale.US)
private val longDate = DateTimeFormatter.ofPattern("EEE, MMM d • h:mm a", Locale.US)

private fun CarEvent.shareText(): String = buildString {
    append(title).append("\n")
    append(dateText).append("\n")
    append(fullAddress)
    if (websiteUrl.isNotBlank()) append("\n").append(websiteUrl)
}

private fun Context.openUrl(url: String) {
    if (url.isBlank()) return
    runCatching { startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url))) }
        .onFailure { Toast.makeText(this, "No app can open that link", Toast.LENGTH_SHORT).show() }
}

private fun Context.openMaps(address: String) {
    openUrl("geo:0,0?q=${Uri.encode(address)}")
}

private fun Context.share(text: String) {
    val intent = Intent(Intent.ACTION_SEND).apply {
        type = "text/plain"
        putExtra(Intent.EXTRA_TEXT, text)
    }
    startActivity(Intent.createChooser(intent, "Share event"))
}

private fun Context.addToCalendar(event: CarEvent) {
    // All-day calendar entries are expressed in UTC.
    val zone: ZoneId = if (event.hasStartTime) ZoneId.of("America/New_York") else ZoneOffset.UTC
    val endsAt = if (event.hasStartTime) event.startsAt.plusHours(2) else event.startsAt.plusDays(1)
    val start = event.startsAt.atZone(zone).toInstant().toEpochMilli()
    val end = endsAt.atZone(zone).toInstant().toEpochMilli()
    val intent = Intent(Intent.ACTION_INSERT).apply {
        data = CalendarContract.Events.CONTENT_URI
        putExtra(CalendarContract.Events.TITLE, event.title)
        putExtra(CalendarContract.Events.EVENT_LOCATION, event.fullAddress)
        putExtra(CalendarContract.EXTRA_EVENT_BEGIN_TIME, start)
        putExtra(CalendarContract.EXTRA_EVENT_END_TIME, end)
        putExtra(CalendarContract.EXTRA_EVENT_ALL_DAY, !event.hasStartTime)
        putExtra(CalendarContract.Events.DESCRIPTION, event.shareText())
    }
    try {
        startActivity(intent)
    } catch (_: ActivityNotFoundException) {
        Toast.makeText(this, "No calendar app found", Toast.LENGTH_SHORT).show()
    }
}

private fun Context.openAppSettings() {
    runCatching {
        startActivity(
            Intent(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                data = Uri.parse("package:$packageName")
            }
        )
    }
}

private fun qrBitmap(payload: String, size: Int): Bitmap {
    val matrix: BitMatrix = MultiFormatWriter().encode(payload, BarcodeFormat.QR_CODE, size, size)
    val bitmap = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
    for (x in 0 until size) {
        for (y in 0 until size) {
            bitmap.setPixel(x, y, if (matrix[x, y]) android.graphics.Color.BLACK else android.graphics.Color.WHITE)
        }
    }
    return bitmap
}

internal object GoogleCalendarClient {
    suspend fun fetch(): List<CarEvent> = withContext(Dispatchers.IO) {
        val connection = URL(Links.calendarFeed).openConnection() as HttpURLConnection
        connection.connectTimeout = 12_000
        connection.readTimeout = 12_000
        connection.requestMethod = "GET"
        connection.inputStream.use { stream ->
            parseIcs(BufferedReader(InputStreamReader(stream)).readText())
        }
    }

    internal fun parseIcs(text: String): List<CarEvent> {
        val unfolded = text.replace(Regex("\\r?\\n[ \\t]"), "")
        val blocks = Regex("BEGIN:VEVENT(.*?)END:VEVENT", RegexOption.DOT_MATCHES_ALL).findAll(unfolded)
        return blocks.mapNotNull { match ->
            val fields = match.groupValues[1].lineSequence()
                .mapNotNull { line ->
                    val idx = line.indexOf(':')
                    if (idx < 0) null else line.substring(0, idx).substringBefore(';').takeIf { it.isNotBlank() }?.let { it to line.substring(idx + 1) }
                }
                .toMap()
            val title = fields["SUMMARY"]?.cleanIcs() ?: return@mapNotNull null
            val startRaw = fields["DTSTART"] ?: return@mapNotNull null
            val startsAt = parseIcsDate(startRaw) ?: return@mapNotNull null
            val location = fields["LOCATION"]?.cleanIcs().orEmpty()
            val parts = location.split(",").map { it.trim() }.filter { it.isNotBlank() }
            val city = parts.getOrNull(parts.lastIndex - 1) ?: parts.lastOrNull() ?: "Long Island"
            val description = fields["DESCRIPTION"]?.cleanIcs().orEmpty()
            CarEvent(
                id = UUID.nameUUIDFromBytes("${title}|${startsAt}|${location}".toByteArray()).toString(),
                type = eventType(description, title),
                title = title,
                venue = parts.firstOrNull().orEmpty().ifBlank { "Long Island Car Show Event" },
                city = city,
                address = location,
                startsAt = startsAt,
                notes = description,
                websiteUrl = fields["URL"]?.cleanIcs().orEmpty().ifBlank { Links.calendarEmbed },
                source = "Google Calendar"
            )
        }.toList()
    }

    /** The calendar's `Type:` line decides; the title is only a fallback, since "Swap Meet" isn't a cruise night. */
    private fun eventType(description: String, title: String): EventType {
        val declared = Regex("^Type:\\s*(.+)$", setOf(RegexOption.MULTILINE, RegexOption.IGNORE_CASE))
            .find(description)?.groupValues?.get(1).orEmpty()
        return when {
            declared.contains("cruise", true) -> EventType.CruiseNight
            declared.contains("car show", true) -> EventType.CarShow
            listOf("cruise", "meet", "coffee").any { title.contains(it, true) } -> EventType.CruiseNight
            else -> EventType.CarShow
        }
    }

    private fun parseIcsDate(raw: String): LocalDateTime? {
        val value = raw.substringAfter(':', raw).trim()
        return runCatching {
            when {
                value.length == 8 -> LocalDate.parse(value, DateTimeFormatter.BASIC_ISO_DATE).atStartOfDay()
                value.endsWith("Z") -> LocalDateTime.parse(value.removeSuffix("Z"), DateTimeFormatter.ofPattern("yyyyMMdd'T'HHmmss"))
                    .atOffset(ZoneOffset.UTC)
                    .atZoneSameInstant(ZoneId.of("America/New_York"))
                    .toLocalDateTime()
                else -> LocalDateTime.parse(value, DateTimeFormatter.ofPattern("yyyyMMdd'T'HHmmss"))
            }
        }.getOrNull()
    }

    private fun String.cleanIcs(): String = replace("\\,", ",")
        .replace("\\n", "\n")
        .replace("\\;", ";")
        .trim()
}

private object SampleEvents {
    private fun event(
        month: Int,
        day: Int,
        type: EventType,
        title: String,
        venue: String,
        city: String,
        state: String = "NY",
        address: String = "",
        hour: Int = 10,
        minute: Int = 0,
        rainMonth: Int? = null,
        rainDay: Int? = null,
        phone: String = "",
        entryFee: String = "",
        showCarFee: String = "",
        vendors: Boolean = false,
        notes: String = "",
        source: String = "2026 LI Car Club Council Calendar"
    ) = CarEvent(
        id = UUID.nameUUIDFromBytes("$title|2026-$month-$day|$city".toByteArray()).toString(),
        type = type,
        title = title,
        venue = venue,
        city = city,
        state = state,
        address = address,
        startsAt = LocalDateTime.of(2026, month, day, hour, minute),
        rainDate = if (rainMonth != null && rainDay != null) LocalDate.of(2026, rainMonth, rainDay) else null,
        contactPhone = phone,
        entryFee = entryFee,
        showCarFee = showCarFee,
        hasVendors = vendors,
        notes = notes,
        source = source
    )

    val events = listOf(
        event(4, 11, EventType.CruiseNight, "Poker Run/Car Cruise by Empire Galaxies", "Old Bethpage to North Fork", "Old Bethpage", phone = "5168609309", notes = "Open to all automotive enthusiasts. Optional lunch at end of run."),
        event(4, 11, EventType.CarShow, "Cadillac LaSalle Car Show", "Vanderbilt Museum & Planetarium", "Centerport", rainMonth = 4, rainDay = 12, phone = "9176996693", entryFee = "$20 admission", vendors = true, notes = "Open to all cars. Trophies, food truck, vendors."),
        event(4, 19, EventType.CarShow, "Yaphank Garage Open House", "Yaphank Garage", "Yaphank", hour = 10, phone = "6315536975", notes = "10am-2pm. SCPD vehicle display and more."),
        event(4, 26, EventType.CarShow, "TOBAY Beach Car Show", "TOBAY Beach", "Massapequa", rainMonth = 5, rainDay = 2, phone = "5167974121", notes = "Go to CARSHOWLI.com for details."),
        event(5, 2, EventType.CarShow, "Hofstra Motorsports Engineering Club Spring Car Show", "Hofstra University East Gate parking lot", "Hempstead", phone = "5162341304", showCarFee = "$15", notes = "Open to all cars and trucks. Trophies for multiple categories."),
        event(5, 16, EventType.CarShow, "East Williston Fire Department Car Show", "East Williston Fire Department", "East Williston", hour = 11, phone = "5162685500", notes = "11am-3pm. Judged or display."),
        event(5, 17, EventType.CarShow, "Long Island Charity Car Show", "Smith Haven Mall", "Lake Grove", hour = 9, rainMonth = 5, rainDay = 31, phone = "6315536975", notes = "9am-2pm."),
        event(5, 24, EventType.CarShow, "Buick & Opel Car Show by LI Buick Club", "Wantagh Train Station", "Wantagh", rainMonth = 5, rainDay = 31, phone = "5166064620", notes = "Proceeds go to Tunnel to Towers and Island Harvest."),
        event(6, 7, EventType.CarShow, "60th Annual Car Show by GNYR Greater NY", "Old Westbury Gardens", "Westbury", rainMonth = 6, rainDay = 14, phone = "6318757733", notes = "Judging and awards. Kid friendly."),
        event(6, 13, EventType.CarShow, "Collector Car Show at NYS Veterans Home", "New York State Veterans Home", "Stony Brook", address = "100 Patriots Road", hour = 9, minute = 30, phone = "6314955546", entryFee = "No entry fee", notes = "Hosted by the Veterans Home and Vanderbilt Cup Region AACA."),
        event(6, 14, EventType.CarShow, "Blue Angel Car Show for Suicide Prevention", "Nassau Community College", "Garden City", rainMonth = 6, rainDay = 21, phone = "5163533116", vendors = true, notes = "Food trucks, live music, raffles and vendors."),
        event(6, 28, EventType.CarShow, "Morgan Park Waterfront Car Show by Gold Coast Cruisers", "Morgan Park", "Glen Cove", rainMonth = 9, rainDay = 13, phone = "5165810129", vendors = true, notes = "Open to all cars. Benefitting St. Jude's."),
        event(7, 10, EventType.CruiseNight, "National Collector Car Appreciation Day Cruise to the Beach", "TOBAY Beach", "Massapequa", phone = "5168609309", notes = "Classic cars meet at TOBAY Beach from Nassau and Suffolk staging points."),
        event(7, 15, EventType.CruiseNight, "Cars and Kids Family Cruise Night", "St. Elizabeth's Church", "Melville", rainMonth = 7, rainDay = 16, phone = "5166509095", notes = "Music, raffles, food and awards."),
        event(8, 1, EventType.CarShow, "Car Show benefitting Guide Dog Foundation", "Comsewogue High School", "Port Jefferson Station", phone = "5515794122", vendors = true, notes = "Music, food, vendors and guide dogs."),
        event(8, 8, EventType.CarShow, "Museum of American Armor Car Show", "Museum of American Armor", "Old Bethpage", rainMonth = 8, rainDay = 9, phone = "5168609309", notes = "Cars, music, food, trophies and American military history."),
        event(8, 16, EventType.CarShow, "Big Rig & Antique Truck Show by ATHS", "37-18 Sound Ave", "Riverhead", phone = "6462085442", entryFee = "Free admission", notes = "Featuring military vehicles and classic cars."),
        event(8, 23, EventType.CarShow, "Pontiac Only Car Show by Pontiac & GTO Club", "Coliseum Kitchen", "Plainview", rainMonth = 8, rainDay = 30, phone = "9172087864", notes = "Food, raffles and family fun."),
        event(9, 12, EventType.CarShow, "Cars Against Cancer Car Show by LI Metro Packards", "Tanner Park", "Copiague", rainMonth = 9, rainDay = 19, phone = "6319260138", notes = "For antique, classic, custom, muscle and special interest vehicles."),
        event(9, 13, EventType.CarShow, "Volkswagen Car Show by LIVWC", "Riverhead Bay Motors", "Riverhead", rainMonth = 9, rainDay = 20, phone = "5167618950", vendors = true, notes = "23rd annual show. Open to all Volkswagens."),
        event(9, 20, EventType.CruiseNight, "Car Gathering and Wing Night", "Miller's Ale House", "Commack", hour = 12, rainMonth = 9, rainDay = 27, phone = "6313574313", notes = "Noon to 4pm."),
        event(9, 27, EventType.CarShow, "Autism Fundraiser Car Show by Centurion Cruisers", "Commack", "Commack", phone = "5166509095", vendors = true, notes = "Awards, music and food vendors. Open to cars, trucks and motorcycles."),
        event(10, 4, EventType.CarShow, "Thunderbirds of NY Car Show for all Fords", "Kings Park", "Kings Park", rainMonth = 10, rainDay = 10, phone = "5165260925", notes = "Food, music, trophies and raffles."),
        event(10, 11, EventType.CarShow, "Vintage Wings & Wheels Car and Plane Show", "Bayport Aerodrome", "Bayport", phone = "5163814408"),
        event(11, 8, EventType.CarShow, "Car Show Benefitting Operation Enduring Care", "Walt Whitman High School", "Huntington Station", phone = "5166509095", notes = "Hosted by Centurion Cruisers Car Club and American Legion Post 1244."),
        event(11, 21, EventType.CruiseNight, "Poker Run/Car Cruise by Empire Galaxies", "Old Bethpage to North Fork", "Old Bethpage", phone = "5168609309", notes = "Open to all automotive enthusiasts."),
        event(5, 17, EventType.CarShow, "The Drive for Dana Foundation Car & Truck Show", "Lake Grove", "Lake Grove", source = "Vanderbilt Cup Races Events", notes = "Regional listing imported from the iOS app source."),
        event(4, 18, EventType.CarShow, "Drive Electric Earth Day & Arbor Day Event", "Penfield Community Center", "Penfield", hour = 9, minute = 30, source = "TOCNYS Events", notes = "EV demonstrations and education."),
        event(5, 2, EventType.CarShow, "TOCNYS Finger Lakes EV Event", "Victor Municipal Park", "Victor", hour = 10, source = "TOCNYS Events", notes = "Electric vehicle community event."),
        event(7, 22, EventType.CruiseNight, "TOCNYS Summer Cruise Night", "Long Island", "Long Island", hour = 14, source = "TOCNYS Events", notes = "EV and car community cruise night.")
    ).sortedBy { it.startsAt }
}
