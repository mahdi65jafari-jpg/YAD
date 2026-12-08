import Foundation
import SwiftUI
import AlarmKit
import ActivityKit
import AVFoundation
import Observation

struct YADAlarm: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var hour: Int = 7
    var minute: Int = 39
    var title: String = "بیدارباش صبحگاهی"
    var enabled: Bool = true
    /// Calendar weekday values: Sunday = 1 ... Saturday = 7. Empty means one-time.
    var weekdays: [Int] = [1, 2, 3, 4, 5, 6, 7]
    var soundName: String = "default"
    var voiceMessage: String = "صبح بخیر! وقت بیدار شدنه."
}

struct YADAlarmMetadata: AlarmMetadata, Codable, Hashable {
    var title: String
    var voiceMessage: String
}

@MainActor
@Observable
final class AlarmStore {
    private(set) var alarms: [YADAlarm] = []
    private(set) var authorizationGranted = false
    var statusMessage: String?
    private let manager = AlarmManager.shared
    private let storageKey = "yad.alarm.items.v1"

    let soundOptions: [(id: String, title: String)] = [
        ("default", "صدای پیش‌فرض آیفون"),
        ("YADChime", "زنگ اختصاصی YAD"),
        ("YADVoice", "پیام صوتی فارسی")
    ]

    init() {
        load()
        authorizationGranted = manager.authorizationState == .authorized
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let saved = try? JSONDecoder().decode([YADAlarm].self, from: data) else {
            alarms = [YADAlarm()]
            persist()
            return
        }
        alarms = saved
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(alarms) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    func requestPermission() async -> Bool {
        do {
            let state = try await manager.requestAuthorization()
            authorizationGranted = state == .authorized
            if !authorizationGranted {
                statusMessage = "مجوز آلارم فعال نشد. از Settings آیفون، دسترسی YAD Alarm را فعال کنید."
            }
            return authorizationGranted
        } catch {
            statusMessage = "خطا در دریافت مجوز: \(error.localizedDescription)"
            return false
        }
    }

    func addAlarm() {
        alarms.append(YADAlarm(hour: 8, minute: 0, title: "آلارم جدید"))
        persist()
    }

    func update(_ alarm: YADAlarm) {
        guard let index = alarms.firstIndex(where: { $0.id == alarm.id }) else { return }
        alarms[index] = alarm
        persist()
    }

    func delete(_ alarm: YADAlarm) {
        if let id = UUID(uuidString: alarm.id.uuidString) {
            try? manager.cancel(id: id)
        }
        alarms.removeAll { $0.id == alarm.id }
        persist()
    }

    func toggle(_ alarm: YADAlarm, enabled: Bool) async {
        var changed = alarm
        changed.enabled = enabled
        update(changed)
        if enabled {
            await schedule(changed)
        } else {
            try? manager.cancel(id: changed.id)
        }
    }

    func scheduleAllEnabled() async {
        for alarm in alarms where alarm.enabled {
            await schedule(alarm)
        }
    }

    func schedule(_ alarm: YADAlarm) async {
        guard #available(iOS 26.0, *) else {
            statusMessage = "AlarmKit به iOS 26 یا بالاتر نیاز دارد."
            return
        }
        if manager.authorizationState != .authorized {
            guard await requestPermission() else { return }
        }

        let recurrence: Alarm.Schedule.Relative.Recurrence
        if alarm.weekdays.isEmpty {
            recurrence = .never
        } else {
            let days = Set(alarm.weekdays.compactMap(Self.localeWeekday))
            recurrence = .weekly(Array(days))
        }

        let time = Alarm.Schedule.Relative.Time(hour: alarm.hour, minute: alarm.minute)
        let schedule = Alarm.Schedule.relative(.init(time: time, repeats: recurrence))

        let stop = AlarmButton(text: "خاموش", textColor: .white, systemImageName: "stop.fill")
        let snooze = AlarmButton(text: "۵ دقیقه تعویق", textColor: .white, systemImageName: "arrow.clockwise")
        let alert = AlarmPresentation.Alert(
            title: alarm.title,
            stopButton: stop,
            secondaryButton: snooze,
            secondaryButtonBehavior: .countdown
        )
        let attributes = AlarmAttributes<YADAlarmMetadata>(
            presentation: AlarmPresentation(alert: alert),
            metadata: YADAlarmMetadata(title: alarm.title, voiceMessage: alarm.voiceMessage),
            tintColor: Color(red: 0.48, green: 0.36, blue: 0.92)
        )

        let sound: AlertConfiguration.AlertSound = alarm.soundName == "default"
            ? .default
            : .named(alarm.soundName)

        let configuration = AlarmManager.AlarmConfiguration(
            countdownDuration: Alarm.CountdownDuration(preAlert: 0, postAlert: 5 * 60),
            schedule: schedule,
            attributes: attributes,
            sound: sound
        )

        do {
            // Replace any prior registration for this persistent alarm ID.
            try? manager.cancel(id: alarm.id)
            try await manager.schedule(id: alarm.id, configuration: configuration)
            statusMessage = "آلارم «\(alarm.title)» با موفقیت زمان‌بندی شد."
        } catch {
            statusMessage = "زمان‌بندی انجام نشد: \(error.localizedDescription)"
        }
    }

    private static func localeWeekday(_ day: Int) -> Locale.Weekday? {
        switch day {
        case 1: .sunday
        case 2: .monday
        case 3: .tuesday
        case 4: .wednesday
        case 5: .thursday
        case 6: .friday
        case 7: .saturday
        default: nil
        }
    }

    func previewVoice(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "fa-IR")
        utterance.rate = 0.48
        AVSpeechSynthesizer().speak(utterance)
    }
}
