//
//  ViewController.swift
//  M5Segues_XJM
//
//  Created by Moore, Xander J. on 2/19/26.
//

import UIKit

class FirstViewController: UIViewController {
    @IBOutlet weak var nameField: UITextField!;
    @IBOutlet weak var statusLabel: UILabel!;
    
    @IBAction func triggerSegue(_ sender: Any) {
        statusLabel.text = "Action-triggered segue triggered";
        
        guard let name = nameField.text, !name.isEmpty else {
            let alert = UIAlertController(title: "No name provided!", message: "Please enter a name to continue", preferredStyle: .alert);
            let action = UIAlertAction(title: "OK", style: .default);
            alert.addAction(action);
            present(alert, animated: true);
            return;
        }
    }
    
    @IBAction func manualSegue(_ sender: Any) {
        statusLabel.text = "Manual segue triggered";
        performSegue(withIdentifier: "ManualSegue", sender: self);
        
        guard let name = nameField.text, !name.isEmpty else {
            let alert = UIAlertController(title: "No name provided!", message: "Please enter a name to continue", preferredStyle: .alert);
            let action = UIAlertAction(title: "OK", style: .default);
            alert.addAction(action);
            present(alert, animated: true);
            return;
        }
    }
    
    @IBAction func programSegue(_ sender: Any) {
        statusLabel.text = "Programmatic segue triggered";
        
        guard let name = nameField.text, !name.isEmpty else {
            let alert = UIAlertController(title: "No name provided!", message: "Please enter a name to continue", preferredStyle: .alert);
            let action = UIAlertAction(title: "OK", style: .default);
            alert.addAction(action);
            present(alert, animated: true);
            return;
        }
        
        let sb = storyboard ?? UIStoryboard(name: "Main", bundle: nil);
        guard let vc = sb.instantiateViewController(withIdentifier: "SecondVC") as? SecondViewController else {
            return;
        }
        
        vc.receivedTitle = "Programmatic";
        vc.receivedName = name;
        
        present(vc, animated: true);
    }
    
    @IBAction func unwindToFirstVC(_ sender: UIStoryboardSegue) {
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let dest = segue.destination as? SecondViewController {
            if let id = segue.identifier {
                dest.receivedTitle = id;
            }
            else {
                dest.receivedTitle = "No ID found";
            }
            
            if let name = nameField.text {
                dest.receivedName = name;
            }
            else {
                dest.receivedName = "No name provided";
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad();
        
        nameField.layer.cornerRadius = 10;
        nameField.clipsToBounds = true;
        nameField.layer.borderWidth = 1;
        nameField.layer.borderColor = UIColor.black.cgColor;
        
        statusLabel.layer.cornerRadius = 10;
        statusLabel.clipsToBounds = true;
        statusLabel.layer.borderColor = UIColor.cyan.cgColor;
    }


}

