//
//  ViewController.swift
//  DateTimerApp
//
//  Created by Altair on 02.09.2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var firstDateLabel: UILabel!
    @IBOutlet weak var secondDateLabel: UILabel!
    
    var firstDate = Date()
    var secondDate: Date = {
        // По умолчанию вторая дата на 1 день позже текущей
        return Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
    }()
    
    private let formatter: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "dd MMMM yyyy, EEE HH:mm"
        return f
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateDateLabels()
        
        // Добавляем жесты для выбора дат
        let firstDateTap = UITapGestureRecognizer(target: self, action: #selector(selectFirstDate))
        firstDateLabel.isUserInteractionEnabled = true
        firstDateLabel.addGestureRecognizer(firstDateTap)
        
        let secondDateTap = UITapGestureRecognizer(target: self, action: #selector(selectSecondDate))
        secondDateLabel.isUserInteractionEnabled = true
        secondDateLabel.addGestureRecognizer(secondDateTap)
    }
    
    private func updateDateLabels() {
        firstDateLabel.text = formatter.string(from: firstDate)
        secondDateLabel.text = formatter.string(from: secondDate)
    }
    
    @objc private func selectFirstDate() {
        showDatePicker(for: .firstDate)
    }
    
    @objc private func selectSecondDate() {
        showDatePicker(for: .secondDate)
    }
    
    private enum DateType {
        case firstDate
        case secondDate
    }
    
    private func showDatePicker(for dateType: DateType) {
        let alert = UIAlertController(title: dateType == .firstDate ? "Выберите первую дату" : "Выберите вторую дату", message: "\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
        
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .dateAndTime
        if #available(iOS 14.0, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        datePicker.locale = Locale(identifier: "ru_RU")
        datePicker.date = dateType == .firstDate ? firstDate : secondDate
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        
        alert.view.addSubview(datePicker)
        
        NSLayoutConstraint.activate([
            datePicker.centerXAnchor.constraint(equalTo: alert.view.centerXAnchor),
            datePicker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 60),
            datePicker.widthAnchor.constraint(equalToConstant: 270),
            datePicker.heightAnchor.constraint(equalToConstant: 200)
        ])
        
        alert.addAction(UIAlertAction(title: "Готово", style: .default) { _ in
            if dateType == .firstDate {
                let newFirstDate = datePicker.date
                // Если новая первая дата позже второй, автоматически увеличиваем вторую
                if newFirstDate >= self.secondDate {
                    self.secondDate = Calendar.current.date(byAdding: .minute, value: 1, to: newFirstDate) ?? newFirstDate
                }
                self.firstDate = newFirstDate
            } else {
                let newSecondDate = datePicker.date
                // Если новая вторая дата раньше первой, показываем предупреждение
                if newSecondDate <= self.firstDate {
                    let alert = UIAlertController(title: "Ошибка", message: "Вторая дата должна быть позже первой", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self.present(alert, animated: true)
                    return
                }
                self.secondDate = newSecondDate
            }
            self.updateDateLabels()
        })
        
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        
        
        
        if let popover = alert.popoverPresentationController {
            popover.sourceView = dateType == .firstDate ? firstDateLabel : secondDateLabel
            popover.sourceRect = (dateType == .firstDate ? firstDateLabel : secondDateLabel).bounds
        }
        
        present(alert, animated: true)
        
      
    }
    
    @IBAction func goNextTapped(_ sender: UIButton) {
        let sb = UIStoryboard(name: "Main", bundle: nil)
        if let vc = sb.instantiateViewController(withIdentifier: "DetailViewController") as? DetailViewController {
            vc.firstDate = firstDate
            vc.secondDate = secondDate
            if let navController = navigationController {
                navController.pushViewController(vc, animated: true)
            } else {
                present(vc, animated: true)
            }
        }
    }
    
}
