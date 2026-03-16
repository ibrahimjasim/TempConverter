//
//  CelsiusConverter.swift
//  TempConverter
//
//  Created by Ibrahim Jasim Alsalih on 2026-03-16.
//


import Foundation

class CelsiusConverter {
    
    func degreesFahrenheit(degreesCelsius: Int) -> Int  {
        let tempF = 1.8 * Double(degreesCelsius) + 32
        
        return Int(tempF)
        
    }
    
}
