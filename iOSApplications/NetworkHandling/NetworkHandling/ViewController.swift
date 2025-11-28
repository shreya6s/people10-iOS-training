//
//  ViewController.swift
//  NetworkHandling
//
//  Created by Shreya Sunil on 13/11/25.
//

import UIKit
import Alamofire


class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        fetchPost()
    }
    
    func fetchPost() {
        let url = "https://jsonplaceholder.typicode.com/posts/1"
        
        AF.request(url).responseDecodable(of: Post.self) { response in
            switch response.result {
            case .success(let post):
                print("✅ Title: \(post.title)")
                print("Body: \(post.body)")
            case .failure(let error):
                print("❌ Error: \(error.localizedDescription)")
            }
        }
    }



}

