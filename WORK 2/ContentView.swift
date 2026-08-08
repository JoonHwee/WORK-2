import SwiftUI
import MapKit

struct ContentView: View {

    @State private var destination = ""
    @State private var days = ""
    @State private var budget = ""

    @State private var result: TravelPlan?
    @State private var loading = false

    @State private var cameraPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 1.3521, longitude: 103.8198),
            span: MKCoordinateSpan(latitudeDelta: 20, longitudeDelta: 20)
        )
    )

    let ai = aIService()

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(spacing: 20) {

                    Map(position: $cameraPosition)
                        .frame(height: 280)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .padding(.horizontal)

                    Text("✈️ VoyageAI")
                        .font(.largeTitle)
                        .bold()

                    Text("Plan your next adventure with Atlas")
                        .foregroundStyle(.secondary)

                    TextField("Destination", text: $destination)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)

                    TextField("Number of Days", text: $days)
                        .keyboardType(.numberPad)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)

                    TextField("Budget (SGD)", text: $budget)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)

                    Button {

                        Task {

                            loading = true

                            do {

                                result = try await ai.generateTrip(
                                    destination: destination,
                                    days: days,
                                    budget: budget
                                )

                            } catch {

                                print(error)

                            }

                            loading = false

                        }

                    } label: {

                        Text("Ask Atlas ✨")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(15)

                    }
                    .padding(.horizontal)

                    if loading {

                        ProgressView("Atlas is planning your trip...")
                            .padding()

                    }

                    if let trip = result {

                        VStack(alignment: .leading, spacing: 20) {

                            Group {

                                Text("🗺️ Itinerary")
                                    .font(.title2)
                                    .bold()

                                Text(trip.itinerary)

                            }

                            Divider()

                            Group {

                                Text("🎒 Packing List")
                                    .font(.title2)
                                    .bold()

                                Text(trip.packingList)

                            }

                            Divider()

                            Group {

                                Text("💰 Budget Breakdown")
                                    .font(.title2)
                                    .bold()

                                Text(trip.budgetBreakdown)

                            }

                            Divider()

                            Group {

                                Text("💡 Travel Tips")
                                    .font(.title2)
                                    .bold()

                                Text(trip.travelTips)

                            }

                        }
                        .padding()
                        .background(.thinMaterial)
                        .cornerRadius(20)
                        .padding()

                    }

                }
                .padding(.top)

            }
            .navigationTitle("VoyageAI")

        }

    }
}

#Preview {
    ContentView()
}
