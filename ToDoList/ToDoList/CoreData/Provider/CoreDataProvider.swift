//
//  CoreDataProvider.swift
//  ToDoList
//
//  Created by Siyaa Dahiya on 21/05/26.
//


import CoreData

class CoreDataProvider {
    
    var persistentContainer: NSPersistentContainer
    
    var viewContext: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    static var preview: CoreDataProvider = {
        let provider = CoreDataProvider(inMemory: true)
        let viewContext = provider.viewContext
        
        for i in 0..<20 {
            let item = ToDoItem(context: viewContext)
            item.title = "Item \(i)"
            item.isCompleted = i % 2 == 0 ? true : false
            
            do {
                try viewContext.save()
            } catch {
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
        return provider
    }()
    
    init(inMemory: Bool = false) {
        persistentContainer = NSPersistentContainer(name: "ToDoList")
        
        if inMemory {
            persistentContainer.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        
        persistentContainer.loadPersistentStores { (_ , error) in
            if let error = error as NSError? {
                fatalError("Core Data Provider Initialisation failed with error \(error), \(error.userInfo)")
            }
        }
        
    }
    
    
}
