//
//  ViewController.swift
//  M6OutletCollection_White
//
//  Created by James White on 2/24/26.
//

import UIKit

class ViewController: UIViewController {

    let titles = ["First", "Second", "Third", "Fourth"]
    @IBOutlet var testButtons: [UIButton]!
    
    @IBOutlet weak var countLabel: UILabel!
    
    @IBOutlet var actionButtons: [UIButton]!
    
    var count = 0
    @IBAction func actionButtonTapped(_ sender: UIButton) {
        count += sender.tag
        countLabel.text = "\(count)"
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        for button in testButtons {
            button.backgroundColor = .orange
            button.setTitleColor(.black, for: .normal)
            button.layer.cornerRadius = 8
            
            if button.tag < titles.count{
                button.setTitle(titles[button.tag], for: .normal)
            }
        }
       
    }

    @IBAction func buttonTapped(_ sender: UIButton) {
        print("Tapped tag: \(sender.tag)")
        guard sender.tag < titles.count else{
            return
        }
        let originalTitle = titles[sender.tag]
        let currentTitle = sender.title(for: .normal)!
        
        if currentTitle == originalTitle{
            sender.setTitle("Checked", for:.normal)
            sender.setTitleColor(.yellow, for: .normal)
        }else{
            sender.setTitle(originalTitle, for:.normal)
            sender.setTitleColor(.black, for:.normal)
        }
    }
    
}

