//
//  SecondViewController.swift
//  M5Segues_XJM
//
//  Created by Moore, Xander J. on 2/19/26.
//

import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var titleLabel: UILabel!;
    @IBOutlet weak var nameLabel: UILabel!;
    @IBOutlet weak var backgroundView: UIImageView!;
    
    var receivedTitle : String = "Second Page";
    var receivedName : String = "Unknown";
    
    @IBAction func imageButton(_ sender: Any) {
        backgroundView.image = UIImage(named: "weather");
    }
    
    override func viewDidLoad() {
        super.viewDidLoad();
        
        titleLabel.layer.cornerRadius = 10;
        titleLabel.clipsToBounds = true;
        
        nameLabel.layer.cornerRadius = 10;
        nameLabel.clipsToBounds = true;
        
        titleLabel.text = receivedTitle;
        nameLabel.text = receivedName;
    }
}
