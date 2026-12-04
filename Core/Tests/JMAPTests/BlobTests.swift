// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/

import Foundation
@testable import JMAP
import Testing

struct BlobTests {
    @Test func decoderInit() throws {
        let blob: Blob = try JSONDecoder().decode(Blob.self, from: data)
        #expect(blob.accountID == "u7a51e404")
        #expect(blob.blobID == "G4c5a8e2b8d6f0c1a3e5b7d9f")
        #expect(blob.type == "application/pdf")
        #expect(blob.size == 52_164)
    }
}

// swift-format-ignore
private let data: Data = """
{
    "accountId": "u7a51e404",
    "blobId": "G4c5a8e2b8d6f0c1a3e5b7d9f",
    "type": "application/pdf",
    "size": 52164
}
""".data(using: .utf8)!
