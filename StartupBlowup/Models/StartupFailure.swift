import SwiftUI

struct StartupFailure: Identifiable {
    let id = UUID()
    let reason: String
    let backgroundColor: Color
    let accentColor: Color
    let companyName: String
    let story: String
    let improvement: String
    let advice: String
}
