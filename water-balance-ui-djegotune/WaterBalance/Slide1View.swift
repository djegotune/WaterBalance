import SwiftUI

struct Slide1View: View {
    @State private var selectedGoal = 0
    
    var body: some View {
        VStack(spacing: .zero) {
            Text("WATER BALANCE")
                //                .padding(20)
                .font(.system(size: 24, weight: .bold)).italic()
                .foregroundColor(.blue)
                .padding(.top, 20)
            
            Text("What is your goal?")
                .font(.system(size: 36, weight: .semibold))
                .padding(EdgeInsets(top: 62, leading: 16, bottom: 32, trailing: 16))
            
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.blue.opacity(0.2))
                    .frame(maxHeight: 358)
                    .padding()
                
                VStack {
                    goalRow("Goal Number One", index: 0)
                    goalRow("Goal Number Two", index: 1)
                    goalRow("Goal Number Three", index: 2)
                    goalRow("Goal Number Four", index: 3)
                }
            }
            
            Spacer()
            
            Button(action: {}) {
                Text("Next")
                    .font(.system(size: 22, weight: .semibold))
                    .frame(maxWidth: 358)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
                    .padding()
            }
        }
        .padding(.bottom, 16)
    }

    func goalRow(_ text: String, index: Int) -> some View {
        Button(action: { selectedGoal = index }) {
            HStack {
                Text(text)
                    .foregroundColor(.black)
                Spacer()
                
                Circle()
                    .stroke(Color.blue, lineWidth: 2)
                    .frame(width: 20, height: 20)
                    .overlay(
                        Circle()
                            .fill(selectedGoal == index ? Color.blue : .clear)
                            .frame(width: 12, height: 12)
                    )
            }
            .padding()
            .background(Color.white)
            .cornerRadius(16)
            .padding(.horizontal, 35)
        }
    }
}

#Preview {
    Slide1View()
}
