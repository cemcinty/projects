import SwiftUI

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 40) {
            Text("\(count)")
                .font(.system(size: 96, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
                .contentTransition(.numericText())
                .animation(.spring(duration: 0.3), value: count)

            Button(action: {
                withAnimation {
                    count += 1
                }
            }) {
                Text("Tap me!")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .frame(width: 200, height: 60)
                    .background(.blue, in: RoundedRectangle(cornerRadius: 16))
            }
            .buttonStyle(.plain)

            if count > 0 {
                Button("Reset") {
                    withAnimation {
                        count = 0
                    }
                }
                .foregroundStyle(.secondary)
                .font(.subheadline)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
