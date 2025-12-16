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
    @State private var showSuccess = false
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
                                            Button(action: {
                                                if quantity > 1 {
                                                    withAnimation {
                                                        quantity -= 1
                                                    }
                                                }
                                            }) {
                                                Image(systemName: "minus.circle.fill")
                                                    .font(.system(size: 28))
                                                    .foregroundColor(quantity > 1 ? Theme.primaryColor : Theme.textTertiary)
                                            }
                                            .disabled(quantity <= 1)
                                            
                                            Text("\(quantity)")
                                                .font(Theme.Typography.title2)
                                                .foregroundColor(Theme.textPrimary)
                                                .fontWeight(.semibold)
                                                .frame(minWidth: 50)
                                            
                                            Button(action: {
                                                if quantity < (selectedCategory?.maxQuantityPerPurchase ?? 10) {
                                                    withAnimation {
                                                        quantity += 1
                                                    }
                                                }
                                            }) {
                                                Image(systemName: "plus.circle.fill")
                                                    .font(.system(size: 28))
                                                    .foregroundColor(quantity < (selectedCategory?.maxQuantityPerPurchase ?? 10) ? Theme.primaryColor : Theme.textTertiary)
                                            }
                                            .disabled(quantity >= (selectedCategory?.maxQuantityPerPurchase ?? 10))
                                            
                                            Spacer()
                                            
                                            Text("\(quantity) ticket(s)")
                                                .font(Theme.Typography.body)
                                                .foregroundColor(Theme.textSecondary)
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
                                VStack(spacing: Theme.Spacing.sm) {
                                    PrimaryButton(
                                        title: "Purchase Tickets",
                                        action: handlePurchase,
                                        isLoading: isProcessing,
                                        isDisabled: selectedCategory == nil || quantity < 1
                                    )
                                    
                                    if selectedCategory != nil {
                                        Text("Total: RWF \(Int((selectedCategory?.price ?? 0) * Double(quantity)))")
                                            .font(Theme.Typography.title3)
                                            .foregroundColor(Theme.primaryColor)
                                            .fontWeight(.bold)
                                    }
                                }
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
            .overlay(
                Group {
                    if showSuccess {
                        ZStack {
                            Color.black.opacity(0.4)
                                .ignoresSafeArea()
                            
                            VStack(spacing: Theme.Spacing.md) {
                                Image(systemName: "checkmark.circle.fill")
                                    .font(.system(size: 60))
                                    .foregroundColor(Theme.successColor)
                                
                                Text("Purchase Successful!")
                                    .font(Theme.Typography.title2)
                                    .foregroundColor(Theme.textPrimary)
                                
                                Text("Your tickets have been purchased")
                                    .font(Theme.Typography.subheadline)
                                    .foregroundColor(Theme.textSecondary)
                            }
                            .padding(Theme.Spacing.xl)
                            .background(Theme.cardBackground)
                            .cornerRadius(Theme.CornerRadius.xlarge)
                            .shadow(color: Theme.cardShadow, radius: 20, x: 0, y: 10)
                            .padding(Theme.Spacing.xl)
                        }
                    }
                }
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
                receiveValue: { [weak self] ticket in
                    self?.showSuccess = true
                    // Dismiss after showing success
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        self?.dismiss()
                    }
                }
            )
            .store(in: &cancellables)
    }
}

