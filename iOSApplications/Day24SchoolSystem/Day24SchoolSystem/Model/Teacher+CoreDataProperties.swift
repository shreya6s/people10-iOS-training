//
//  Teacher+CoreDataProperties.swift
//  Day24SchoolSystem
//
//  Created by Shreya Sunil on 18/11/25.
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

}
