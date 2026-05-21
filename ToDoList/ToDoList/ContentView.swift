//
//  ContentView.swift
//  ToDoList
//
//  Created by Siyaa Dahiya on 21/05/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @State var title: String = ""
    @Environment(\.managedObjectContext) private var viewContext
    
    
    private var isFormValid: Bool {
        !title.isEmptyOrWhitespace
    }
    
    private func saveToDoItem() {
        
        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
    }
    
    var body: some View {
        VStack {
            TextField("Title", text: $title)
                .textFieldStyle(.roundedBorder)
                .onSubmit {
                    if isFormValid {
                        saveToDoItem()
                    }
                }
            
            List {
                Section("Pending List") {
                    
                }
                
                Section("Completed List") {
                    
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("ToDoList")
    }
}

#Preview {
    NavigationStack {
        ContentView()
            .environment(\.managedObjectContext, CoreDataProvider.preview.viewContext)
    }
        
}
