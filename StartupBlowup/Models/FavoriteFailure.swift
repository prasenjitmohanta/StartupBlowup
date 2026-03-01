import SwiftUI
import SwiftData

@Model
final class FavoriteFailure {
    var companyName: String
    var reason: String
    var savedAt: Date

    init(companyName: String, reason: String) {
        self.companyName = companyName
        self.reason = reason
        self.savedAt = Date()
    }
}
