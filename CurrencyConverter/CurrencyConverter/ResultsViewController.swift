//
//  ResultsViewController.swift
//  CurrencyConverter
//
//  Created by Heather Nichols on 11/25/25.
//

import UIKit

class ResultsViewController: UIViewController {
    
    @IBOutlet weak var yenLabel: UILabel!
    @IBOutlet weak var euroLabel: UILabel!
    @IBOutlet weak var canadianLabel: UILabel!
    @IBOutlet weak var francLabel: UILabel!
    @IBOutlet weak var usdAmountLabel: UILabel!
    var usdAmount: Double = 0
    var showFranc = false
    var showCanadian = false
    var showEuro = false
    var showYen = false
    
    let logic = CurrencyLogic()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        usdAmountLabel.text = "USD Amount: $\(usdAmount)"
        
        // Swiss Franc
        if showFranc {
            francLabel.isHidden = false
            francLabel.text = "Swiss Franc: \(String(format: "%.2f", logic.convertToFranc(usdAmount))) CHF"
        } else {
            francLabel.isHidden = true
            francLabel.text = ""  // Clear it!
        }
        
        // Canadian Dollar
        if showCanadian {
            canadianLabel.isHidden = false
            canadianLabel.text = "Canadian: \(String(format: "%.2f", logic.convertToCanadian(usdAmount))) CAD"
        } else {
            canadianLabel.isHidden = true
            canadianLabel.text = ""
        }
        
        // Euro
        if showEuro {
            euroLabel.isHidden = false
            euroLabel.text = "Euro: \(String(format: "%.2f", logic.convertToEuro(usdAmount))) €"
        } else {
            euroLabel.isHidden = true
            euroLabel.text = ""
        }
        
        // Yen
        if showYen {
            yenLabel.isHidden = false
            yenLabel.text = "Yen: \(String(format: "%.2f", logic.convertToYen(usdAmount))) ¥"
        } else {
            yenLabel.isHidden = true
            yenLabel.text = ""
        }
    }
    @IBAction func backPressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
}





