import SwiftUI

private let yadPurple = Color(red: 0.55, green: 0.43, blue: 0.98)
private let panel = Color(red: 0.095, green: 0.105, blue: 0.14)

struct ContentView: View {
    @Environment(AlarmStore.self) private var store
    @State private var showingEditor = false
    @State private var editingAlarm: YADAlarm?

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.035, green: 0.04, blue: 0.065).ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        header
                        hero
                        alarmHeader
                        VStack(spacing: 12) {
                            ForEach(store.alarms) { alarm in
                                AlarmRow(alarm: alarm) {
                                    editingAlarm = alarm
                                } onToggle: { value in
                                    Task { await store.toggle(alarm, enabled: value) }
                                }
                            }
                        }
                        Button {
                            var newAlarm = YADAlarm(hour: 8, minute: 0, title: "آلارم جدید")
                            store.addAlarm()
                            newAlarm = store.alarms.last ?? newAlarm
                            editingAlarm = newAlarm
                        } label: {
                            Label("افزودن آلارم", systemImage: "plus")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 17)
                                .background(yadPurple, in: RoundedRectangle(cornerRadius: 18))
                        }
                        .buttonStyle(.plain)
                        if let status = store.statusMessage {
                            Text(status)
                                .font(.footnote)
                                .foregroundStyle(.white.opacity(0.7))
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .background(panel, in: RoundedRectangle(cornerRadius: 14))
                        }
                        Text("YAD GROUP  •  نسخه اولیه")
                            .font(.caption2.weight(.medium))
                            .tracking(2)
                            .foregroundStyle(.white.opacity(0.25))
                            .frame(maxWidth: .infinity)
                            .padding(.top, 12)
                    }
                    .padding(20)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .sheet(item: $editingAlarm) { alarm in
                AlarmEditor(alarm: alarm)
                    .environment(store)
                    .presentationDetents([.large])
                    .presentationDragIndicator(.visible)
            }
            .task {
                await store.scheduleAllEnabled()
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("YAD ALARM")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .tracking(2.5)
                    .foregroundStyle(yadPurple)
                Text("مدیریت بیدارباش‌ها")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
            }
            Spacer()
            Image(systemName: "alarm.waves.left.and.right.fill")
                .font(.title2)
                .foregroundStyle(yadPurple)
                .frame(width: 50, height: 50)
                .background(yadPurple.opacity(0.15), in: RoundedRectangle(cornerRadius: 16))
        }
        .padding(.top, 18)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label("آلارم بعدی", systemImage: "sunrise.fill")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.7))
                Spacer()
                Text("صبح")
                    .font(.caption.bold())
                    .foregroundStyle(yadPurple)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(yadPurple.opacity(0.15), in: Capsule())
            }
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("۷:۳۹")
                    .font(.system(size: 62, weight: .light, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.white)
                Text("صبح")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.55))
            }
            HStack(spacing: 7) {
                Image(systemName: "repeat")
                Text("تکرار روزانه")
                Spacer()
                Image(systemName: "moon.zzz.fill")
                Text("تعویق ۵ دقیقه")
            }
            .font(.caption)
            .foregroundStyle(.white.opacity(0.58))
        }
        .padding(22)
        .background(
            LinearGradient(colors: [Color(red: 0.17, green: 0.15, blue: 0.30), panel],
                           startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 26)
        )
        .overlay(RoundedRectangle(cornerRadius: 26).stroke(.white.opacity(0.07), lineWidth: 1))
    }

    private var alarmHeader: some View {
        HStack {
            Text("آلارم‌های من")
                .font(.title3.bold())
                .foregroundStyle(.white)
            Spacer()
            Text("\(store.alarms.count) مورد")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.45))
        }
    }
}

private struct AlarmRow: View {
    let alarm: YADAlarm
    let onEdit: () -> Void
    let onToggle: (Bool) -> Void

    var body: some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 7) {
                Text(String(format: "%02d:%02d", alarm.hour, alarm.minute))
                    .font(.system(size: 31, weight: .medium, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(alarm.enabled ? .white : .white.opacity(0.35))
                Text(alarm.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.85))
                Text(weekdaySummary)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.4))
            }
            Spacer()
            Toggle("", isOn: Binding(get: { alarm.enabled }, set: onToggle))
                .labelsHidden()
                .tint(yadPurple)
        }
        .padding(18)
        .background(panel, in: RoundedRectangle(cornerRadius: 20))
        .contentShape(Rectangle())
        .onTapGesture(perform: onEdit)
    }

    private var weekdaySummary: String {
        if alarm.weekdays.count == 7 { return "هر روز" }
        if alarm.weekdays.isEmpty { return "فقط یک‌بار" }
        let labels = ["", "ی", "د", "س", "چ", "پ", "ج", "ش"]
        return alarm.weekdays.sorted().map { labels[$0] }.joined(separator: "، ")
    }
}

private struct AlarmEditor: View {
    @Environment(AlarmStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @State var alarm: YADAlarm

    private let days: [(Int, String)] = [(1,"ی"),(2,"د"),(3,"س"),(4,"چ"),(5,"پ"),(6,"ج"),(7,"ش")]

    var body: some View {
        NavigationStack {
            Form {
                Section("زمان آلارم") {
                    DatePicker("ساعت", selection: timeBinding, displayedComponents: .hourAndMinute)
                        .datePickerStyle(.wheel)
                        .labelsHidden()
                        .frame(maxWidth: .infinity)
                }
                Section("عنوان و تکرار") {
                    TextField("عنوان آلارم", text: $alarm.title)
                        .multilineTextAlignment(.trailing)
                    HStack {
                        ForEach(days, id: \.0) { day in
                            let selected = alarm.weekdays.contains(day.0)
                            Button(day.1) {
                                if selected {
                                    alarm.weekdays.removeAll { $0 == day.0 }
                                } else {
                                    alarm.weekdays.append(day.0)
                                }
                            }
                            .font(.subheadline.bold())
                            .foregroundStyle(selected ? .white : .secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(selected ? yadPurple : Color.gray.opacity(0.15), in: Circle())
                        }
                    }
                    .environment(\.layoutDirection, .leftToRight)
                    Text(alarm.weekdays.isEmpty ? "بدون تکرار هفتگی" : "روزهای انتخاب‌شده تکرار می‌شوند")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Section("صدا و پیام فارسی") {
                    Picker("صدای زنگ", selection: $alarm.soundName) {
                        ForEach(store.soundOptions, id: \.id) { item in
                            Text(item.title).tag(item.id)
                        }
                    }
                    TextField("پیام صوتی فارسی", text: $alarm.voiceMessage, axis: .vertical)
                        .lineLimit(2...4)
                    Button {
                        store.previewVoice(alarm.voiceMessage)
                    } label: {
                        Label("شنیدن پیش‌نمایش پیام", systemImage: "speaker.wave.2.fill")
                    }
                }
                Section {
                    Button {
                        store.update(alarm)
                        Task { await store.schedule(alarm) }
                        dismiss()
                    } label: {
                        Text("ذخیره و فعال‌سازی آلارم")
                            .frame(maxWidth: .infinity)
                            .font(.headline)
                    }
                    .listRowBackground(yadPurple)
                    .foregroundStyle(.white)
                    Button(role: .destructive) {
                        store.delete(alarm)
                        dismiss()
                    } label: {
                        Text("حذف آلارم")
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color(red: 0.035, green: 0.04, blue: 0.065))
            .navigationTitle("تنظیم آلارم")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("بستن") { dismiss() }
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.dark)
    }

    private var timeBinding: Binding<Date> {
        Binding(
            get: {
                Calendar.current.date(from: DateComponents(hour: alarm.hour, minute: alarm.minute)) ?? .now
            },
            set: {
                alarm.hour = Calendar.current.component(.hour, from: $0)
                alarm.minute = Calendar.current.component(.minute, from: $0)
            }
        )
    }
}
