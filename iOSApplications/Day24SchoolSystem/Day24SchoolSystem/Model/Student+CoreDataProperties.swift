//
//  Student+CoreDataProperties.swift
//  Day24SchoolSystem
//
//  Created by Shreya Sunil on 18/11/25.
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

}
