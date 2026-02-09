import Foundation
import SwiftUI
import Observation

@MainActor
@Observable
final class HomeViewModel {
    // MARK: - Observable Properties
    var popularDestinations: [Destination] = []
    var allDestinations: [Destination] = []
    var isLoadingPopular = false
    var isLoadingAll = false
    var popularError: Error?
    var allError: Error?
    
    // MARK: - Dependencies
    private let destinationRepository: DestinationRepository
    
    // MARK: - Task Management
    private var fetchPopularTask: Task<Void, Never>?
    private var fetchAllTask: Task<Void, Never>?
    
    // MARK: - Initialization
    init(destinationRepository: DestinationRepository) {
        self.destinationRepository = destinationRepository
    }
    
    // MARK: - Methods
    func fetchPopularDestinations() async {
        // Cancel previous task if exists
        fetchPopularTask?.cancel()
        
        guard !isLoadingPopular else { return }
        
        isLoadingPopular = true
        popularError = nil
        
        do {
            let destinations = try await destinationRepository.fetchPopularDestinations()
            
            if !Task.isCancelled {
                self.popularDestinations = destinations
            }
        } catch {
            if !Task.isCancelled && !(error is CancellationError) {
                self.popularError = error
            }
        }
        
        isLoadingPopular = false
    }
    
    func fetchAllDestinations() async {
        // Cancel previous task if exists
        fetchAllTask?.cancel()
        
        guard !isLoadingAll else { return }
        
        isLoadingAll = true
        allError = nil
        
        do {
            let destinations = try await destinationRepository.fetchAllDestinations()
            
            if !Task.isCancelled {
                self.allDestinations = destinations
            }
        } catch {
            if !Task.isCancelled && !(error is CancellationError) {
                self.allError = error
            }
        }
        
        isLoadingAll = false
    }
    
    func refreshData() async {
        // Cancel any existing tasks
        fetchPopularTask?.cancel()
        fetchAllTask?.cancel()
        
        // Fetch both in parallel
        async let popular: () = fetchPopularDestinations()
        async let all: () = fetchAllDestinations()
        
        _ = await (popular, all)
    }
}
