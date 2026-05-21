//
//  String+Extension.swift
//  ToDoList
//
//  Created by Siyaa Dahiya on 21/05/26.
//


extension String {
    var isEmptyOrWhitespace: Bool {
        return isEmpty || trimmed().isEmpty
    }
    
    func trimmed() -> String {
        return trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
