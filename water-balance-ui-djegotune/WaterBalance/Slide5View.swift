import SwiftUI

// Кастомная фигура волны от GPT
struct WaveShape: Shape {
    var progress: Double // от 0.0 до 1.0
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.width
        let height = rect.height
        let waveHeight = height * 0.05
        let progressHeight = height * CGFloat(1 - progress)
        
        // Начинаем с левого верхнего угла
        path.move(to: CGPoint(x: 0, y: progressHeight))
        
        // Рисуем волну
        for x in stride(from: 0, through: width, by: 1) {
            let relativeX = x / width
            let sine = sin(relativeX * .pi * 4) // 4 волны
            let y = progressHeight + waveHeight * sine
            path.addLine(to: CGPoint(x: x, y: y))
        }
        
        // Замыкаем фигуру
        path.addLine(to: CGPoint(x: width, y: height))
        path.addLine(to: CGPoint(x: 0, y: height))
        path.closeSubpath()
        
        return path
    }
}

struct Slide5View: View {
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
                
                ZStack {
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
                    
                    
                    WaveShape(progress: 0.34)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.blue.opacity(0.7),
                                    Color.blue.opacity(0.4)
                                ],
                                startPoint: .bottom,
                                endPoint: .top
                            )
                        )
                        .clipShape(Circle())
                        .frame(width: 176, height: 176)
                }
                .frame(width: 176, height: 176)
        
                Circle()
                    .stroke(Color.white, lineWidth: 4)
                    .frame(width: 180, height: 180)
                    .overlay(
                        VStack(spacing: 4) {
                            Text("34%")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.black)
                            Text("0.8 out of 2,4 L")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.black)
                        }
                    )
            }
            
            Text("Monday, 25th of November")
                .font(.system(size: 17))
                .multilineTextAlignment(.center)
                .padding(32)
            
            Text("Great Job!")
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
    Slide5View()
}
