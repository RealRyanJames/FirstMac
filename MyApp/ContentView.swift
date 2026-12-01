import SwiftUI

struct ContentView: View {
    var body: some View {

        VStack {
            
            Spacer()
            
            Text("Welcome to Learning Practice Application...")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Spacer()
                
            Text("I am Ryan And I am Learning SwiftUI")
                    .font(.title2)
                    .bold()
                    .padding()
            
                        
            Button("Click Me...") {
                        
                print(getText())

            }
                
            Spacer()
        }
    }
}

func getText() -> String {
    let text = Texts(text: "I am Ryan And I am Learning SwiftUI")
    
    if (text.IsShown()) {
        return text.generateText()
    }
    
    return text.generateText()
}

#Preview {
    ContentView()
}

class Texts {

    @State var text: String
    @State var isShown: Bool
    
    init(text: String) {
        self.text = text
        self.isShown = true
    }
    
    func IsShown() -> Bool {
    
        return self.isShown
    }
    
    func generateText() -> String {
        return self.text
    }
}
