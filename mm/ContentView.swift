import SwiftUI

struct ContentView: View {
    
    @State private var red = 1.0
    @State private var green = 1.0
    @State private var blue = 1.0
    
    struct pa {
        let un: String
        let c: Color
    }
    
    let lll: [pa] = [
        pa(un: "甜美粉", c: Color(red: 1.0, green: 0.55, blue: 0.75)),
        pa(un: "櫻桃紅", c: Color(red: 0.95, green: 0.35, blue: 0.4)),
        pa(un: "金黃", c: Color(red: 1.0, green: 0.75, blue: 0.25)),
        pa(un: "天藍", c: Color(red: 0.3, green: 0.65, blue: 0.9)),
        pa(un: "青春綠", c: Color(red: 0.6, green: 0.85, blue: 0.75)),
        pa(un: "淡紫", c: Color(red: 0.7, green: 0.6, blue: 0.95)),
        pa(un: "熱情橘", c: Color(red: 0.95, green: 0.5, blue: 0.2)),
        pa(un: "奶油色", c: Color(red: 0.9, green: 0.9, blue: 0.7)),
        pa(un: "湖水藍", c: Color(red: 0.4, green: 0.8, blue: 0.9))
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            Text("售價:200元 限量200隻\n            呆呆獸方塊")
                .font(.largeTitle)
                .foregroundColor(.red)
            
            ZStack {
                Rectangle()
                    .scaledToFill()
                    .frame(width: 300, height: 300)
                
                Image("2")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 300, height: 300)
                    .background(Color(red: red, green: green, blue: blue))
                    .cornerRadius(70)
                
                Text("呆呆獸")
                    .font(.largeTitle)
                    .offset(x: -50, y: -50)
                    .foregroundColor(.white)
            }
            
            Form {
                ColorSlider(title: "Red", color: .red, value: $red)
                ColorSlider(title: "Green", color: .green, value: $green)
                ColorSlider(title: "Blue", color: .blue, value: $blue)
                
                Button("隨機顏色") {
                    red = .random(in: 0...1)
                    green = .random(in: 0...1)
                    blue = .random(in: 0...1)
                }
                
                
                Menu {
                    ForEach(0..<lll.count, id: \.self) { index in
                        Button(action: {
                            
                            if let components = lll[index].c.cgColor?.components, components.count >= 3 {
                                red = Double(components[0])
                                green = Double(components[1])
                                blue = Double(components[2])
                            }
                        }) {
                            Text(lll[index].un)
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: "list.bullet")
                            .font(.system(size: 20))
                        Text("標準顏色")
                    }
                }
            }
        }
        .padding(.top, 20)
    }
}

struct ColorSlider: View {
    let title: String
    let color: Color
    @Binding var value: Double
    
    var body: some View {
        HStack {
            Text(title)
                .frame(width: 60, alignment: .leading)
            Slider(value: $value)
                .tint(color)
            Text(value.formatted(.number.precision(.fractionLength(0...2))))
        }
    }
}

#Preview {
    ContentView()
}
