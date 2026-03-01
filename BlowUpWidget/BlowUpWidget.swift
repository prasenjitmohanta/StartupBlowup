import WidgetKit
import SwiftUI

// MARK: - Shared Data (duplicated from main app for widget)

struct WidgetFailure {
    let reason: String
    let companyName: String
    let advice: String
    let bgRed: Double
    let bgGreen: Double
    let bgBlue: Double
}

struct WidgetFailureData {
    static let failures: [WidgetFailure] = [
        WidgetFailure(reason: "No offense, but ... your startup was destined for failure", companyName: "Quibi", advice: "Validate your core assumption before scaling.", bgRed: 0.96, bgGreen: 0.72, bgBlue: 0.76),
        WidgetFailure(reason: "It was you vs tech giants", companyName: "Gowalla", advice: "Focus on what makes you unreplicable, not just different.", bgRed: 0.68, bgGreen: 0.85, bgBlue: 0.95),
        WidgetFailure(reason: "Your product was a solution looking for a problem", companyName: "Google Glass", advice: "Social acceptability matters as much as technical capability.", bgRed: 0.75, bgGreen: 0.92, bgBlue: 0.78),
        WidgetFailure(reason: "You built trust on a foundation of lies", companyName: "Theranos", advice: "Integrity isn't optional — it's the foundation.", bgRed: 0.95, bgGreen: 0.85, bgBlue: 0.65),
        WidgetFailure(reason: "Nobody wanted to rate their neighbors", companyName: "Peeple", advice: "Just because you CAN build it doesn't mean you SHOULD.", bgRed: 0.90, bgGreen: 0.75, bgBlue: 0.90),
        WidgetFailure(reason: "You burned cash faster than a rocket burns fuel", companyName: "Jawbone", advice: "Money doesn't solve product problems.", bgRed: 0.98, bgGreen: 0.80, bgBlue: 0.68),
        WidgetFailure(reason: "You ignored what users actually wanted", companyName: "Doppler Labs", advice: "Users prioritize reliability over novelty.", bgRed: 0.70, bgGreen: 0.82, bgBlue: 0.95),
        WidgetFailure(reason: "Your timing was catastrophically wrong", companyName: "Webvan", advice: "Start small, prove demand, then scale.", bgRed: 0.85, bgGreen: 0.92, bgBlue: 0.75),
        WidgetFailure(reason: "You couldn't figure out how to make money", companyName: "Vine", advice: "A massive user base means nothing without a business model.", bgRed: 0.92, bgGreen: 0.78, bgBlue: 0.88),
        WidgetFailure(reason: "Your ego was bigger than your product", companyName: "Juicero", advice: "Sometimes the simplest solution is the best one.", bgRed: 0.78, bgGreen: 0.88, bgBlue: 0.82),
        WidgetFailure(reason: "You underestimated the power of anonymity to destroy", companyName: "Yik Yak", advice: "Build moderation tools BEFORE you scale.", bgRed: 0.88, bgGreen: 0.82, bgBlue: 0.95),
        WidgetFailure(reason: "Your business model was mathematically impossible", companyName: "MoviePass", advice: "Make sure the math works before scaling.", bgRed: 0.95, bgGreen: 0.72, bgBlue: 0.72),
        WidgetFailure(reason: "You raised too much money too fast", companyName: "Color Labs", advice: "Stay lean until you know what you're building.", bgRed: 0.75, bgGreen: 0.85, bgBlue: 0.98),
        WidgetFailure(reason: "Even genius founders can build the wrong product", companyName: "Essential Phone", advice: "A famous founder doesn't guarantee product-market fit.", bgRed: 0.88, bgGreen: 0.75, bgBlue: 0.85),
    ]

    static var random: WidgetFailure {
        failures.randomElement()!
    }

    static func forDate(_ date: Date) -> WidgetFailure {
        let calendar = Calendar.current
        let dayOfYear = calendar.ordinality(of: .day, in: .year, for: date) ?? 0
        let index = dayOfYear % failures.count
        return failures[index]
    }
}

// MARK: - Timeline Provider

struct BlowUpProvider: TimelineProvider {
    func placeholder(in context: Context) -> BlowUpEntry {
        BlowUpEntry(date: Date(), failure: WidgetFailureData.random)
    }

    func getSnapshot(in context: Context, completion: @escaping (BlowUpEntry) -> Void) {
        let entry = BlowUpEntry(date: Date(), failure: WidgetFailureData.forDate(Date()))
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<BlowUpEntry>) -> Void) {
        // Update once per day at midnight
        let currentDate = Date()
        let entry = BlowUpEntry(date: currentDate, failure: WidgetFailureData.forDate(currentDate))

        let calendar = Calendar.current
        let tomorrow = calendar.startOfDay(for: calendar.date(byAdding: .day, value: 1, to: currentDate)!)

        let timeline = Timeline(entries: [entry], policy: .after(tomorrow))
        completion(timeline)
    }
}

// MARK: - Timeline Entry

struct BlowUpEntry: TimelineEntry {
    let date: Date
    let failure: WidgetFailure
}

// MARK: - Widget Views

struct BlowUpWidgetSmall: View {
    let entry: BlowUpEntry

    var body: some View {
        ZStack {
            Color(red: entry.failure.bgRed, green: entry.failure.bgGreen, blue: entry.failure.bgBlue)

            VStack(spacing: 8) {
                Text("💥")
                    .font(.system(size: 28))

                Text(entry.failure.companyName)
                    .font(.system(size: 16, weight: .heavy, design: .rounded))
                    .foregroundColor(.black)

                Text(entry.failure.advice)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(.black.opacity(0.7))
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
            }
            .padding(12)
        }
    }
}

struct BlowUpWidgetMedium: View {
    let entry: BlowUpEntry

    var body: some View {
        ZStack {
            Color(red: entry.failure.bgRed, green: entry.failure.bgGreen, blue: entry.failure.bgBlue)

            HStack(spacing: 16) {
                VStack {
                    Text("💥")
                        .font(.system(size: 40))
                    Text(entry.failure.companyName)
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundColor(.black)
                }
                .frame(width: 100)

                VStack(alignment: .leading, spacing: 6) {
                    Text(entry.failure.reason)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(.black)
                        .lineLimit(2)

                    Text(entry.failure.advice)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.black.opacity(0.6))
                        .lineLimit(3)

                    Spacer()

                    HStack {
                        Text("BLOW UP")
                            .font(.system(size: 9, weight: .black, design: .rounded))
                            .foregroundColor(.black.opacity(0.3))
                        Spacer()
                        Text("Daily Lesson")
                            .font(.system(size: 9, weight: .medium, design: .rounded))
                            .foregroundColor(.black.opacity(0.3))
                    }
                }
            }
            .padding(16)
        }
    }
}

// MARK: - Widget

struct BlowUpWidget: Widget {
    let kind = "BlowUpWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: BlowUpProvider()) { entry in
            if #available(iOS 17.0, *) {
                ZStack {
                    BlowUpWidgetMedium(entry: entry)
                }
                .containerBackground(.clear, for: .widget)
            } else {
                BlowUpWidgetMedium(entry: entry)
            }
        }
        .configurationDisplayName("Startup Blow Up")
        .description("Daily startup failure lesson to learn from")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Widget Bundle (for multiple widgets in future)

@main
struct BlowUpWidgetBundle: WidgetBundle {
    var body: some Widget {
        BlowUpWidget()
    }
}

// MARK: - Previews

#Preview("Small", as: .systemSmall) {
    BlowUpWidget()
} timeline: {
    BlowUpEntry(date: Date(), failure: WidgetFailureData.failures[0])
    BlowUpEntry(date: Date(), failure: WidgetFailureData.failures[3])
}

#Preview("Medium", as: .systemMedium) {
    BlowUpWidget()
} timeline: {
    BlowUpEntry(date: Date(), failure: WidgetFailureData.failures[1])
}
