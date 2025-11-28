// Safe Bank Account System (Classes + Concurrency + Actors + Error Handling)

import Foundation

enum BankError: Error {
    case insufficientFunds, unknownError
}

actor Account {
    var balance: Double = 1000 // initial balance
    
    func deposit(amount: Double) async {
        balance += amount
        print("Deposited: \(amount), Current balance: \(balance)")
    }
    
    func withdraw(amount: Double) async throws {
        guard amount <= balance else {
            throw BankError.insufficientFunds
        }
        balance -= amount
        print("Withdrew: \(amount), Current balance: \(balance)")
    }
    
    func currentBalance() async {
        print("Current Balance: \(balance)")
    }
}

let account = Account()

Task {
    await account.deposit(amount: 300)
    
    do {
        try await account.withdraw(amount: 200)
    } catch {
        print("Account1 Error: \(error)")
    }
}

Task {
    
    do {
        try await account.withdraw(amount: 500)
        try await account.withdraw(amount: 1500)
    } catch BankError.insufficientFunds {
        print("Account2 Error: Insufficient balance.")
    } catch {
        print("Account2 Error: \(error)")
    }
}

