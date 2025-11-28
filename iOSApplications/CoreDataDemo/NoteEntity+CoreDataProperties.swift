//
//  NoteEntity+CoreDataProperties.swift
//  CoreDataDemo
//
//  Created by Shreya Sunil on 18/11/25.
//
//

public import Foundation
public import CoreData


public typealias NoteEntityCoreDataPropertiesSet = NSSet

extension NoteEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<NoteEntity> {
        return NSFetchRequest<NoteEntity>(entityName: "NoteEntity")
    }

    @NSManaged public var text: String?
    @NSManaged public var date: Date?

}

extension NoteEntity : Identifiable {

}
