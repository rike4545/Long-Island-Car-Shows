//
//  LongIslandCarShowTests.swift
//  LongIslandCarShowTests
//
//  Created by Bryan on 3/27/26.
//

import Foundation
import Testing
@testable import LongIslandCarShow

struct LongIslandCarShowTests {

    @Test func klaire10AffiliateLinkExcludesPaidSearchClickIDs() throws {
        #expect(AppLinks.comfrtDiscount.absoluteString == "https://comfrt.com/KLAIRE10")

        let dirtyURL = AppLinks.affiliateURL("https://comfrt.com/KLAIRE10?code=KLAIRE10&gclid=google-click&MSCLKID=bing-click&gbraid=google-click")
        let queryNames = Set(URLComponents(url: dirtyURL, resolvingAgainstBaseURL: false)?.queryItems?.map { $0.name.lowercased() } ?? [])

        #expect(dirtyURL.absoluteString == "https://comfrt.com/KLAIRE10?code=KLAIRE10")
        #expect(queryNames.isDisjoint(with: AppLinks.paidSearchClickIDParameters))
    }

}

// MARK: — Deals

@MainActor
struct DealTests {

    @Test func listsShorterThanOneIntervalShowNoDeals() {
        #expect(DealPlacement.deals(after: Array(1...7), from: ["a", "b"], day: 0).isEmpty)
        #expect(DealPlacement.deals(after: [Int](), from: ["a", "b"], day: 0).isEmpty)
    }

    @Test func dealsFollowEveryEighthEvent() {
        let placed = DealPlacement.deals(after: Array(1...23), from: ["a", "b", "c"], day: 0)
        #expect(placed == [8: "a", 16: "b"])
    }

    @Test func eachDealAppearsAtMostOnce() {
        let placed = DealPlacement.deals(after: Array(1...100), from: ["a", "b"], day: 0)
        #expect(placed == [8: "a", 16: "b"])
    }

    @Test func topDealRotatesDaily() {
        let topDeals = (0..<4).map { day in
            DealPlacement.deals(after: Array(1...8), from: ["a", "b", "c"], day: day)[8]
        }
        #expect(topDeals == ["a", "b", "c", "a"])
    }

    @Test func noDealsToShowIsSafe() {
        #expect(DealPlacement.deals(after: Array(1...8), from: [String](), day: 3).isEmpty)
    }

    @Test func offersHaveUniqueIDsAndOnlyPaidOnesJoinTheEventsList() {
        #expect(Set(PartnerOffer.all.map(\.id)).count == PartnerOffer.all.count)
        #expect(!PartnerOffer.eventsList.contains { $0.id == "gasbuddy" })
        #expect(PartnerOffer.eventsList.contains { $0.id == "comfrt" })
        #expect(PartnerOffer.all.first { $0.id == "amazon" }?.disclosure == PartnerOffer.amazonDisclosure)
    }
}

// MARK: — Calendar intake

/// Fixtures below are copied verbatim from the public Long Island Car Show calendar
/// feed, including its line folding, so the parser is exercised against the exact
/// bytes it sees in production.
struct CalendarIntakeTests {

    private func parseOne(_ vevent: String) throws -> Event {
        let ics = """
        BEGIN:VCALENDAR\r
        VERSION:2.0\r
        \(vevent)\r
        END:VCALENDAR\r
        """
        let events = GoogleCalendarParser.parseEvents(from: Data(ics.utf8))
        return try #require(events.first)
    }

    // MARK: Structured description metadata

    @Test func promotesDescriptionMetadataIntoEventFields() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260909T040000Z\r
        UID:9e7189d4-b857-568e-9460-a4117798242c@drive4dana.local\r
        DESCRIPTION:Type: Car Show\\nVenue: St. Albans Veterans Home\\nLocation: St. \r
         Albans\\, NY\\nRain date: Friday\\, September 11\\, 2026\\nContact phone: 917837\r
         5383\\nEntry fee: $10 admission\\nShow car fee: $15\\nVendors: Yes\\nWebsite/so\r
         urce: https://www.longislandcarclubs.org/\\n\\nOpen to all collector cars.\r
        LOCATION:St. Albans Veterans Home\\, St. Albans\\, NY\r
        SUMMARY:Car Show for Veterans by VCCA\r
        END:VEVENT
        """)

        #expect(event.title == "Car Show for Veterans by VCCA")
        #expect(event.type == .carShow)
        #expect(event.venue == "St. Albans Veterans Home")
        #expect(event.city == "St. Albans")
        #expect(event.state == "NY")
        #expect(event.contactPhone == "9178375383")
        #expect(event.entryFee == "$10 admission")
        #expect(event.showCarFee == "$15")
        #expect(event.hasVendors)
        #expect(event.websiteURL == "https://www.longislandcarclubs.org/")

        let rainDate = try #require(event.rainDate)
        var eastern = Calendar(identifier: .gregorian)
        eastern.timeZone = try #require(TimeZone(identifier: "America/New_York"))
        #expect(eastern.dateComponents([.year, .month, .day], from: rainDate) ==
                DateComponents(year: 2026, month: 9, day: 11))
    }

    @Test func notesKeepFreeTextAndDropPromotedMetadata() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260808T040000Z\r
        DESCRIPTION:Type: Car Show\\nVenue: Museum of American Armor\\nLocation: Old \r
         Bethpage\\, NY\\nHours: 8 AM to 4 PM\\nJudging: Trophies in 12 classes\\n\\nOp\r
         en to all. Cars\\, music\\, food.\r
        LOCATION:Museum of American Armor\\, Old Bethpage\\, NY\r
        SUMMARY:Museum of American Armor Car Show\r
        END:VEVENT
        """)

        // "Hours" is promoted to a field; "Judging" has no field, so it stays in notes.
        #expect(event.hours == "8 AM to 4 PM")
        #expect(event.notes == "Judging: Trophies in 12 classes\n\nOpen to all. Cars, music, food.")
        #expect(!event.notes.contains("Type:"))
        #expect(!event.notes.contains("Venue:"))
        #expect(!event.notes.contains("Location:"))
        #expect(!event.notes.contains("Hours:"))
    }

    @Test func hoursDisplayIsNilWhenTheCalendarStatesNone() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260808T040000Z\r
        DESCRIPTION:Type: Car Show\\nVenue: Bald Hill\\nLocation: Farmingville\\, NY\r
        LOCATION:Bald Hill\\, Farmingville\\, NY\r
        SUMMARY:Swap Meet\r
        END:VEVENT
        """)

        #expect(event.hours == nil)
        #expect(event.hoursDisplay == nil)
    }

    /// `hours` was added after the app shipped. Events cached by an earlier build
    /// have no such key, and a non-optional field would fail to decode and blank the
    /// directory on upgrade until a network refresh landed.
    @Test func eventsCachedBeforeHoursExistedStillDecode() throws {
        let legacyJSON = """
        {"id":"E621E1F8-C36C-495A-93FC-0C247A3E6E5F","type":"Car Show","title":"Legacy Show",
         "date":768000000,"venue":"Bald Hill","address":"","city":"Farmingville","state":"NY",
         "zip":"","contactName":"","contactEmail":"","contactPhone":"","websiteURL":"",
         "entryFee":"","showCarFee":"","hasVendors":false,"notes":"","weatherSummary":""}
        """
        let decoded = try JSONDecoder().decode(Event.self, from: Data(legacyJSON.utf8))

        #expect(decoded.title == "Legacy Show")
        #expect(decoded.hours == nil)
    }

    // MARK: Event type

    /// 11 of the 162 events on the live calendar are hosted by clubs with "Cruisers"
    /// in the name. Guessing from keywords alone files every one of them as a cruise
    /// night; the `Type:` line states the answer outright.
    @Test func declaredTypeWinsOverClubNameKeywords() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260801T040000Z\r
        DESCRIPTION:Type: Car Show\\nVenue: Comsewogue High School\\nLocation: Port J\r
         efferson Station\\, NY\r
        LOCATION:Comsewogue High School\\, Port Jefferson Station\\, NY\r
        SUMMARY:Car Show benefitting Guide Dog Foundation by Centurion Cruiser Car C\r
         lub\r
        END:VEVENT
        """)

        #expect(event.type == .carShow)
    }

    @Test func inferredTypeFallsBackToTitleWhenUndeclared() throws {
        let cruise = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260715T230000Z\r
        DESCRIPTION:Weekly meet-up in the north lot.\r
        LOCATION:Melville\\, NY\r
        SUMMARY:Cars and Kids Family Cruise Night\r
        END:VEVENT
        """)
        #expect(cruise.type == .cruiseNight)

        let show = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260715T230000Z\r
        DESCRIPTION:Hosted by the Gold Coast Cruisers.\r
        LOCATION:Glen Cove\\, NY\r
        SUMMARY:Morgan Park Waterfront Car Show\r
        END:VEVENT
        """)
        #expect(show.type == .carShow)
    }

    // MARK: Location

    /// Positional comma-splitting put the street into `city` and the city into
    /// `state` for every listing carrying a street address — 12 on the live calendar.
    @Test func streetAddressDoesNotScrambleCityAndState() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260913T040000Z\r
        DESCRIPTION:Type: Car Show\\nVenue: Flowerfield Fairground\\nLocation: Parksi\r
         de Dr\\, St James\\, NY 11780\r
        LOCATION:Flowerfield Fairground\\, Parkside Dr\\, St James\\, NY 11780\r
        SUMMARY:Long Island Cars Car Show & Swap Meet\r
        END:VEVENT
        """)

        #expect(event.venue == "Flowerfield Fairground")
        #expect(event.address == "Parkside Dr")
        #expect(event.city == "St James")
        #expect(event.state == "NY")
        #expect(event.zip == "11780")
        // State and ZIP are one postal field — this string goes to Maps and the geocoder.
        #expect(event.fullAddress == "Parkside Dr, St James, NY 11780")
    }

    /// `fullAddress` is what the geocoder receives. The old parser stuffed the whole
    /// LOCATION string into `address`, producing "Venue, Old Bethpage, NY, Old
    /// Bethpage, NY" — a string no geocoder resolves.
    @Test func fullAddressDoesNotRepeatCityAndState() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260808T040000Z\r
        DESCRIPTION:Type: Car Show\\nVenue: Museum of American Armor\\nLocation: Old \r
         Bethpage\\, NY\r
        LOCATION:Museum of American Armor\\, Old Bethpage\\, NY\r
        SUMMARY:Museum of American Armor Car Show\r
        END:VEVENT
        """)

        #expect(event.fullAddress == "Old Bethpage, NY")
    }

    @Test func placeParsingHandlesTheShapesTheCalendarUses() {
        #expect(ParsedPlace(location: "Calverton, NY") == place(city: "Calverton", state: "NY"))
        #expect(ParsedPlace(location: "100 Patriots Road, Stony Brook, NY") ==
                place(street: "100 Patriots Road", city: "Stony Brook", state: "NY"))
        #expect(ParsedPlace(location: "1 Ski Run Ln, Farmingville, NY 11738") ==
                place(street: "1 Ski Run Ln", city: "Farmingville", state: "NY", zip: "11738"))
        #expect(ParsedPlace(location: "County Fairgrounds, 77 Fairground Rd, Flanders, NY",
                            knownVenue: "County Fairgrounds") ==
                place(street: "77 Fairground Rd", city: "Flanders", state: "NY"))
        #expect(ParsedPlace(location: "Calverton area, Calverton, NY", knownVenue: "Calverton area") ==
                place(city: "Calverton", state: "NY"))
    }

    private func place(street: String = "", city: String = "", state: String = "", zip: String = "") -> ParsedPlace {
        var place = ParsedPlace()
        place.street = street
        place.city = city
        place.state = state
        place.zip = zip
        return place
    }

    // MARK: Vendors

    /// "No outside vendors" contains "vendor"; a substring search flips the pill on
    /// for shows that explicitly say they have none.
    @Test func vendorDetectionRespectsNegation() {
        #expect(!textMentionsVendors("No judging, no trophies, no outside vendors."))
        #expect(!textMentionsVendors("There are no vendors at this show."))
        #expect(textMentionsVendors("Music, raffles, food trucks and vendors."))
        #expect(!textMentionsVendors("Open to all cars. Trophies and music."))
    }

    @Test func declaredVendorLineOverridesFreeText() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260613T133000Z\r
        DESCRIPTION:Type: Car Show\\nVenue: NYS Veterans Home\\nLocation: Stony Brook\r
         \\, NY\\nVendors: No\\n\\nFree coffee and donuts plus entertainment.\r
        LOCATION:NYS Veterans Home\\, Stony Brook\\, NY\r
        SUMMARY:Collector Car Show at NYS Veterans Home\r
        END:VEVENT
        """)

        #expect(!event.hasVendors)
    }

    // MARK: Dates and status

    @Test func skipsCancelledEvents() {
        let ics = """
        BEGIN:VCALENDAR\r
        BEGIN:VEVENT\r
        DTSTART:20260808T040000Z\r
        STATUS:CANCELLED\r
        LOCATION:Old Bethpage\\, NY\r
        SUMMARY:Rained Out Car Show\r
        END:VEVENT\r
        END:VCALENDAR
        """
        #expect(GoogleCalendarParser.parseEvents(from: Data(ics.utf8)).isEmpty)
    }

    /// `VALUE=DATE-TIME` also contains the substring "VALUE=DATE"; treating it as
    /// all-day silently drags a timed event back to midnight.
    @Test func dateTimeValueIsNotTreatedAsAllDay() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART;VALUE=DATE-TIME;TZID=America/New_York:20260808T180000\r
        LOCATION:Old Bethpage\\, NY\r
        SUMMARY:Evening Cruise Night\r
        END:VEVENT
        """)

        var eastern = Calendar(identifier: .gregorian)
        eastern.timeZone = TimeZone(identifier: "America/New_York")!
        #expect(eastern.component(.hour, from: event.date) == 18)
    }

    @Test func allDayEventsParseInEasternTime() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART;VALUE=DATE:20260808\r
        LOCATION:Old Bethpage\\, NY\r
        SUMMARY:All Day Show\r
        END:VEVENT
        """)

        var eastern = Calendar(identifier: .gregorian)
        eastern.timeZone = TimeZone(identifier: "America/New_York")!
        #expect(eastern.dateComponents([.year, .month, .day], from: event.date) ==
                DateComponents(year: 2026, month: 8, day: 8))
    }

    @Test func escapedTextIsUnescapedExactlyOnce() throws {
        let event = try parseOne("""
        BEGIN:VEVENT\r
        DTSTART:20260808T040000Z\r
        DESCRIPTION:Cars\\, music\\; food.\\nSee you there.\r
        LOCATION:Bay Shore\\, NY\r
        SUMMARY:Show & Shine\\, Bay Shore\r
        END:VEVENT
        """)

        #expect(event.title == "Show & Shine, Bay Shore")
        #expect(event.notes == "Cars, music; food.\nSee you there.")
    }

    // MARK: Merging duplicates

    @Test func mergingFillsBlanksWithoutOverwritingKnownValues() {
        let calendar = makeEvent(contactPhone: "5551234567", entryFee: "")
        let curated = makeEvent(contactPhone: "5559999999", entryFee: "$20 admission")

        let merged = calendar.mergingMissingDetails(from: curated)

        #expect(merged.contactPhone == "5551234567")
        #expect(merged.entryFee == "$20 admission")
        #expect(merged.rainDate == curated.rainDate)
    }

    /// The calendar copy and the curated copy of one show disagree on venue wording,
    /// street address, ZIP and start hour. They must still collapse to one listing.
    @Test func sameShowFromTwoSourcesSharesASignature() {
        let fromCalendar = event(
            title: "Museum of American Armor Car Show by Empire Galaxie & Back in Time Clubs",
            hour: 0, venue: "Museum of American Armor", address: "1303 Round Swamp Rd",
            city: "Old Bethpage", zip: "11804"
        )
        let fromCurated = event(
            title: "Museum of American Armor Car Show by Empire Galaxie and Back In Time Clubs",
            hour: 9, venue: "Museum of American Armor Grounds", address: "",
            city: "Old Bethpage", zip: ""
        )

        #expect(EventDeduplication.signature(for: fromCalendar) ==
                EventDeduplication.signature(for: fromCurated))
    }

    @Test func distinctShowsKeepDistinctSignatures() {
        let base = event(title: "Cars and Coffee", hour: 9, venue: "Lot A", address: "", city: "Bethpage", zip: "")

        // Different town, same name and day.
        #expect(EventDeduplication.signature(for: base) !=
                EventDeduplication.signature(for: event(title: "Cars and Coffee", hour: 9, venue: "Lot A", address: "", city: "Riverhead", zip: "")))

        // Different show, same town and day.
        #expect(EventDeduplication.signature(for: base) !=
                EventDeduplication.signature(for: event(title: "Cruise to the Beach", hour: 9, venue: "Lot A", address: "", city: "Bethpage", zip: "")))

        // Different day, same show and town.
        #expect(EventDeduplication.signature(for: base) !=
                EventDeduplication.signature(for: event(title: "Cars and Coffee", hour: 9, venue: "Lot A", address: "", city: "Bethpage", zip: "", day: 9)))
    }

    private func event(
        title: String, hour: Int, venue: String, address: String,
        city: String, zip: String, day: Int = 8
    ) -> Event {
        var components = DateComponents(year: 2026, month: 8, day: day, hour: hour)
        components.timeZone = TimeZone(identifier: "America/New_York")
        return Event(
            id: UUID(), type: .carShow, title: title,
            date: Calendar(identifier: .gregorian).date(from: components)!,
            rainDate: nil, venue: venue, address: address, city: city, state: "NY", zip: zip,
            contactName: "", contactEmail: "", contactPhone: "", websiteURL: "",
            entryFee: "", showCarFee: "", hasVendors: false, notes: "",
            weatherSummary: "", weatherDetail: nil, latitude: nil, longitude: nil, photoURLs: nil
        )
    }

    private func makeEvent(contactPhone: String, entryFee: String) -> Event {
        Event(
            id: UUID(),
            type: .carShow,
            title: "Test Show",
            date: Date(timeIntervalSince1970: 1_786_000_000),
            rainDate: Date(timeIntervalSince1970: 1_786_600_000),
            venue: "Test Venue",
            address: "",
            city: "Bethpage",
            state: "NY",
            zip: "",
            contactName: "",
            contactEmail: "",
            contactPhone: contactPhone,
            websiteURL: "",
            entryFee: entryFee,
            showCarFee: "",
            hasVendors: false,
            notes: "",
            weatherSummary: "",
            weatherDetail: nil,
            latitude: nil,
            longitude: nil,
            photoURLs: nil
        )
    }
}
