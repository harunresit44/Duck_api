//
//  ViewController.swift
//  Duck2
//
//  Created by Safa Karaca on 9.10.2024.
//

import UIKit
import Moya
import Kingfisher

class ViewController: UIViewController {
    
    
    
    @IBOutlet weak var myButton: UIButton!
    @IBOutlet weak var duckPicture: UIImageView!
    var isButtonEnabled: Bool = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    private func handleButton() {
        isButtonEnabled.toggle()
        myButton.isEnabled = isButtonEnabled
    }
    
    @IBAction func button(_ sender: Any) {
        handleButton()
        NetworkManager.shared.getDuck() { [weak self] url in
            guard let self else {
                return
            }
            let imageURL = URL(string: url)
            DispatchQueue.main.async {
                self.duckPicture.kf.setImage(with: imageURL)
            }
            handleButton()
        }
    }
    
}

