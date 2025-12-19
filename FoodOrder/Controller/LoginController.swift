//
//  ViewController.swift
//  FoodOrder
//
//  Created by Nihad Gurbanli on 17.12.25.
//

import UIKit

class LoginController: UIViewController {
    
    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    var users = [User]()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadDataFromFile()
    }
    
    private func getFilePath() -> URL {
        let urls = FileManager.default.urls(for: .documentDirectory,
                                            in: .userDomainMask)
        let url = urls[0].appendingPathComponent("User.json")
        
//        print(url)
        return url
    }
    
    private func loadDataFromFile() {
        do {
            let data = try Data(contentsOf: getFilePath())
            users = try JSONDecoder().decode([User].self, from: data)
        } catch {
            print(error.localizedDescription)
        }
    }

    @IBAction func LoginBtnTapped(_ sender: Any) {
//        print(users)
        
        if let email = emailTextField.text,
            let password = passwordTextField.text {
            
            if users.contains(where: { $0.email == email && $0.password == password }) {
                let controller = storyboard?.instantiateViewController(withIdentifier: "\(MainMenuController.self)") as! MainMenuController
                navigationController?.pushViewController(controller, animated: true)
            } else {
                let alert = UIAlertController(title: "Invalid Attempt", message: "Please check your email or password", preferredStyle: .alert)
                
                alert.addAction(UIAlertAction(title: "Ok", style: .default))
                
                present(alert, animated: true)
            }
        }
    }
    
    @IBAction func RegisterBtnTapped(_ sender: Any) {
        let controller = storyboard?.instantiateViewController(withIdentifier: "\(RegistrationController.self)") as! RegistrationController
        navigationController?.pushViewController(controller, animated: true)
    }
}

