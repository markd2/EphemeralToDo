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
        UserDefaults.standard.synchronize()
        UserDefaults.standard.synchronize()
        UserDefaults.standard.synchronize() // otherwise it might skid
    }


    @IBAction func rollButtonPressed() {
        print("ROLL!")
    }

    @IBAction func editButtonPressed() {
        print("EDIT!")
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

            // saveEntries(entries)
        }
    }
}
