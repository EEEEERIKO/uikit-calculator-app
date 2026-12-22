//
//  ViewController.swift
//  UIKitCalculator
//
//  Created by Erik Valencia Cardona on 22/12/26.
//

import UIKit

class ViewController: UIViewController {
    
    private let resultLabel = UILabel(frame: .zero)
    
    private var buttons: [UIButton] = []
    
    private var currentNumber: Double = 0
    private var previousNumber: Double = 0
    private var currentOperation: String?
    private var shouldResetDisplay = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupView()
        setupResultLabel()
        setupButtons()
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        guard let title = sender.currentTitle else {
            return
        }
        
        if let digit = Int(title), digit >= 0 && digit <= 9 {
            handleNumberInput(digit)
        } else if ["+", "−", "×", "÷"].contains(title) {
            handleOperation(title)
        } else if title == "=" {
            calculate()
        } else if title == "C" {
            clearCalculator()
        }
    }
    
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        title = "Calculator"
    }
    
    private func setupResultLabel() {
        resultLabel.frame = CGRect(
            x: 20,
            y: 150,
            width: view.bounds.width - 49,
            height: 100
        )
        
        resultLabel.text = "0"
        resultLabel.font = .systemFont(ofSize: 48, weight: .light)
        resultLabel.textAlignment = .right
        resultLabel.textColor = .label
        resultLabel.backgroundColor = .secondarySystemBackground
        resultLabel.layer.cornerRadius = 12
        resultLabel.clipsToBounds = true
        
        view.addSubview(resultLabel)
    }
    
    
    private func createButton(
        title: String,
        frame: CGRect,
        backgroundColor: UIColor
    ) -> UIButton {
        let button = UIButton(frame: frame)
        
        button.setTitle(title, for: .normal)
        button.setTitleColor(.label, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 28, weight: .medium)
        button.backgroundColor = backgroundColor
        button.layer.cornerRadius = 12
        
        view.addSubview(button)
        
        return button
        
        
    }
    
    
    private func setupButtons() {
        
        let buttonTitles = [
            "7", "8", "9", "÷",
            "4", "5", "6", "×",
            "1", "2", "3", "−",
            "C", "0", "=", "+"
        ]
        
        let columns = 4
        let buttonWidth: CGFloat = 75
        let buttonHeight: CGFloat = 65
        let spacing: CGFloat = 10
        
        let startX: CGFloat = 20
        let startY: CGFloat = 300
        
        for (index, title) in buttonTitles.enumerated() {
            
            let row = index / columns
            let column = index % columns
            
            let x = startX + CGFloat(column) * (buttonWidth + spacing)
            let y = startY + CGFloat(row) * (buttonHeight + spacing)
            
            let frame = CGRect(
                x: x,
                y: y,
                width: buttonWidth,
                height: buttonHeight
            )
            
            let isOperator = ["÷", "×", "−", "+", "="].contains(title)
            
            let color: UIColor = isOperator ? .systemOrange: .secondarySystemBackground

            let button = createButton(
                title: title,
                frame: frame,
                backgroundColor: color
            )
            
            button.addTarget(
                self,
                action: #selector(buttonTapped(_:)),
                for: .touchUpInside
            )
            
            buttons.append(button)
        }
        
        
    }
    
    
    private func handleNumberInput(_ digit: Int) {
        
        let currentText = resultLabel.text ?? "0"
        
        if shouldResetDisplay {
            resultLabel.text = String(digit)
            shouldResetDisplay = false
        } else {
            resultLabel.text = currentText == "0" ? String(digit) : currentText + String(digit)
        }
        
        currentNumber = Double(resultLabel.text ?? "0") ?? 0
    }
    
    
    private func handleOperation(_ operation: String) {
        
        previousNumber = currentNumber
        currentOperation = operation
        
        resultLabel.text = "0"
        shouldResetDisplay = true
    }
    
    private func calculate() {
        var result: Double = 0
        
        switch currentOperation {
            
        case "+":
            result = previousNumber + currentNumber
            
        case "−":
            result = previousNumber - currentNumber
            
        case "×":
            result = previousNumber * currentNumber
            
        case "÷":
            guard currentNumber != 0 else {
                resultLabel.text = "Error"
                currentNumber = 0
                previousNumber = 0
                shouldResetDisplay = true
                currentOperation = nil
                return
            }
            
            result = previousNumber / currentNumber
            
        default:
            return
        }
        
        resultLabel.text = formatResult(result)
        currentNumber = result
        currentOperation = nil
        shouldResetDisplay = true
    }
    
    private func formatResult(_ result: Double) -> String {
        
        if result.isFinite,
           result.rounded() == result {
            return String(Int(result))
        }
        
        return String(result)
    }
    
    private func clearCalculator() {
        currentNumber = 0
        previousNumber = 0
        currentOperation = nil
        shouldResetDisplay = true
        
        resultLabel.text = "0"
    }

}

