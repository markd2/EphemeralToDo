//
//  RollViewController.swift
//  Ephemeral List
//
//  Created by markd on 8/8/26.
//

import UIKit

class RollViewController: UIViewController {
    var entry: Entry? = nil {
        didSet {
            entryNameLabel.text = entry?.thing ?? ""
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

    init() {
        super.init(nibName: "RollViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) snorglebork")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        currentContainer = .roll
    }

    @IBAction func rollButtonPressed() {
        print("ROLL!")
    }

    @IBAction func doneButtonPressed() {
        print("DONE!")
    }

    @IBAction func doneKeepButtonPressed() {
        print("DOONE / KEEPE")
    }

    @IBAction func timeboxButtonPressed() {
        print("TIME BOXXY!")
    }

    @IBAction func editEntriesButtonPressed() {
        dismiss(animated: true)
    }

}
