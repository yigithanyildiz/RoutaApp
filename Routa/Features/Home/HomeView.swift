// Font weight enum'u için import
import SwiftUI
import Foundation
struct HomeView: View {
    var viewModel: HomeViewModel
    @EnvironmentObject var dependencyContainer: DependencyContainer
    @Binding var selectedTab: Int
    @State private var selectedCategory = "all"
    @State private var isRefreshing = false
    
    // Font weight için type alias
    private typealias FontWeight = Font.RoutaWeight
    
    private let categories = [
        ("all", "Tümü", "globe"),
        ("historical", "Tarihi", "building.columns"),
        ("beach", "Sahil", "beach.umbrella"),
        ("nature", "Doğa", "leaf")
    ]
    
    // MARK: - Filtered Destinations
    private var filteredDestinations: [Destination] {
        guard selectedCategory != "all" else {
            return viewModel.allDestinations
        }
        
        return viewModel.allDestinations.filter { destination in
            // Check travelStyle array
            if let styles = destination.travelStyle {
                if styles.contains(where: { $0.lowercased().contains(selectedCategory) }) {
                    return true
                }
            }
            
            // Check bestFor array
            if let bestFor = destination.bestFor {
                if bestFor.contains(where: { $0.lowercased().contains(selectedCategory) }) {
                    return true
                }
            }
            
            // Check description for keywords
            let keywords: [String: [String]] = [
                "historical": ["tarihi", "historical", "tarih", "antik", "ancient", "müze", "museum"],
                "beach": ["sahil", "beach", "deniz", "sea", "plaj", "koy", "coastal"],
                "nature": ["doğa", "nature", "orman", "forest", "dağ", "mountain", "göl", "lake", "yayla"]
            ]
            
            if let categoryKeywords = keywords[selectedCategory] {
                let descLower = destination.description.lowercased()
                let nameLower = destination.name.lowercased()
                return categoryKeywords.contains { descLower.contains($0) || nameLower.contains($0) }
            }
            
            return false
        }
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: RoutaSpacing.xl, pinnedViews: []) {
                headerSection
                searchBarSection
                popularDestinationsSection
                categorySection
                allDestinationsSection
            }
            .padding(.bottom, LayoutConstants.tabBarHeight)
        }
        .background(Color.routaBackground)
        .toolbar(.hidden, for: .navigationBar)
        .dynamicIslandBlur()
        .refreshable {
            await refreshData()
        }
        .task {
            if viewModel.popularDestinations.isEmpty && viewModel.allDestinations.isEmpty {
                await viewModel.refreshData()
            }
        }
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: RoutaSpacing.sm) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Merhaba Gezgin! 👋")
                        .routaHeadline()
                        .foregroundStyle(Color.routaText)

                    Text("Bugün nereyi keşfetmek istersin?")
                        .routaBody()
                        .foregroundStyle(Color.routaTextSecondary)
                }

                Spacer()

       


            }
        }
        .padding(.horizontal, RoutaSpacing.lg)
        .dynamicIslandPadding()
    }
    
    // MARK: - Search Bar Section
    private var searchBarSection: some View {
        Button {
            selectedTab = 1 // Switch to Search tab
            RoutaHapticsManager.shared.selection()
        } label: {
            HStack(spacing: RoutaSpacing.md) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 18))
                    .foregroundStyle(Color.routaTextSecondary)
                
                Text("Destinasyon ara...")
                    .routaBody()
                    .foregroundStyle(Color.routaTextSecondary)
                
                Spacer()
            }
            .padding(RoutaSpacing.md)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.routaSurface)
            )
            .routaShadow(.subtle)
        }
        .padding(.horizontal, RoutaSpacing.lg)
        .buttonStyle(PlainButtonStyle())
    }
    
    // MARK: - Category Section
    private var categorySection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: RoutaSpacing.md) {
                ForEach(categories, id: \.0) { category in
                    CategoryPill(
                        title: category.1,
                        icon: category.2,
                        isSelected: selectedCategory == category.0
                    ) {
                        // Toggle: tekrar tıklanınca filtreyi kaldır
                        if selectedCategory == category.0 && category.0 != "all" {
                            selectedCategory = "all"
                        } else {
                            selectedCategory = category.0
                        }
                        RoutaHapticsManager.shared.selection()
                    }
                    .id(category.0)
                }
            }
            .padding(.horizontal, RoutaSpacing.lg)
        }
    }
    
    // MARK: - Popular Destinations Section
    private var popularDestinationsSection: some View {
        VStack(alignment: .leading, spacing: RoutaSpacing.md) {
            SectionHeader(
                title: "Popüler Destinasyonlar",
                actionTitle: "Tümünü Gör"
            ) {
                // Tümünü gör action
            }
            .padding(.horizontal, RoutaSpacing.lg)

            if viewModel.isLoadingPopular {
                ShimmerLoadingView()
                    .padding(.horizontal, RoutaSpacing.lg)
            } else if viewModel.popularDestinations.isEmpty {
                EmptyStateCard(
                    icon: "map",
                    title: "Henüz destinasyon yok",
                    description: "Popüler destinasyonlar yükleniyor..."
                )
                .padding(.horizontal, RoutaSpacing.lg)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: RoutaSpacing.md) {
                        ForEach(viewModel.popularDestinations) { destination in
                            NavigationLink {
                                ModernDestinationDetailView(destination: destination)
                                    .environmentObject(dependencyContainer)
                            } label: {
                                ModernDestinationCard(destination: destination)
                            }
                            .buttonStyle(.plain)
                            .id(destination.id)
                        }
                    }
                    .padding(.horizontal, RoutaSpacing.lg)
                }
            }
        }
    }
    
    // MARK: - All Destinations Section
    private var allDestinationsSection: some View {
        VStack(alignment: .leading, spacing: RoutaSpacing.md) {
            SectionHeader(title: selectedCategory == "all" ? "Tüm Destinasyonlar" : "\(categories.first { $0.0 == selectedCategory }?.1 ?? "") Destinasyonlar")
                .padding(.horizontal, RoutaSpacing.lg)
            
            if viewModel.isLoadingAll {
                VStack(spacing: RoutaSpacing.md) {
                    ForEach(0..<3, id: \.self) { index in
                        ShimmerListCard()
                            .id("shimmer-list-\(index)")
                    }
                }
                .padding(.horizontal, RoutaSpacing.lg)
            } else if filteredDestinations.isEmpty {
                // Empty state for filtered results
                VStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 40))
                        .foregroundStyle(Color.routaTextSecondary)
                    Text("Bu kategoride destinasyon bulunamadı")
                        .font(.system(size: 15))
                        .foregroundStyle(Color.routaTextSecondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
            } else {
                LazyVStack(spacing: RoutaSpacing.md) {
                    ForEach(filteredDestinations) { destination in
                        NavigationLink {
                            ModernDestinationDetailView(destination: destination)
                                .environmentObject(dependencyContainer)
                        } label: {
                            ModernDestinationListCard(destination: destination)
                        }
                        .buttonStyle(.plain)
                        .id(destination.id)
                    }
                }
                .padding(.horizontal, RoutaSpacing.lg)
            }
        }
    }
    
    // MARK: - Helper Methods
    private func refreshData() async {
        RoutaHapticsManager.shared.pullToRefresh()
        isRefreshing = true
        await viewModel.refreshData()
        isRefreshing = false
    }
}

// MARK: - Supporting Components

struct CategoryPill: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: RoutaSpacing.xs) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                Text(title)
                    .font(.routaCaption1())
            }
            .foregroundStyle(isSelected ? .white : .routaText)
            .padding(.horizontal, RoutaSpacing.md)
            .padding(.vertical, RoutaSpacing.sm)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? AnyShapeStyle(RoutaGradients.primaryGradient) : AnyShapeStyle(Color.routaSurface))
            )
            .routaShadow(isSelected ? .low : .subtle)
        }
        .buttonStyle(PlainButtonStyle())
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

struct SectionHeader: View {
    let title: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    
    var body: some View {
        HStack {
            Text(title)
                .routaTitle3()
            
            Spacer()
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.routaCaption1())
                        .foregroundStyle(Color.routaPrimary)
                }
            }
        }
    }
}

struct ModernDestinationCard: View {
    let destination: Destination
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Image
            ZStack(alignment: .bottomLeading) {
                CustomAsyncImage(url: destination.imageURL, aspectRatio: 16/10, quality: .standard)
                    .frame(width: 280, height: 180)
                    .clipped()
                
                // Gradient overlay
                LinearGradient(
                    colors: [.clear, .black.opacity(0.8)],
                    startPoint: .center,
                    endPoint: .bottom
                )
                
                // Content
                VStack(alignment: .leading, spacing: RoutaSpacing.xs) {
                    Text(destination.name)
                        .font(.routaTitle3(.bold))
                        .foregroundStyle(.white)
                    
                    HStack(spacing: RoutaSpacing.sm) {
                        Label(destination.country, systemImage: "mappin.circle.fill")
                            .font(.routaCaption1())
                            .foregroundStyle(.white.opacity(0.9))
                        
                        Spacer()
                        
                        // Weather badges
                        HStack(spacing: RoutaSpacing.xs) {
                            WeatherBadge(
                                icon: "sun.max.fill",
                                temp: destination.averageTemperature.summer,
                                color: .orange
                            )
                            WeatherBadge(
                                icon: "snowflake",
                                temp: destination.averageTemperature.winter,
                                color: .blue
                            )
                        }
                    }
                }
                .padding(RoutaSpacing.md)
            }
            .frame(width: 280, height: 180)
            .clipShape(.rect(cornerRadius: 20))
        }
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.routaCard)
        )
        // Static shadow for better performance
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}

struct ModernDestinationListCard: View {
    let destination: Destination
    
    var body: some View {
        HStack(spacing: 14) {
            // Image
            CustomAsyncImage(url: destination.imageURL, aspectRatio: 1.0, quality: .thumbnail)
                .frame(width: 90, height: 90)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                Text(destination.name)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color.routaText)
                    .lineLimit(1)
                
                HStack(spacing: 4) {
                    Image(systemName: "mappin.circle.fill")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.routaPrimary)
                    Text(destination.country)
                        .font(.system(size: 14))
                        .foregroundStyle(Color.routaTextSecondary)
                }
                
                // Info tags
                HStack(spacing: 10) {
                    HStack(spacing: 3) {
                        Image(systemName: "dollarsign.circle.fill")
                            .font(.system(size: 11))
                        Text(destination.currency)
                            .font(.system(size: 12, weight: .medium))
                    }
                    .foregroundStyle(.green)
                    
                    HStack(spacing: 3) {
                        Image(systemName: "bubble.left.fill")
                            .font(.system(size: 11))
                        Text(destination.language)
                            .font(.system(size: 12, weight: .medium))
                    }
                    .foregroundStyle(.blue)
                }
            }
            
            Spacer(minLength: 0)
            
            // Arrow
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Color.routaTextSecondary.opacity(0.6))
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.routaCard)
                .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
        )
        .drawingGroup()
    }
}

struct WeatherBadge: View {
    let icon: String
    let temp: Int
    let color: Color
    
    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundStyle(color)
            Text("\(temp)°")
                .font(.routaCaption1())
                .foregroundStyle(.white)
        }
        .padding(.horizontal, RoutaSpacing.xs)
        .padding(.vertical, 2)
        .background(
            Capsule()
                .fill(Color.black.opacity(0.3))
        )
    }
}

struct Tag: View {
    let text: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 10))
            Text(text)
                .font(.routaCaption2())
        }
        .foregroundStyle(color)
        .padding(.horizontal, RoutaSpacing.xs)
        .padding(.vertical, 2)
        .background(
            Capsule()
                .fill(color.opacity(0.1))
        )
    }
}

// MARK: - Loading States
struct ShimmerLoadingView: View {
    @State private var isAnimating = false
    
    var body: some View {
        HStack(spacing: RoutaSpacing.md) {
            ForEach(0..<2, id: \.self) { index in
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.routaSurface)
                    .frame(width: 280, height: 220)
                    .overlay(
                        LinearGradient(
                            colors: [
                                Color.routaSurface,
                                Color.white.opacity(0.3),
                                Color.routaSurface
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .rotationEffect(.degrees(70))
                        .offset(x: isAnimating ? 300 : -300)
                    )
                    .mask(RoundedRectangle(cornerRadius: 20))
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                isAnimating = true
            }
        }
    }
}

struct ShimmerListCard: View {
    @State private var isAnimating = false
    
    var body: some View {
        HStack(spacing: RoutaSpacing.md) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.routaSurface)
                .frame(width: 100, height: 100)
            
            VStack(alignment: .leading, spacing: RoutaSpacing.sm) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.routaSurface)
                    .frame(width: 150, height: 20)
                
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.routaSurface)
                    .frame(width: 100, height: 16)
                
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.routaSurface)
                    .frame(width: 120, height: 14)
            }
            
            Spacer()
        }
        .padding(RoutaSpacing.md)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.routaCard)
        )
        .overlay(
            LinearGradient(
                colors: [
                    Color.clear,
                    Color.white.opacity(0.3),
                    Color.clear
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
            .rotationEffect(.degrees(70))
            .offset(x: isAnimating ? 300 : -300)
        )
        .mask(
            RoundedRectangle(cornerRadius: 16)
        )
        .routaShadow(.subtle)
        .onAppear {
            withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                isAnimating = true
            }
        }
    }
}

struct EmptyStateCard: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        VStack(spacing: RoutaSpacing.md) {
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundStyle(Color.routaTextSecondary)
            
            Text(title)
                .routaHeadline()
                .foregroundStyle(Color.routaText)
            
            Text(description)
                .routaBody()
                .foregroundStyle(Color.routaTextSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(RoutaSpacing.xl)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.routaSurface)
        )
        .routaShadow(.subtle)
    }
}

// MARK: - Spacing Constants


#Preview {
    NavigationStack {
        HomeView(viewModel: HomeViewModel(destinationRepository: MockDestinationRepository()), selectedTab: .constant(0))
            .environmentObject(DependencyContainer())
    }
}
 
