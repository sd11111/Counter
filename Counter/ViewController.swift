//
//  ViewController.swift
//  Counter
//
//  Created by Semen Davydov on 27.06.2026.
//

import UIKit

final class ViewController: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet private weak var textHistory: UITextView!
    @IBOutlet private weak var labelCounter: UILabel!
    
    // MARK: - Properties
    private var currentCounterValue: Int = 0
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter
    }()
    
    // MARK: - IBActions
    @IBAction private func didTapPlusButton(_ sender: Any) {
        currentCounterValue += 1
        labelCounter.text = "\(currentCounterValue)"
        textHistory.text += "\n[\(dateFormatter.string(from: Date()))]: значение изменено на +1"
    }
    
    @IBAction private func didTapMinusButton(_ sender: Any) {
        if currentCounterValue > 0 {
            currentCounterValue -= 1
            labelCounter.text = "\(currentCounterValue)"
            textHistory.text += "\n[\(dateFormatter.string(from: Date()))]: значение изменено на -1"
        } else {
            textHistory.text += "\n[\(dateFormatter.string(from: Date()))]: попытка уменьшить значение счётчика ниже 0"
        }
    }
    
    @IBAction private func didTapResetButton(_ sender: Any) {
        currentCounterValue = 0
        labelCounter.text = "\(currentCounterValue)"
        textHistory.text += "\n[\(dateFormatter.string(from: Date()))]: значение сброшено"
    }


}

