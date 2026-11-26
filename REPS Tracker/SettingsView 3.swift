import SwiftUI
import UIKit

struct SettingsQuickAuthView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack {
            Button("Authorize iCloud Drive") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    openURL(url)
                }
            }
        }
    }
}
