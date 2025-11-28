import Cocoa

enum Loginerror: Error {
    case usernameEmpty
    case inavlidPassword
}

func authenticate(username: String, password: String) throws -> Bool {
    if username.isEmpty {
        throw Loginerror.usernameEmpty
    }
    if password.count < 6 {
        throw Loginerror.inavlidPassword
    }
    return true
}

do {
    let auth = try authenticate(username: "shreya", password: "123")
    if auth {
        print("Login Successful")
    }
}
catch Loginerror.usernameEmpty {
    print("Error: Username is empty!")
}
catch Loginerror.inavlidPassword {
    print("Error: Invalid password!")
}

if let auth2 = try? authenticate(username: "", password: "123456789") {
    print("Login success!")
}
else {
    print("Error: Invalid username or password!")
}

