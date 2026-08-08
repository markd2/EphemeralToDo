// CatalogTableListDirectoryViewController.swift - list of goodies.


import UIKit

class CatalogTableListDirectoryViewController: UIViewController {

    @IBOutlet var tableView: UITableView!
    @IBOutlet var textField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self,
                            forCellReuseIdentifier: "cellTypeIdentifier")
    }

}

extension CatalogTableListDirectoryViewController : UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return 35
    }
    
    
    // Provide a cell object for each row.
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) 
    -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cellTypeIdentifier",
                                                 for: indexPath)
        
        // Configure the cell’s contents.
        cell.textLabel!.text = "Snorgle \(indexPath)"
        
        return cell
    }
}
