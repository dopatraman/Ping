import Testing
@testable import Ping

struct PingTypeTests {
    @Test func hasAllSixCases() {
        #expect(PingType.allCases.count == 6)
    }

    @Test func labels() {
        #expect(PingType.general.label == "Ping")
        #expect(PingType.temperature.label == "Temperature")
        #expect(PingType.diaper.label == "Diaper")
        #expect(PingType.milk.label == "Milk")
        #expect(PingType.sound.label == "Sound")
        #expect(PingType.light.label == "Light")
    }

    @Test func everyCaseHasLabelAndIcon() {
        for type in PingType.allCases {
            #expect(!type.label.isEmpty, "\(type) is missing a label")
            #expect(!type.icon.isEmpty, "\(type) is missing an SF Symbol")
        }
    }
}
