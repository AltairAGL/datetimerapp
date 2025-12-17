//
//  DetailViewController.swift
//  DateTimerApp
//
//  Created by Altair on 06.09.2025.
//





import UIKit

class DetailViewController: UIViewController {
    

    @IBOutlet weak var firstDateLabel: UILabel!
    
    @IBOutlet weak var secondDateLabel: UILabel!
   
    @IBOutlet weak var timerLabel: UILabel!
    
    

    
    
    var firstDate: Date?
    var secondDate: Date?
    private var timer: Timer?
    
    private let formatter: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ru_RU")
        f.dateFormat = "dd MMMM yyyy, EEE HH:mm"
        return f
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let firstDate = firstDate {
            firstDateLabel.text = formatter.string(from: firstDate)
        }
        if let secondDate = secondDate {
            secondDateLabel.text = formatter.string(from: secondDate)
        }
    }
    
    
    
    @IBAction func startTimer(_ sender: UIBarButtonItem) {
        startClock()
    }
    
    @IBAction func stopTimer(_ sender: UIBarButtonItem) { stopClock()
    }
    
    @IBAction func restartTimer(_ sender: UIBarButtonItem) {
        restartClock()
    }
    
   
    
    
    
    private func startClock() {
          stopClock()
          timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
              self?.updateTimer()
          }
      }

      private func stopClock() {
          timer?.invalidate()
          timer = nil
      }

      private func restartClock() {
          stopClock()
          timerLabel.text = "00d 00h 00m 00s"
          startClock()
      }
    
private func updateTimer() {
    guard let firstDate = firstDate, let secondDate = secondDate else {
        timerLabel.text = "Ошибка: даты не установлены"
        return
    }
    
    let now = Date()
    
    // Проверяем порядок дат
    if secondDate <= firstDate {
        timerLabel.text = "Ошибка: вторая дата должна быть позже первой"
        return
    }
   
    if now < firstDate {
        timerLabel.text = "Еще не началось"
        return
    }
    
    if now >= secondDate {
        timerLabel.text = "Закончилось"
        stopClock()
        return
    }
    
    
    let interval = now.timeIntervalSince(firstDate)
    let days = Int(interval) / 86400
    let hours = (Int(interval) % 86400) / 3600
    let minutes = (Int(interval) % 3600) / 60
    let seconds = Int(interval) % 60

    timerLabel.text = String(format: "%02dd %02dh %02dm %02ds", days, hours, minutes, seconds)
}
}

