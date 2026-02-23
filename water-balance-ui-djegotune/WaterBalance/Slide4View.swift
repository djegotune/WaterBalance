import SwiftUI

struct Slide4View: View {
    var body: some View {
        VStack {
            Text("WATER BALANCE")
                .font(.system(size: 17, weight: .bold)).italic()
                .foregroundColor(.blue)
                .padding(EdgeInsets(top: 2, leading: 0, bottom: 20, trailing: 0))

            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.blue.opacity(0.3),
                                Color.blue.opacity(0.1),
                                Color.blue.opacity(0.01)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .padding()
                
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.blue.opacity(0.3),
                                Color.blue.opacity(0.1),
                                Color.blue.opacity(0.01)
                            ],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )
                    .frame(width: 176, height: 176)
                
                Circle()
                    .stroke(Color.white, lineWidth: 4)
                    .frame(width: 180, height: 180)
                    .overlay(
                        VStack(spacing: 4) {
                            Text("0%")
                                .font(.system(size: 36, weight: .bold))
                            Text("0 out of 2,4 L")
                                .font(.system(size: 16, weight: .medium))
                        }
                    )
            }
            
            Text("Monday, 25th of November")
                .font(.system(size: 17))
                .multilineTextAlignment(.center)
                .padding(32)
            
            
            Text("Add your first drink for today")
                .font(.system(size: 36, weight: .semibold))
                .multilineTextAlignment(.center)
                .padding(32)

            Spacer()

            Button(action: {}) {
                Text("Add")
                    .font(.system(size: 22, weight: .semibold))
                    .frame(maxWidth: 358)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
                    .padding()
            }
        }
    }
}

#Preview {
    Slide4View()
}
