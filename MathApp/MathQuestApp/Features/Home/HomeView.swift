import SwiftUI

struct HomeView: View {
    @EnvironmentObject var router: AppRouter
    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("MathQuest")
                .font(.largeTitle.bold())
            HStack(spacing: 12) {
                PillBadge(text: "Streak: \(viewModel.streak)")
                PillBadge(text: "XP: \(viewModel.totalXP)")
            }
            Button("Start") {
                router.push(.redirect)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView(viewModel: HomeViewModel(streakService: DefaultStreakService(), progressService: DefaultProgressService()))
            .environmentObject(AppRouter())
    }
}


