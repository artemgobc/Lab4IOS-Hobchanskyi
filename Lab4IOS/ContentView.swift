import SwiftUI

struct ContentView: View {
    var body: some View {
        // Фон займає весь екран, а вміст можна прокручувати.
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    profileHeader
                    details
                    status
                }
                .frame(maxWidth: 520)
                .padding(20)
                .frame(maxWidth: .infinity)
            }
        }
    }

    // Верхня картка з аватаром та іменем.
    private var profileHeader: some View {
        VStack(spacing: 10) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 96, height: 96)
                .foregroundColor(.white)

            Text("Артем Гобчанський")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            Text("Студент ІПЗ • 3 курс")
                .font(.subheadline)
        }
        .foregroundColor(.white)
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(
            LinearGradient(colors: [.indigo, .blue],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }

    // Кожен рядок має власну іконку й підпис.
    private var details: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Про мене").font(.title2.bold())
            infoRow("book.fill", "Інженерія програмного забезпечення")
            Divider()
            infoRow("iphone", "Розробка застосунків для iOS")
            Divider()
            infoRow("heart.fill", "Читання та тренування")
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    // Функція створює однаково оформлені рядки.
    private func infoRow(_ icon: String, _ title: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.indigo)
                .frame(width: 24)
            Text(title)
                .font(.body)
                .fixedSize(horizontal: false, vertical: true)
            Spacer(minLength: 0)
        }
    }

    // За умовою роботи значення поля фіксоване.
    private var status: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Мій статус").font(.headline)
            TextField("Статус", text: .constant("Вивчаю SwiftUI"))
                .textFieldStyle(.roundedBorder)
                .font(.body)
                .disabled(true)
        }
    }
}

#Preview {
    ContentView()
}
