//
//  secondViewController.swift
//  Blood test
//
//  Created by Leta on 21.10.25.
//

import UIKit

class secondViewController: UIViewController {
    
    
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var labelSecondView: UILabel!
    
    @IBOutlet weak var mainTextSecondView: UITextView!
    
    var historySecondVC: String = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mainTextSecondView.text = historySecondVC
        
        
    }}
