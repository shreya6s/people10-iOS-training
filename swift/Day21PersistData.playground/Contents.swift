import UIKit
import Foundation

// Save data
UserDefaults.standard.set("Ramya", forKey: "username")
UserDefaults.standard.set(true, forKey: "isLoggedIn")

// Retrieve data
let username = UserDefaults.standard.string(forKey: "username")
let loggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")

// Remove data
UserDefaults.standard.removeObject(forKey: "username")



//////////////
///
///

import KeychainAccess

let keychain = Keychain(service: "com.example.myapp")

// Save
try? keychain.set("my_secret_token", key: "authToken")

// Retrieve
let token = try? keychain.get("authToken")

// Delete
try? keychain.remove("authToken")




//////////


func saveTextFile() {
    let text = "Hello from iOS"
    if let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
        let fileURL = dir.appendingPathComponent("example.txt")
        try? text.write(to: fileURL, atomically: true, encoding: .utf8)
    }
}

func readTextFile() {
    if let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
        let fileURL = dir.appendingPathComponent("example.txt")
        if let text = try? String(contentsOf: fileURL, encoding: .utf8) {
            print("Saved Text: \(text)")
        }
    }
}




///
///


let person = ["name": "Ramya", "age": 25] as [String : Any]
let plistURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!.appendingPathComponent("UserData.plist")

// Save
if let data = try? PropertyListSerialization.data(fromPropertyList: person, format: .xml, options: 0) {
    try? data.write(to: plistURL)
}

// Read
if let data = try? Data(contentsOf: plistURL),
   let result = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any] {
    print(result["name"] ?? "")
}

/////
///
///

import SQLite

let db = try Connection("path_to_db.sqlite3")
let users = Table("users")
let name = Expression<String>("name")

try db.run(users.create { t in
    t.column(name)
})
try db.run(users.insert(name <- "Ramya"))
