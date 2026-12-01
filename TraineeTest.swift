import Playgrounds
import Foundation



#Playground {
    
    struct Employee {
        let name: String?
        let age: Int
        let gender: String
        let salary: Int
        let isActive: String
    }
    let employees = [
        Employee(name: "Алексей", age: 25, gender: "Мужчина",salary: 150000, isActive: "Да"),
        Employee(name: nil, age: 30, gender: "Женщина", salary:180000, isActive: "Да"),
        Employee(name: "Мария", age: 22, gender: "Женщина", salary:90000, isActive: "Нет"),
        Employee(name: "Иван", age: 28, gender: "Мужчина", salary:170000, isActive: "Да"),
        Employee(name: "Екатерина", age: 35, gender: "Женщина",salary: 210000, isActive: "Нет")
    ]
//    func printEmployees() {
//        for employee in employees {
//            print(employee.name!)
//        }
//    }
//    printEmployees()
    
    
    // Проблема кода выше в том, что мы в employee.name! используем ! то есть говорим, что гарантируем значение, но в нашем списке emploees есть nil поэтому вызов функции упадет с ошибкой на второй записи.
    
    // Как исправить ошибку:
    // 1. Исправить ошибку можно 3-мя способами:
    //Способ 1
    func printEmployees1() {
        for employee in employees {
            print(employee.name ?? "Имя отсутствует")
        }
    }
    printEmployees1()
    //Способ 2
    func printEmployees2() {
        for employee in employees {
            if let name = employee.name {
                print(name)
            } else {
                print("Имя отсутствует")
            }
        }
    }
    printEmployees2()
    //Способ 3
    func printEmployees3() {
        for employee in employees {
            guard let name = employee.name else {
                print("Имя отсутствует")
                continue
            }

            print(name)
        }
    }
    printEmployees3()
    // Улучшения: стоит исправить сам struct, age:UInt8, gender сделаь Enum: case Мужчина case Женщина, salary по-скольку это финансы вероятнее лучше использовать Decimal или хотя бы Double, isActive это определенно bool значение.

    enum Gender: String {
        case male = "Мужчина"
        case female = "Женщина"
    }

    struct NewEmployee {
        let name: String?
        let age: UInt
        let gender: Gender
        let salary: Decimal
        let isActive: Bool
    }
    
    
    // ЗДАЧА 2
    
    enum TaskPriority: String {
        
        case low = "Низкий"
        case medium = "Обычный"
        case high = "Высокий"
    }
    
    enum TaskStatus: String {
        
        case isDone = "Завершена"
        case inProgress = "В процессе"
        case isNew = "Новая"
    }
    
    struct Task {
        let id: UUID
        let title: String
        let description: String
        let createdAt: Date
        let priority: TaskPriority
        var status: TaskStatus
        
        
        init(
            title: String,
            description: String,
            priority: TaskPriority
        ){
            self.id = UUID()
            self.title = title
            self.description = description
            self.createdAt = Date()
            self.priority = priority
            self.status = .isNew
            
        }
    }
    
    class TaskManager {
        var tasks: [Task] = []
        
        func addTask (
            title: String,
            description: String,
            priority: TaskPriority
        ) {
            let task = Task(title: title, description: description, priority: priority)
            tasks.append(task)
        }
        
        func deleteTask(id:UUID) {
            tasks.removeAll {$0.id == id}
        }
        
        func changeTaskStatus(id:UUID, newStatus: TaskStatus) {
            guard let index = tasks.firstIndex(where: {$0.id == id })
                    else {
                print("Task not found")
                return
            }
            tasks[index].status = newStatus
        }
        
        func getAllTasks() -> [Task] {
            return tasks
        }
        
        func getIsDoneTasks() -> [Task] {
            let isDoneTasks = tasks.filter({$0.status == .isDone})
            return isDoneTasks
        }
        
        func getPriorityTasks(priotity: TaskPriority) -> [Task] {
            return tasks.filter({$0.priority == priotity})
        }
        
        func getSortedTasks() -> [Task] {
            return tasks.sorted {$0.createdAt < $1.createdAt }
        }
    }

    
}
