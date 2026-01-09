import SwiftUI

struct SettingsAlignment: AlignmentID {
    static func defaultValue(in context: ViewDimensions) -> CGFloat {
        0
    }
}

extension HorizontalAlignment {
    static let settings = HorizontalAlignment(SettingsAlignment.self)
}

struct ContentView: View {
    var body: some View {
        Form {
            Section("General Editing") {
                Picker("", selection: .constant(1)) {
                    Text("Select existing image")
                        .tag(1)
                    Text("Add a margin around image")
                        .tag(0)
                }
                .pickerStyle(.radioGroup)
                .labelsHidden()
                Toggle("Remember recent items", isOn: .constant(true))
            }
            Section("Clipboard Settings") {
                Toggle("Dither content", isOn: .constant(false))

            }
            Section("Clipboard Settings") {
                Toggle("Dither content", isOn: .constant(false))

            }
        }
        .formStyle(SettingsFormStyle())
    }
}

struct MaxTitleWidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct MaxSectionWidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

extension View {
    func measureMaxTitleWidth() -> some View {
        overlay {
            GeometryReader { proxy in
                Color.clear.preference(key: MaxTitleWidthKey.self, value: proxy.size.width)
            }
        }
    }

    func measureMaxSectionWidth() -> some View {
        overlay {
            GeometryReader { proxy in
                Color.clear.preference(key: MaxSectionWidthKey.self, value: proxy.size.width)
            }
        }
    }
}

struct SettingsFormStyle: FormStyle {
    @State private var maxTitleWidth: CGFloat = 0
    @State private var maxSectionWidth: CGFloat = 0

    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Group(sections: configuration.content) { sections in
                ForEach(sections) { section in
                    HStack(alignment: .top) {
                        section.header
                            .measureMaxTitleWidth()
                            .fixedSize()
                            .frame(width: maxTitleWidth)
                        VStack(alignment: .leading) {
                            section.content
                        }
                    }
                    .measureMaxSectionWidth()
                    if section.id != sections.last?.id {
                        Divider()
                            .frame(width: maxSectionWidth)
                    }
                }
            }
        }
        .onPreferenceChange(MaxTitleWidthKey.self) {
            maxTitleWidth = $0
        }
        .onPreferenceChange(MaxSectionWidthKey.self) {
            maxSectionWidth = $0
        }
//        .border(.red)
    }
}

#Preview {
    ContentView()
        .padding()
}
