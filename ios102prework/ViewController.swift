//
//  ViewController.swift
//  ios102prework
//
//  Created by Yaroslav on 8/3/25.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var lastNameTextField: UITextField!
    @IBOutlet weak var schoolNameTextField: UITextField!
    @IBOutlet weak var numberOfPetsLabel: UILabel!
    @IBOutlet weak var yearSegmentControl: UISegmentedControl!
    @IBOutlet weak var stepperCount: UIStepper!
    @IBOutlet weak var morePetsSwitch: UISwitch!
    @IBAction func stepperDidChange(_ sender: UIStepper) {
        numberOfPetsLabel.text = "\(Int(sender.value))"
    }
    @IBAction func introduceSelfTapped(_ sender: UIButton) {
        
          let year = yearSegmentControl.titleForSegment(at: yearSegmentControl.selectedSegmentIndex)

          // Construct the introduction string using multiline syntax
          let introduction = """
          My name is \(firstNameTextField.text!) \(lastNameTextField.text!) and I attend \(schoolNameTextField.text!).
          I am currently in my \(year!) year and I own \(numberOfPetsLabel.text!) dogs.
          It is \(morePetsSwitch.isOn) that I want more pets.
          """

        let alertController = UIAlertController(title: "My Introduction", message: introduction, preferredStyle: .alert)

                // A way to dismiss the box once it pops up
                let action = UIAlertAction(title: "Nice to meet you!", style: .default, handler: nil)

                // Passing this action to the alert controller so it can be dismissed
                alertController.addAction(action)

                present(alertController, animated: true, completion: nil)
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


}

