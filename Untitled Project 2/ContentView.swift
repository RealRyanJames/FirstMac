import SwiftUI

struct ContentView: View {
    
    @State var name: String = "User Name: \("Ryan James")"
    @State var age: Int = 0
    @State var message: String = ""
    @State var text = Texts(text: "Welcome to Learning Practice Application...")
        
    @State var m = Rect(message: "Hello from Swift Programming".uppercased())
       

    var body: some View {

        VStack {
        
                Spacer()    
                Text(m.messageX())
                    .padding()
        
                Text(text.generateText())
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    
                
                Spacer()
                             
             VStack {
             
                Text("Count: \(name)")
                    .padding()
                    
                Text("Age: \(age)")    
                    .padding()
                
                Text("Message for You: \(message)")
                    .padding()
                    .foregroundColor(Color.black)
                    .background(Color.mint)
                    
             }                
                             
            HStack(alignment: .center) {
            
                Button("Change") {
                            
                            
                    self.name = "SwiftUI Is Amazing..."
                    self.age = 13 * 2
                    self.message = showText()
                }
                        
                Spacer()
            }
        }
    }
}

protocol UserOptions {
    
    func messageX() -> String
}

struct Rect: UserOptions {
    
    let message: String;

    func messageX() -> String {
        
        return message
    }
    
    

}

func showText() -> String {
    
    return "SwiftUI Amazing..."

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
