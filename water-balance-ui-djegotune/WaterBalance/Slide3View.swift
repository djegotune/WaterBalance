
import SwiftUI

struct Slide3View: View {
    @State private var intake = "2400"
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("WATER BALANCE")
                .font(.system(size: 24, weight: .bold)).italic()
                .foregroundColor(.blue)
                .padding(62)
            
            Text("Daily intake?")
                .font(.system(size: 36, weight: .semibold))
                .padding(EdgeInsets(top: 62, leading: 16, bottom: 32, trailing: 16))
            
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.blue.opacity(0.2))
                    .frame(maxHeight: 108)
                
                HStack {
                    TextField("", text: $intake)
                        .keyboardType(.numberPad)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.blue)
                        .multilineTextAlignment(.center)
                        .frame(width: 150)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.white)
                                .frame(width: 250, height: 60)
                        )
                        .frame(width: 250, height: 60)
                        .cornerRadius(16)
                    
                    Text("ML")
                        .padding(.leading, 12)
                    Spacer()
                }
                .padding(.leading, 19)
                
                Spacer()
            }
            .padding(.horizontal, 16)
            
            Spacer()
            
            Button(action: {}) {
                Text("Save")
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
    Slide3View()
}
