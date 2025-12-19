//
//  RegistrationController.swift
//  FoodOrder
//
//  Created by Nihad Gurbanli on 17.12.25.
//

import UIKit

class RegistrationController: UIViewController {
    @IBOutlet weak var nameTextField: UITextField!
    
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
        print(url)
        return url
    }
    
    private func loadDataFromFile () {
        do {
            let data = try Data(contentsOf: getFilePath())
            users = try JSONDecoder().decode([User].self, from: data)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    private func saveDataToFile() {
        do {
            let data = try JSONEncoder().encode(users)
            try data.write(to: getFilePath())
            
        } catch {
            print(error.localizedDescription)
        }
    }
    
    @IBAction func registerBtnTapped(_ sender: Any) {
        guard let name = nameTextField.text,
              let email = emailTextField.text,
              let password = passwordTextField.text
        else { return }

        
        let user = User(name: name, email: email, password: password)
        users.append(user)
        saveDataToFile()
        
        navigationController?.popViewController(animated: true)
        
    }
    
    
    

}
