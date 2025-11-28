//
//  Student+CoreDataProperties.swift
//  Day25SchoolSystem2
//
//  Created by Shreya Sunil on 19/11/25.
//
//

public import Foundation
public import CoreData


public typealias StudentCoreDataPropertiesSet = NSSet

extension Student {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Student> {
        return NSFetchRequest<Student>(entityName: "Student")
    }

    @NSManaged public var rollNo: String?
    @NSManaged public var person: Person?

}
