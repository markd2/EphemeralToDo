//
//  RollViewController.swift
//  Ephemeral List
//
//  Created by markd on 8/8/26.
//

import UIKit
import AVFoundation

protocol EntryProvider {
    func randomEntry() -> Entry?
    func remove(_ entry: Entry)
}

class RollViewController: UIViewController {
    let entryProvider: EntryProvider

    var entry: Entry? = nil {
        didSet {
            entryNameLabel.text = entry?.thing ?? "(all gone)"
            currentContainer = .entry
        }
    }

    @IBOutlet var rollContainer: UIView!

    @IBOutlet var entryContainer: UIView!
    @IBOutlet var   entryNameLabel: UILabel!
    @IBOutlet var   timeBoxxyButton: UIButton!

    enum BoxxyState {
        case quiescent
        case running
    }
    var boxxyState: BoxxyState = .quiescent {
        didSet {
            switch boxxyState {
            case .quiescent:
                stopTimeBoxxy()
            case .running:
                startTimeBoxxy()
            }
        }
    }

    var boxxyTimer: Timer? = nil
    let defaultTimeBoxxyInterval: TimeInterval = 60 * 30 + 1
    var timerStart: Date = Date()
    var audioPlayer: AVAudioPlayer?

    func startTimeBoxxy() {
        stopTimeBoxxy()
        timerStart = Date()
        boxxyTimer = Timer.scheduledTimer(withTimeInterval: 0.25,
                                          repeats: true) { [weak self] timer in
            guard let self else { return }
            
            let delta = Date().timeIntervalSince(timerStart)
            let remainingTime = max(defaultTimeBoxxyInterval - delta, 0.0)

            if remainingTime <= 0.0 {
                print("storppering")
                print("DONE!")
                playDoneSound()
                timer.invalidate()
            }
            updateTimeBoxxyButton(remainingTime: remainingTime)
        }
    }


    func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d", minutes, remainingSeconds)
    }

    func updateTimeBoxxyButton(remainingTime: TimeInterval) {
        let format = formatTime(Int(remainingTime))
        timeBoxxyButton.setTitle(format, for: .normal)
    }

    func stopTimeBoxxy() {
        boxxyTimer?.invalidate()
        boxxyTimer = nil
        timeBoxxyButton.setTitle("Timebox", for: .normal)
    }

    func playDoneSound() {
        guard let soundURL = Bundle.main.url(forResource: "coin", withExtension: "wav") else {
            print("Sound file not found: coin.wav")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
            audioPlayer?.play()
        } catch {
            print("Failed to play sound: \(error)")
        }
    }


    enum Container {
        case roll
        case entry
    }

    var currentContainer: Container = .roll {
        didSet {
            switch currentContainer {
                case .roll:
                    boxxyState = .quiescent
                    rollContainer.isHidden = false
                    entryContainer.isHidden = true
                case .entry:
                    rollContainer.isHidden = true
                    entryContainer.isHidden = false
            }
        }
    }

    init(entryProvider: EntryProvider) {
        self.entryProvider = entryProvider
        super.init(nibName: "RollViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) snorglebork")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        currentContainer = .roll
    }
    
    func pickRandomEntry() {
        guard let entry = entryProvider.randomEntry() else {
            return
        }
        self.entry = entry
    }

    @IBAction func rollButtonPressed() {
        pickRandomEntry()
    }

    @IBAction func doneButtonPressed() {
        guard let entry = entry else { return }
        entryProvider.remove(entry)

        currentContainer = .roll
    }

    @IBAction func doneKeepButtonPressed() {
        currentContainer = .roll
    }

    @IBAction func timeboxButtonPressed() {
        switch boxxyState {
        case .quiescent: boxxyState = .running
        case .running: boxxyState = .quiescent
        }
    }

    @IBAction func editEntriesButtonPressed() {
        dismiss(animated: true)
    }
}
