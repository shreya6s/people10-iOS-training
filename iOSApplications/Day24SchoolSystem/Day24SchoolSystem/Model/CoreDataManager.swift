import CoreData
import UIKit

// Singleton
class CoreDataManager {

    static let shared = CoreDataManager()

    let context: NSManagedObjectContext

    private init() {
        context = (UIApplication.shared.delegate as! AppDelegate)
            .persistentContainer.viewContext
    }

    func saveContext() {
        do {
            try context.save()
        } catch {
            print("❌ Error saving: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Add Student
    func addStudent(name: String, age: Int16, gender: String, rollNo: String) {
        let student = Student(context: context)
        student.name = name
        student.age = age
        student.gender = gender
        student.rollNo = rollNo
        saveContext()
    }

    // MARK: - Fetch Students
    func fetchStudents() -> [Student] {
        let request: NSFetchRequest<Student> = Student.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("❌ Error fetching students: \(error.localizedDescription)")
            return []
        }
    }

    // MARK: - Add Teacher
    func addTeacher(name: String, age: Int16, gender: String, empID: String) {
        let teacher = Teacher(context: context)
        teacher.name = name
        teacher.age = age
        teacher.gender = gender
        teacher.empID = empID
        saveContext()
    }

    // MARK: - Fetch Teachers
    func fetchTeachers() -> [Teacher] {
        let request: NSFetchRequest<Teacher> = Teacher.fetchRequest()
        do {
            return try context.fetch(request)
        } catch {
            print("❌ Error fetching teachers: \(error.localizedDescription)")
            return []
        }
    }
    
    // MARK: - Delete Student
    func deleteStudent(_ student: Student) {
        context.delete(student)
        saveContext()
    }
    
    // MARK: - Delete Teacher
    func deleteTeacher(_ teacher: Teacher) {
        context.delete(teacher)
        saveContext()
    }


}
