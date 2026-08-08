import Foundation
import FoundationModels

@Generable
struct TravelPlan {

    @Guide(description: "A day-by-day travel itinerary")
    let itinerary: String

    @Guide(description: "A list of things the traveller should pack")
    let packingList: String

    @Guide(description: "A breakdown of how the travel budget could be spent")
    let budgetBreakdown: String

    @Guide(description: "Useful tips for the traveller")
    let travelTips: String
}
