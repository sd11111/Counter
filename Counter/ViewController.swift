//
//  ViewController.swift
//  Counter
//
//  Created by Semen Davydov on 27.06.2026.
//

import UIKit

class ViewController: UIViewController {

    private var counter: Int = 0
    @IBOutlet weak var labelCounter: UILabel!
    
    private func nowTimeDate() -> String {
        let now = Date()
        let formatter = DateFormatter()
        
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter.string(from: now)
    }

    
    @IBAction func plusButton(_ sender: Any) {
        counter += 1
        labelCounter.text = "\(counter)"
        textHistory.text += "\n[\(nowTimeDate())]: значение изменено на +1"
    }
    
    @IBAction func minusButton(_ sender: Any) {
        if counter > 0 {
            counter -= 1
            labelCounter.text = "\(counter)"
            textHistory.text += "\n[\(nowTimeDate())]: значение изменено на -1"
        } else {
            textHistory.text += "\n[\(nowTimeDate())]: попытка уменьшить значение счётчика ниже 0"
        }
    }
    
    @IBAction func resetButton(_ sender: Any) {
        counter = 0
        labelCounter.text = "\(counter)"
        textHistory.text += "\n[\(nowTimeDate())]: значение сброшено"
    }
    
    @IBOutlet weak var textHistory: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }


}

