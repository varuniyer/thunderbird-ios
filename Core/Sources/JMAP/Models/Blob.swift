// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/

/// Binary data the server stored from an upload, part of [JMAP core.](https://jmap.io/spec/rfc8620/#section-6.1)
public struct Blob: Decodable, Sendable {
    public let accountID: String
    public let blobID: String
    public let type: String
    public let size: Int

    // MARK: Decodable
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Key> = try decoder.container(keyedBy: Key.self)
        accountID = try container.decode(String.self, forKey: .accountId)
        blobID = try container.decode(String.self, forKey: .blobId)
        type = try container.decode(String.self, forKey: .type)
        size = try container.decode(Int.self, forKey: .size)
    }

    private enum Key: CodingKey {
        case accountId, blobId, `type`, size
    }
}
