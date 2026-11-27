
import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.025, blue: 0.08)
                .ignoresSafeArea()

            VStack(spacing: 25) {
                HStack {
                    Text("MASK")
                        .foregroundColor(.white)
                    + Text("TWEAK")
                        .foregroundColor(.purple)

                    Spacer()

                    Image(systemName: "shield.lefthalf.filled")
                        .foregroundColor(.purple)
                        .font(.title2)
                }
                .font(.system(size: 27, weight: .black))

                VStack(spacing: 10) {
                    Image(systemName: "iphone")
                        .font(.system(size: 65))
                        .foregroundColor(.purple)

                    Text("MaskTweak")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Text("Управление и диагностика устройства")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding(.vertical, 35)

                VStack(spacing: 14) {
                    infoCard("Устройство", "iPhone")
                    infoCard("Платформа", "iOS")
                    infoCard("Статус", "Подключено")
                }

                Spacer()

                HStack {
                    tabButton("house.fill", "Главная", 0)
                    tabButton("info.circle", "Информация", 1)
                    tabButton("gearshape.fill", "Настройки", 2)
                }
                .padding()
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            .padding()
        }
        .preferredColorScheme(.dark)
    }

    func infoCard(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundColor(.gray)
            Spacer()
            Text(value).foregroundColor(.white).bold()
        }
        .padding()
        .background(Color.purple.opacity(0.13))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    func tabButton(_ icon: String, _ title: String, _ index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack {
                Image(systemName: icon)
                Text(title).font(.caption)
            }
            .foregroundColor(selectedTab == index ? .purple : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}
