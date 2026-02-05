//
//  ViewController.swift
//  conversion
//
//  Created by Krouse, William E. on 2/4/26.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var TextField: UITextField!
    
    
    @IBOutlet weak var buttonOne: UIButton!
    
    @IBAction func converstionChoiceButton(_ sender: Any)
    {
        let actionSheet = UIAlertController(title: "Choose a COnversion", message: nil, preferredStyle:  .actionSheet)
        let fToCAction = UIAlertAction(title: "Farenheit to Celsius", style: .default) {[weak self] _ in self?.buttonOne.setTitle("Farenheit to Celsius", for: .normal)}
        let cToFAction = UIAlertAction(title: "Celsius to Farenheit", style: .default) {[weak self] _ in self?.buttonOne.setTitle("Farenheit to Celsius", for: .normal)}
        let mToKMAction = UIAlertAction(title: "Miles to Km", style: .default) {[weak self] _ in self?.buttonOne.setTitle("Farenheit to Celsius", for: .normal)}
        let kMToMAction = UIAlertAction(title: "Km to Miles", style: .default) {[weak self] _ in self?.buttonOne.setTitle("Farenheit to Celsius", for: .normal)}
        
        let cancelAction = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        
        actionSheet.addAction(fToCAction)
        actionSheet.addAction(cToFAction)
        actionSheet.addAction(mToKMAction)
        actionSheet.addAction(kMToMAction)
        actionSheet.addAction(cancelAction)
        
        
    }
    
    
    @IBOutlet weak var conversionLabel: UILabel!
    
    
    @IBOutlet weak var buttonTwo: UIButton!
    
    @IBAction func convertButton(_ sender: Any)
    {
        let conversion = buttonOne.currentTitle!
        
        switch conversion
        {
        case "Farenheit to Celsius":
           guard let myDouble = Double(TextField.text!)
                    else
            {
               return
            }
           let convertedDouble = (myDouble * 9/5) + 32
            conversionLabel.text! = String(convertedDouble) + conversionLabel.text! + "C"
        case "Celsius to Farenheit":
            guard let myDouble = Double(TextField.text!)
                     else
             {
                return
             }
            let convertedDouble = (myDouble - 32) * 5/9
             conversionLabel.text! = String(convertedDouble) + conversionLabel.text! + "F"
        case"Miles to Km":
            guard let myDouble = Double(TextField.text!)
                     else
             {
                return
             }
            let convertedDouble = myDouble * 0.621371
             conversionLabel.text! = String(convertedDouble) + conversionLabel.text! + "Km/H"
        case"Km to Miles":
            guard let myDouble = Double(TextField.text!)
                     else
             {
                return
             }
            let convertedDouble = myDouble / 0.621371
             conversionLabel.text! = String(convertedDouble) + conversionLabel.text! + "M/H"
        default:
            print("unknown conversion error")
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

