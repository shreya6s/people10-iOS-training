//
//  Teacher+CoreDataProperties.swift
//  Day25SchoolSystem2
//
//  Created by Shreya Sunil on 19/11/25.
//
//

public import Foundation
public import CoreData


public typealias TeacherCoreDataPropertiesSet = NSSet

extension Teacher {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Teacher> {
        return NSFetchRequest<Teacher>(entityName: "Teacher")
    }

    @NSManaged public var empID: String?
    @NSManaged public var person: Person?

}
