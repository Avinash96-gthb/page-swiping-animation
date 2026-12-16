import SwiftUI
import Playgrounds

struct ContentView: View {
    @State private var page1Alpha = 0.4
    @State private var page2Alpha = 0.0
    @State private var page3Alpha = 0.0
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue, .red]), startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack {
                ZStack (alignment: .center){
                    VStack (alignment: .center) {
                        Text("Hello, world page 1")
                            .padding()
                    }
                    .frame(height: 100)
                    .background(Color.white)
                    .mask(LinearGradient(colors: [.white, .white.opacity(page1Alpha)], startPoint: .leading, endPoint: .trailing))
                    
                    VStack (alignment: .center) {
                        Text("Hello, world Page 2")
                            .padding()
                    }
                    .frame(height: 100)
                    .background(Color.white)
                    .mask(Color.white.opacity(page2Alpha))
                    
                    
                    VStack (alignment: .center) {
                        Text("Hello, world Page 3!")
                            .padding()
                    }
                    .frame(height: 100)
                    .background(Color.white)
                    .mask(Color.white.opacity(page3Alpha))
                }
                
                Button {
                    if page1Alpha == 0.4 {
                        page1Alpha = 0
                        page2Alpha = 0.4
                    } else if page2Alpha == 0.4 {
                        page2Alpha = 0
                        page3Alpha = 0.4
                    } else {
                        page3Alpha = 0
                        page1Alpha = 0.4
                    }
                } label: {
                    Text("toggle shit")
                }

            }
            
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
