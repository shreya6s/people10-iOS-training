//
//  Person+CoreDataProperties.swift
//  Day24SchoolSystem
//
//  Created by Shreya Sunil on 18/11/25.
//
//

public import Foundation
public import CoreData


public typealias PersonCoreDataPropertiesSet = NSSet

extension Person {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Person> {
        return NSFetchRequest<Person>(entityName: "Person")
    }

    @NSManaged public var name: String?
    @NSManaged public var age: Int16
    @NSManaged public var gender: String?

}

extension Person : Identifiable {

}
