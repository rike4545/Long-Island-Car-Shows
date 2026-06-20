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
