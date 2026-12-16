import SwiftUI
import Playgrounds

struct ContentView: View {
    @State private var page1RightAlpha = 1.0
    @State private var page1LeftAlpha = 1.0
    @State private var page2LeftAlpha = 0.0
    @State private var page2RightAlpha = 0.0
//    @State private var page3Alpha = 0.0
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue, .red]), startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack {
                ZStack (alignment: .center){
                    VStack (alignment: .center) {
                        Text("lalala page 1")
                            .padding()
                    }
                    .frame(width: 200,height: 100)
                    .background(Color.white)
                    .mask(LinearGradient(colors: [.white.opacity(page1LeftAlpha), .white.opacity(page1RightAlpha)], startPoint: .leading, endPoint: .trailing))
                    
                    VStack (alignment: .center) {
                        Text("Hello, world Page 2")
                            .padding()
                    }
                    .frame(width: 200,height: 100)
                    .background(Color.white)
                    .mask(LinearGradient(colors: [.white.opacity(page2LeftAlpha), .white.opacity(page2RightAlpha)], startPoint: .leading, endPoint: .trailing))
                    
                    
//                    VStack (alignment: .center) {
//                        Text("Hello, world Page 3!")
//                            .padding()
//                    }
//                    .frame(height: 100)
//                    .background(Color.white)
//                    .mask(Color.white.opacity(page3Alpha))
                }
                
                Button {
                    if page1RightAlpha == 1.0 {
                        page1RightAlpha = 0.0
                        page2RightAlpha = 1.0
                    } else if page1RightAlpha == 0.0 && page1LeftAlpha == 1.0 {
                        page1LeftAlpha = 0.0
                        page2LeftAlpha = 1.0
                    } else if page2LeftAlpha == 1.0 {
                        page1LeftAlpha = 1.0
                        page1RightAlpha = 1.0
                        page2LeftAlpha = 0.0
                        page2RightAlpha = 0.0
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
