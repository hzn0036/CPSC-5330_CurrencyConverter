//
//  ViewController.swift
//  CurrencyConverter
//
//  Created by Heather Nichols on 11/25/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var usdTextField: UITextField!
    @IBOutlet weak var swissSwitch: UISwitch!
    @IBOutlet weak var canadianSwitch: UISwitch!
    @IBOutlet weak var yenSwitch: UISwitch!
    @IBOutlet weak var euroSwitch: UISwitch!

    override func viewDidLoad() {
        super.viewDidLoad()
        usdTextField.keyboardType = .decimalPad
    }
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }

    @IBAction func convertPressed(_ sender: UIButton) {

        guard let text = usdTextField.text?.trimmingCharacters(in: .whitespaces),
              let amount = Double(text), amount > 0 else {

            let alert = UIAlertController(title: "Error",
                                          message: "Please enter a valid number greater than 0",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        performSegue(withIdentifier: "toResults", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toResults" {
            let destination = segue.destination as! ResultsViewController

            destination.usdAmount = Double(usdTextField.text ?? "0") ?? 0

            destination.showFranc = swissSwitch.isOn
            destination.showCanadian = canadianSwitch.isOn
            destination.showEuro = euroSwitch.isOn
            destination.showYen = yenSwitch.isOn
        }
    }
}
