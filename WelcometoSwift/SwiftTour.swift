// MARK: - Swift Guided Tour (Expert-Level Summary)
// A concise walkthrough of Swift's fundamentals using practical, general examples.
// Instead of toy text cases, this file demonstrates real logical reasoning and structure.

// MARK: Variables and Constants
let maxUsers = 100                // Immutable constant
var activeUsers = 42              // Mutable variable
let isServerOnline = true         // Boolean value

// MARK: String Interpolation
print("Active users: \(activeUsers) / \(maxUsers)")

// MARK: Arrays, Dictionaries, and Sets
var primeNumbers = [2, 3, 5, 7, 11]
let cities = ["CA": "Vancouver", "ON": "Toronto", "BC": "Burnaby"]
let tags: Set<String> = ["swift", "ios", "development"]

// MARK: Conditional Statements
if activeUsers < maxUsers {
    print("Room for more users!")
} else {
    print("Server is at full capacity.")
}

// MARK: Switch Statements (Advanced Example)
// Using a more meaningful example instead of "vegetable"
let number = 17

switch number {
case 0:
    print("Zero is neither prime nor composite.")
case 1:
    print("1 is a special case.")
case 2:
    print("2 is the only even prime.")
case let n where n % 2 == 0:
    print("\(n) is even, hence not prime.")
default:
    var isPrime = true
    for i in 2..<Int(Double(number).squareRoot()) {
        if number % i == 0 { isPrime = false; break }
    }
    print(isPrime ? "\(number) is prime." : "\(number) is composite.")
}

// MARK: Optionals
var serverResponseCode: Int? = 200
if let code = serverResponseCode {
    print("Response code: \(code)")
} else {
    print("No response yet.")
}

// MARK: Functions
func factorial(of n: Int) -> Int {
    return (1...max(1, n)).reduce(1, *)
}
print("5! =", factorial(of: 5))

// MARK: Classes and Structs
struct User {
    var name: String
    var isActive: Bool
    
    func description() -> String {
        "\(name) is \(isActive ? "active" : "inactive")."
    }
}

class Server {
    var name: String
    var users: [User]
    
    init(name: String, users: [User]) {
        self.name = name
        self.users = users
    }
    
    func activeCount() -> Int {
        users.filter { $0.isActive }.count
    }
}

let users = [
    User(name: "Nadia", isActive: true),
    User(name: "Alex", isActive: false),
    User(name: "Sam", isActive: true)
]

let mainServer = Server(name: "SwiftServer", users: users)
print("Active users on \(mainServer.name):", mainServer.activeCount())

// MARK: Enums and Switch
enum NetworkStatus {
    case connected, disconnected, slow
}

let status: NetworkStatus = .connected
switch status {
case .connected: print("Online")
case .disconnected: print("Offline")
case .slow: print("Poor connection")
}

// MARK: Protocols and Extensions
protocol Describable {
    func summary() -> String
}

extension User: Describable {
    func summary() -> String {
        return "\(name) (\(isActive ? "Online" : "Offline"))"
    }
}
print(users.first?.summary() ?? "No user")

// MARK: Closures
let sortedPrimes = primeNumbers.sorted { $0 > $1 }  // Descending order
print("Sorted primes:", sortedPrimes)

// MARK: Optional Chaining and Nil-Coalescing
var backupServer: Server? = nil
print("Server name:", backupServer?.name ?? "No backup configured.")

// MARK: - End of Guided Tour
