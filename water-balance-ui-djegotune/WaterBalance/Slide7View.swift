

import SwiftUI

struct Slide7View: View {
    var body: some View {
        VStack{
            Text("EDIT")
                .font(.system(size: 17, weight: .bold)).italic()
                .foregroundColor(.blue)
                .padding(EdgeInsets(top: 2, leading: 0, bottom: 20, trailing: 0))
        }
        
        
        List {
            HStack {
                Text("Daily Intake Level")
                Spacer()
                Text("2400 ML").foregroundColor(.gray)
            }
            
//            NavigationLink(destination: Text("Goal Screen")) {
//                Text("Daily Intake Level")
//                Text("2400 ML").padding(.trailing)
                
                
                NavigationLink(destination: Text("Goal Screen")) {
                    Text("Your goal")
                }
                
                NavigationLink(destination: Text("Reminder Screen")) {
                    Text("Reminder")
                }
            }
            .navigationTitle("EDIT")
        }
    }
    #Preview {
        Slide7View()
    }
