import CoreData
import UIKit

class CoreDataManager {

    static let shared = CoreDataManager()
    private init() {}

    let context = (UIApplication.shared.delegate as! AppDelegate)
        .persistentContainer.viewContext

    // MARK: SAVE
    func save() {
        if context.hasChanges {
            try? context.save()
        }
    }

    // MARK: FETCH
    func fetchStudents() -> [Student] {
        let request: NSFetchRequest<Student> = Student.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }

    func fetchTeachers() -> [Teacher] {
        let request: NSFetchRequest<Teacher> = Teacher.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }

    // MARK: CREATE STUDENT
    func createStudent(name: String, age: Int16, gender: String, rollNo: String) {

        // Person
        let person = Person(context: context)
        person.name = name
        person.age = age
        person.gender = gender

        // Student
        let student = Student(context: context)
        student.rollNo = rollNo
        student.person = person

        save()
    }

    // MARK: CREATE TEACHER
    func createTeacher(name: String, age: Int16, gender: String, empID: String) {

        // Person
        let person = Person(context: context)
        person.name = name
        person.age = age
        person.gender = gender

        // Teacher
        let teacher = Teacher(context: context)
        teacher.empID = empID
        teacher.person = person

        save()
    }

    // MARK: DELETE STUDENT
    func deleteStudent(_ student: Student) {
        if let person = student.person {
            context.delete(person)
        }
        save()
    }

    // MARK: DELETE TEACHER
    func deleteTeacher(_ teacher: Teacher) {
        if let person = teacher.person {
            context.delete(person)
        }
        save()
    }
    
    // MARK: UPDATE STUDENT
    func updateStudent(_ student: Student,
                       name: String,
                       age: Int16,
                       gender: String,
                       rollNo: String) {
        
        student.person?.name = name
        student.person?.age = age
        student.person?.gender = gender
        student.rollNo = rollNo
        
        save()
    }
    
    // MARK: UPDATE TEACHER

    func updateTeacher(_ teacher: Teacher,
                       name: String,
                       age: Int16,
                       gender: String,
                       empID: String) {
        
        teacher.person?.name = name
        teacher.person?.age = age
        teacher.person?.gender = gender
        teacher.empID = empID
        
        save()
    }

}
