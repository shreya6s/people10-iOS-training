//
//  User+CoreDataProperties.swift
//  TaskManagerApp
//
//  Created by Shreya Sunil on 25/11/25.
//
//

public import Foundation
public import CoreData


public typealias UserCoreDataPropertiesSet = NSSet

extension User {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<User> {
        return NSFetchRequest<User>(entityName: "User")
    }

    @NSManaged public var id: String?
    @NSManaged public var username: String?
    @NSManaged public var dob: Date?
    @NSManaged public var email: String?
    @NSManaged public var createdAt: Date?

}

extension User : Identifiable {

}
