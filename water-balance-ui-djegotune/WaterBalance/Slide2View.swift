import SwiftUI

struct Slide2View: View {
    @State private var selected = "1,5 hours"

    let items = [
        "15 minutes", "30 minutes", "45 minutes", "1 hour",
        "1,5 hours", "2 hours", "3 hours", "4 hours"
    ]

    var body: some View {
        VStack(spacing: .zero) {
            Text("WATER BALANCE")
                .font(.system(size: 24, weight: .bold)).italic()
                .foregroundColor(.blue)
                .padding(.top, 20)
            
            Text("Remind me each")
                .font(.system(size: 36, weight: .semibold))
                .padding(EdgeInsets(top: 62, leading: 16, bottom: 32, trailing: 16))
                
            
            ZStack {
                
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.blue.opacity(0.2))
                    .frame(maxHeight: 352)
                    .padding()
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 19), count: 2), spacing: 19) {
                    ForEach(items, id: \.self) { item in
                        Button(action: { selected = item }) {
                            Text(item)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(10)
                                .foregroundColor(selected == item ? .blue : .black) //синий текст если выбран
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(selected == item ? Color.blue : Color.clear, lineWidth: 3) //синяя окантовка если выбран
                                    
                                )
                        }
                    }
                }
                .padding(.horizontal, 35)
                .padding(.vertical, 35)
                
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
//        .ignoresSafeArea()
    }
}

#Preview {
    Slide2View()
}
