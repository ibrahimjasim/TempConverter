//
//  ViewController.swift
//  TempConverter
//
//  Created by Ibrahim Jasim Alsalih on 2026-03-16.
//

import UIKit

class ViewController: UIViewController,UIPickerViewDataSource, UIPickerViewDelegate {

    @IBOutlet weak var TempLabel: UILabel!
    
    let userDefaultsRowKey = "defaultKey"
    
    var tempValues = (-100...100).map { $0 }
    @IBOutlet weak var celciusPickerView: UIPickerView!
    let converter = CelsiusConverter()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        for index in -100...100 {
//            tempValues.append(index])
//        }
        
        let defaultRow = initialPickerRow()
        celciusPickerView.selectRow(defaultRow, inComponent: 0, animated: false)
        pickerView(celciusPickerView, didSelectRow: defaultRow, inComponent: 0)
        

        }

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return tempValues.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return "\(tempValues[row]) ℃"
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        //print("\(row) : \(tempValues[row])")
        
        let tempC = tempValues[row]
        let tempF = converter.degreesFahrenheit(degreesCelsius: tempC)
        
        
        TempLabel.text = "\(tempF) ℉"
        saveSelected(row: row)
    }
    
    
    func saveSelected(row: Int) {
        let defaults = UserDefaults.standard
        defaults.set(row, forKey: userDefaultsRowKey)
        defaults.synchronize()
    }
    
    func initialPickerRow() -> Int {
        let savedRow = UserDefaults.standard.object(forKey: userDefaultsRowKey) as? Int
        
        if let row = savedRow {
            return row
            
        } else {
            return tempValues.count / 2
        }
        
    }

}

