//
//  ViewController.swift
//  Blood test
//
//  Created by Leta on 16.10.25.
//

import UIKit


var history: String = ""

class ViewController: UIViewController {
    
    @IBOutlet weak var label: UILabel!
    
    @IBOutlet weak var points: UIStackView!
    
    @IBOutlet weak var erNumber: UITextField!
    
    @IBOutlet weak var gemNumber: UITextField!
    
    @IBOutlet weak var leiNumber: UITextField!
    
    @IBOutlet weak var trombNumber: UITextField!
    
    @IBOutlet weak var soeNumber: UITextField!
    
    @IBOutlet weak var clearButton: UIButton!
    
    @IBOutlet weak var addButton: UIButton!
    
    @IBOutlet weak var textView: UITextView!
    
    @IBOutlet weak var openHistory: UIButton!
    
   
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    

    
    
    @IBAction func clearFields(_ sender: Any) {
        erNumber.text = ""
        erNumber.textColor = .black
        gemNumber.text = ""
        gemNumber.textColor = .black
        leiNumber.text = ""
        leiNumber.textColor = .black
        trombNumber.text = ""
        trombNumber.textColor = .black
        soeNumber.text = ""
        soeNumber.textColor = .black
        textView.text = ""
    }
    
    
    @IBAction func addDidTap(_ sender: Any) {
        validateField(erNumber, normalRange: 3.8...5.0)
        validateField(gemNumber, normalRange: 120...150)
        validateField(leiNumber, normalRange: 4.0...9.0)
        validateField(trombNumber, normalRange: 180.0...320.0)
        validateField(soeNumber, normalRange: 1.0...10.0)
    }

    private func validateField(_ textField: UITextField, normalRange: ClosedRange<Double>) {
        guard let text = textField.text,
              !text.isEmpty,
              let value = Double(text) else {
            textField.text = "Неизвестно"
            textField.textColor = .black
            return
        }
        
        switch value {
        case normalRange:
            textField.textColor = .green
        default:
            textField.textColor = .red
        }
    
        
        let date = DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short)
        
        
        textView.text = "\n Дата: \(date)     \n Эритроциты: \(erNumber.text ?? "Неизвестно"),\n Гемоглобин:  \(gemNumber.text ?? "Неизвестно"),\n Лейкоциты: \(leiNumber.text ?? "Неизвестно"),\n Тромбоциты: \(trombNumber.text ?? "Неизвестно"),\n СОЭ: \(soeNumber.text ?? "Неизвестно") \n" + textView.text
        
        
        
        history = textView.text + history
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showSecondScreen" {
            if let secondVC = segue.destination as? secondViewController {
               
                secondVC.historySecondVC = history
            }
        }
    }
    
}
