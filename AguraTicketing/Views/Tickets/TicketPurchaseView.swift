//
//  TicketPurchaseView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI
import Combine

struct TicketPurchaseView: View {
    let event: Event
    let ticketCategories: [TicketCategory]
    
    @State private var selectedCategory: TicketCategory?
    @State private var quantity: Int = 1
    @State private var ticketNames: [String] = []
    @State private var paymentMethod: String = "mobile_money"
    @State private var showPaymentDetails = false
    @State private var isProcessing = false
    @State private var errorMessage: String?
    
    @Environment(\.dismiss) var dismiss
    @StateObject private var ticketsViewModel = TicketsViewModel()
    private var cancellables = Set<AnyCancellable>()
    
    var body: some View {
        NavigationView {
            Form {
                // Event info
                Section {
                    Text(event.title)
                        .font(.headline)
                    Text(event.formattedStartDate)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                // Ticket category selection
                Section(header: Text("Select Ticket Category")) {
                    ForEach(ticketCategories) { category in
                        Button(action: {
                            selectedCategory = category
                        }) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(category.name)
                                        .foregroundColor(.primary)
                                    if let description = category.description {
                                        Text(description)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                Spacer()
                                VStack(alignment: .trailing) {
                                    Text("RWF \(Int(category.price))")
                                        .foregroundColor(.primary)
                                    Text("\(category.availableQuantity) available")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                if selectedCategory?.id == category.id {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                    }
                }
                
                // Quantity
                if selectedCategory != nil {
                    Section(header: Text("Quantity")) {
                        Stepper("\(quantity) ticket(s)", value: $quantity, in: 1...(selectedCategory?.maxQuantityPerPurchase ?? 10))
                        Text("Total: RWF \(Int((selectedCategory?.price ?? 0) * Double(quantity)))")
                            .font(.headline)
                    }
                    
                    // Payment method
                    Section(header: Text("Payment Method")) {
                        Picker("Payment Method", selection: $paymentMethod) {
                            Text("Mobile Money").tag("mobile_money")
                            Text("Card").tag("card")
                            Text("Bank Transfer").tag("bank")
                        }
                    }
                    
                    // Purchase button
                    Section {
                        Button(action: handlePurchase) {
                            HStack {
                                if isProcessing {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                }
                                Text("Purchase Tickets")
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .disabled(isProcessing || selectedCategory == nil)
                    }
                }
            }
            .navigationTitle("Purchase Tickets")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert("Error", isPresented: .constant(errorMessage != nil)) {
                Button("OK") {
                    errorMessage = nil
                }
            } message: {
                if let errorMessage = errorMessage {
                    Text(errorMessage)
                }
            }
        }
    }
    
    private func handlePurchase() {
        guard let category = selectedCategory else { return }
        
        isProcessing = true
        errorMessage = nil
        
        let request = PurchaseTicketRequest(
            eventId: event.id,
            ticketCategoryId: category.id,
            quantity: quantity,
            seatIds: nil,
            ticketNames: ticketNames.isEmpty ? nil : ticketNames,
            paymentMethod: paymentMethod,
            paymentDetails: nil
        )
        
        ticketsViewModel.purchaseTicket(request)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    isProcessing = false
                    if case .failure(let error) = completion {
                        errorMessage = error.errorDescription
                    }
                },
                receiveValue: { _ in
                    dismiss()
                }
            )
            .store(in: &cancellables)
    }
}

