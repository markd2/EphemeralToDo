// CatalogTableListDirectoryViewController.swift - list of goodies.


import UIKit

class CatalogTableListDirectoryViewController: UIViewController {

    @IBOutlet var tableView: UITableView!
    @IBOutlet var textField: UITextField!

    var entries: [Entry] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self,
                            forCellReuseIdentifier: "cellTypeIdentifier")
        loadEntries()
//        entries = [ Entry("Two-pagers"),
//                    Entry("Greeble bork"),
//                    Entry("Fnord Bork") ]
//        saveEntries(entries)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        textField.becomeFirstResponder()
    }

    func loadEntries() {
        if let data = UserDefaults.standard.data(forKey: "EntriesJSON"),
           let entries = try? JSONDecoder().decode([Entry].self, from: data) {
            self.entries = entries;
        } else {
            self.entries = []
        }
    }

    func saveEntries(_ entries: [Entry]) {
        let data = try! JSONEncoder().encode(entries)
        UserDefaults.standard.set(data, forKey: "EntriesJSON")
    }


    @IBAction func rollButtonPressed() {
        let rollVC = RollViewController(entryProvider: self)
        rollVC.modalPresentationStyle = .pageSheet
        rollVC.modalTransitionStyle = .coverVertical
        self.present(rollVC, animated: true, completion: nil)
    }

    @IBAction func editButtonPressed() {
        tableView.setEditing(!tableView.isEditing, animated: true)
    }

    @IBAction func dismissKeyboard() {
        textField.resignFirstResponder()
    }
}

extension CatalogTableListDirectoryViewController : UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        assert(section == 0)
        return entries.count
    }
    
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) 
    -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cellTypeIdentifier",
                                                 for: indexPath)
        
        let entry = entries[indexPath.row]
        
        cell.textLabel!.text = entry.thing
        
        return cell
    }
    
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            entries.remove(at: indexPath.row)
            self.tableView.deleteRows(at: [indexPath], with: .automatic)
            
            saveEntries(entries)
        }
    }
    
    func tableView(_ tableView: UITableView,
                   moveRowAt sourceIndexPath: IndexPath,
                   to destinationIndexPath: IndexPath) {
        let entry = entries[sourceIndexPath.row]
        
        entries.remove(at: sourceIndexPath.row)
        entries.insert(entry, at: destinationIndexPath.row)
        
        saveEntries(entries)
    }
    
}

extension CatalogTableListDirectoryViewController : UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        defer {
            textField.text = ""
        }

        guard let thing = textField.text, !thing.isEmpty else {
            return false
        }
        
        let entry = Entry(thing)
        entries.append(entry)
        saveEntries(entries)
        tableView.reloadData()
        
        return false
    }
}

extension CatalogTableListDirectoryViewController: EntryProvider {
    func randomEntry() -> Entry? {
        guard !entries.isEmpty else { return nil }

        let entry = entries.randomElement()
        return entry
    }

    func remove(_ entry: Entry) {
        entries.removeAll(where: { $0.id == entry.id })
        saveEntries(entries)
        tableView.reloadData()
    }

}

