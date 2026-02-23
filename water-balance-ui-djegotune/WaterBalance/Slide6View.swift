
import SwiftUI


struct Slide6View: View {
    var body: some View {
        VStack{
            Text("HISTORY")
                .font(.system(size: 17, weight: .bold)).italic()
                .foregroundColor(.blue)
                .padding(EdgeInsets(top: 2, leading: 0, bottom: 37, trailing: 0))
        }
        List {
            Section(header: Text("Today").foregroundColor(.black).font(.system(size: 20, weight: .semibold)))
            
            {
                historyRow("250 ml", "12:13")
                historyRow("200 ml", "14:10")
                historyRow("50 ml",  "15:13")
                historyRow("300 ml", "19:10")
            }
            
            
            Section(header: Text("23.11.21").foregroundColor(.black).font(.system(size: 20, weight: .semibold)))
            {
                historyRow("250 ml", "12:13")
                historyRow("200 ml", "14:10")
                historyRow("50 ml",  "15:13")
                historyRow("300 ml", "19:10")
            }
        }
        .navigationTitle("HISTORY")
    }
    
    func historyRow(_ amount: String, _ time: String) -> some View {
        HStack {
            Text(amount).font(Font.system(size: 17, weight: .regular))
            Spacer()
            Text(time).font(Font.system(size: 17, weight: .regular)).foregroundColor(.gray)
        }
    }
}


#Preview {
    Slide6View()
}
