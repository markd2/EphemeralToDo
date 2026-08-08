//
//  RollViewController.swift
//  Ephemeral List
//
//  Created by markd on 8/8/26.
//

import UIKit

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

    enum Container {
        case roll
        case entry
    }

    var currentContainer: Container = .roll {
        didSet {
            switch currentContainer {
                case .roll:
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
        print("TIME BOXXY!")
    }

    @IBAction func editEntriesButtonPressed() {
        dismiss(animated: true)
    }

}
