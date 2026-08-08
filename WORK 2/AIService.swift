import Foundation
import FoundationModels
import Observation

@Observable
class aIService {

    private let session = LanguageModelSession()

    func generateTrip(
        destination: String,
        days: String,
        budget: String
    ) async throws -> TravelPlan {

        let prompt = """
        You are Atlas, a helpful AI travel assistant.

        Create a travel plan for the user.

        Destination: \(destination)
        Number of days: \(days)
        Budget: \(budget) SGD

        Create:
        1. A day-by-day itinerary
        2. A packing list
        3. A budget breakdown
        4. Useful travel tips

        Make the recommendations practical and concise.
        """

        let response = try await session.respond(
            to: prompt,
            generating: TravelPlan.self
        )

        return response.content
    }
}
