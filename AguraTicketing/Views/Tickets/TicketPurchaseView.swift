//
//  TicketPurchaseView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  View for purchasing tickets with category selection and payment
//

import SwiftUI
import Combine

/// View for purchasing tickets for an event
/// Handles category selection, quantity, and payment processing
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
    @State private var cancellables = Set<AnyCancellable>()
    
    @Environment(\.dismiss) var dismiss
    @StateObject private var ticketsViewModel = TicketsViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        // Event info card
                        CardView {
                            VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                                Text(event.title)
                                    .font(Theme.Typography.headline)
                                    .foregroundColor(Theme.textPrimary)
                                
                                Text(event.formattedStartDate)
                                    .font(Theme.Typography.subheadline)
                                    .foregroundColor(Theme.textSecondary)
                            }
                        }
                        .padding(.horizontal, Theme.Spacing.md)
                        .padding(.top, Theme.Spacing.md)
                        
                        // Ticket category selection
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            Text("Select Ticket Category")
                                .font(Theme.Typography.title3)
                                .foregroundColor(Theme.textPrimary)
                                .padding(.horizontal, Theme.Spacing.md)
                            
                            ForEach(ticketCategories) { category in
                                Button(action: {
                                    withAnimation {
                                        selectedCategory = category
                                    }
                                }) {
                                    CardView {
                                        HStack {
                                            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                                                Text(category.name)
                                                    .font(Theme.Typography.headline)
                                                    .foregroundColor(Theme.textPrimary)
                                                
                                                if let description = category.description {
                                                    Text(description)
                                                        .font(Theme.Typography.caption)
                                                        .foregroundColor(Theme.textSecondary)
                                                }
                                            }
                                            
                                            Spacer()
                                            
                                            VStack(alignment: .trailing, spacing: Theme.Spacing.xs) {
                                                Text("RWF \(Int(category.price))")
                                                    .font(Theme.Typography.title3)
                                                    .foregroundColor(Theme.primaryColor)
                                                    .fontWeight(.bold)
                                                
                                                Text("\(category.availableQuantity) available")
                                                    .font(Theme.Typography.caption)
                                                    .foregroundColor(Theme.textSecondary)
                                            }
                                            
                                            if selectedCategory?.id == category.id {
                                                Image(systemName: "checkmark.circle.fill")
                                                    .foregroundColor(Theme.primaryColor)
                                                    .font(.system(size: 24))
                                            }
                                        }
                                    }
                                    .overlay(
                                        RoundedRectangle(cornerRadius: Theme.CornerRadius.large)
                                            .stroke(selectedCategory?.id == category.id ? Theme.primaryColor : Color.clear, lineWidth: 2)
                                    )
                                }
                                .padding(.horizontal, Theme.Spacing.md)
                            }
                        }
                        .padding(.top, Theme.Spacing.md)
                        
                        // Quantity and Payment
                        if selectedCategory != nil {
                            VStack(spacing: Theme.Spacing.md) {
                                CardView {
                                    VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                                        Text("Quantity")
                                            .font(Theme.Typography.headline)
                                            .foregroundColor(Theme.textPrimary)
                                        
                                        HStack {
                                            Stepper("", value: $quantity, in: 1...(selectedCategory?.maxQuantityPerPurchase ?? 10))
                                            Text("\(quantity) ticket(s)")
                                                .font(Theme.Typography.body)
                                                .foregroundColor(Theme.textPrimary)
                                        }
                                        
                                        Divider()
                                            .background(Theme.secondaryBackground)
                                        
                                        HStack {
                                            Text("Total:")
                                                .font(Theme.Typography.body)
                                                .foregroundColor(Theme.textSecondary)
                                            Spacer()
                                            Text("RWF \(Int((selectedCategory?.price ?? 0) * Double(quantity)))")
                                                .font(Theme.Typography.title2)
                                                .foregroundColor(Theme.primaryColor)
                                                .fontWeight(.bold)
                                        }
                                    }
                                }
                                .padding(.horizontal, Theme.Spacing.md)
                                
                                CardView {
                                    VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                                        Text("Payment Method")
                                            .font(Theme.Typography.headline)
                                            .foregroundColor(Theme.textPrimary)
                                        
                                        Picker("Payment Method", selection: $paymentMethod) {
                                            Text("Mobile Money").tag("mobile_money")
                                            Text("Card").tag("card")
                                            Text("Bank Transfer").tag("bank")
                                        }
                                        .pickerStyle(SegmentedPickerStyle())
                                    }
                                }
                                .padding(.horizontal, Theme.Spacing.md)
                                
                                // Purchase button
                                PrimaryButton(
                                    title: "Purchase Tickets",
                                    action: handlePurchase,
                                    isLoading: isProcessing,
                                    isDisabled: selectedCategory == nil
                                )
                                .padding(.horizontal, Theme.Spacing.md)
                                .padding(.bottom, Theme.Spacing.xl)
                            }
                        }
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
                    .foregroundColor(Theme.primaryColor)
                }
            }
            .errorAlert(
                errorMessage: Binding(
                    get: { errorMessage },
                    set: { errorMessage = $0 }
                )
            )
        }
    }
    
    /// Handles ticket purchase process
    /// Creates purchase request and processes payment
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
                receiveCompletion: { [weak self] completion in
                    self?.isProcessing = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.errorDescription
                    }
                },
                receiveValue: { [weak self] _ in
                    self?.dismiss()
                }
            )
            .store(in: &cancellables)
    }
}

