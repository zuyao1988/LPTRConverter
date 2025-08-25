//
//  CustomFunction.swift
//  LOTRConverter17
//
//  Created by tyaolee on 21/6/2024.
//

import Foundation

class CustomFunction {
    static func getCSDSDomain(_ brandID: String,
                              serviceName: String,
                              completion: @escaping (_ domain: String) -> Void,
                              failure: @escaping (_ error: NSError) -> Void) {
        let error = NSError(domain: "com.example.error", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to get domain"])
        failure(error)
        
        return
    }
}

func blabla() {
    print("bla bla bla")
}
