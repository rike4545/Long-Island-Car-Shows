---
name: inject-events
description: Parse Long Island car-show event info (pasted Facebook posts, flyer screenshots, or plain text) and inject it into the "Long Island Car Show" Google Calendar that the app reads live. Use when the user wants to add one or more car shows / cruise nights to the app, or says "inject events", "add this car show", or pastes an event post/flyer.
---

# Inject Events into the Long Island Car Show calendar

The app (`LongIslandCarShow/LongIslandCarShowApp.swift`) reads events live from a Google
Calendar ICS feed. Anything created on that calendar appears in the app on next refresh —
**no rebuild or App Store release needed.** This skill turns raw event info (most often a
pasted Facebook post from the "Long Island Car Shows 2026" group, or a flyer screenshot)
into properly-formatted calendar events, after de-duplicating against what's already there.

## The target calendar

- **Name:** `Long Island Car Show`
- **calendarId:** `0c02eba9f8799469b166fd08e01129e518f6e8076102da7b12f13ac3c2bb6399@group.calendar.google.com`
- **timeZone:** `America/New_York` (always use this for created events)
- Owner is the user, so the connected Google Calendar tool has write access.

> Why this works: the app parses the ICS feed at `AppLinks.googleCalendarFeed`. Its parser
> reads `SUMMARY` → title, `DTSTART` → date, and **promotes the `Key: value` block at the
> top of `DESCRIPTION` into real event fields** — `Type:`, `Venue:`, `Location:`,
> `Rain date:`, `Hours:`, `Contact phone:`, `Contact email:`, `Entry fee:`/`Admission:`,
> `Show car fee:`, `Vendors:` and `Website/source:`. Those lines are stripped from the
> notes shown in the app, so only your free text remains.
>
> This makes the header block the **authoritative** source, not a hint:
> - `Type:` decides Car Show vs Cruise Night outright. Always include it — keyword
>   guessing is only a fallback and misreads clubs named "…Cruisers" as cruise nights.
> - `Vendors:` must say `Yes` or `No`. Without it the app falls back to scanning your
>   free text.
> - Any key **not** in the list above (`Judging:`, `Features:`, `Source:`) stays visible
>   in the notes, which is fine — use those for anything that has no field of its own.

## Workflow

### 1. Get the source content
The user pastes Facebook post text, drops a flyer screenshot/image, or types details.
If they invoked the skill with nothing attached, ask them to paste the post or attach the
flyer. (Facebook groups cannot be scraped automatically — content must be supplied.)

### 2. Extract the fields
For **each** event found in the content, pull out:

| Field | Notes |
|---|---|
| `title` | Concise event name. Keep the organizer/club if it's part of the name. |
| `type` | `Car Show` or `Cruise Night`. Infer from wording (cruise/meet-up/cars & coffee → Cruise Night; show/judged/trophies → Car Show). |
| `date` | The event date. Resolve relative dates ("this Saturday") against today. Year is usually the current/upcoming season — confirm if ambiguous. |
| `startTime`/`hours` | Use stated hours if given (e.g. "8 AM–4 PM"). Put the range on the `Hours:` line — the app shows it beside the date. If no time is stated, make it an **all-day** event. |
| `rainDate` | Optional. |
| `venue` | The place name. |
| `city`, `state` | Default state `NY`. |
| `address` | Full street address if given. |
| `contactPhone` | Digits only. |
| `entryFee` / `admission`, `showCarFee` | Optional. |
| `hasVendors` | Yes if vendors/swap meet mentioned. |
| `websiteURL` | Source link if present; otherwise the Facebook post URL. |
| `notes` | The free-text description / extra details. |

If a required field (title or date) can't be determined, ask the user rather than guessing.

### 3. De-duplicate against the calendar
Before creating anything, call `list_events` on the target `calendarId` for a window of
**±2 days** around each parsed event's date. An event is a **duplicate** if another event
on the calendar has the same date and a clearly matching title **or** matching venue+city
(compare case-insensitively, ignore punctuation and "the/by/annual" filler). Skip
duplicates and report them — never create a second copy.

### 4. Preview and confirm
Show the user a compact table of the events you're about to create (title, date, venue,
city, type), and which ones you're skipping as duplicates. **Wait for explicit confirmation
before creating** — these become public on a calendar the app reads, so creation is a
publish action that needs a yes.

### 5. Create each confirmed event
Call `create_event` (tool `mcp__8a9f27c6-1fce-406c-b14a-340cb7795afe__create_event`) with:

- `calendarId`: the target calendar above
- `summary`: the title
- `timeZone`: `America/New_York`
- For timed events: `startTime`/`endTime` as full ISO 8601 in `-04:00`/`-05:00` offset.
  Default the end to start + 4 hours if no end is stated.
- For all-day events: set `allDay: true` and use the date at midnight for start, next day
  for end.
- `location`: `"<venue>, <city>, <state>"` (include street address if known).
- `description`: build using the **exact template below** (this is the format the app
  expects and the convention already used on the calendar). Omit lines whose value is empty.

```
Type: <Car Show | Cruise Night>
Venue: <venue>
Location: <city>, <state>
Rain date: <Weekday, Month D, YYYY>
Contact phone: <digits>
Admission: <fee text>
Hours: <hours text>
Vendors: <Yes | No>
Website/source: <url>

<free-text description / details>
```

### 6. Report
List each created event with its `htmlLink`, and note any skipped duplicates. Remind the
user the event will appear in the app on its next calendar refresh (the app refreshes on
launch and every ~15 minutes).

## Guardrails
- Never create duplicates — always run the de-dup check first.
- Never invent contact info, fees, or addresses. Leave a field out if it wasn't provided.
- Only inject Long Island / NY-area events unless the user says otherwise (the calendar
  occasionally includes regional trips like Carlisle PA or Watkins Glen — include those
  only if clearly relevant to the LI audience and stated in the source).
- Always confirm with a preview before writing to the calendar.
