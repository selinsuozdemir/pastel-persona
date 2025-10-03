//
//  ViewController.swift
//  PastelPersona
//
//  Created by Selin Su Özdemir on 29.07.2025.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var questionLabel: UILabel!
    
    @IBOutlet weak var firstButton: UIButton!
    
    @IBOutlet weak var secondButton: UIButton!
    
    @IBOutlet weak var thirdButton: UIButton!
    
    @IBOutlet weak var fourthButton: UIButton!
    
    var questionBrain = QuestionBrain()
    
    @IBAction func userChoice(_ sender: UIButton) {
        var userAnswer = sender.currentTitle!
        questionBrain.updateScore(userAnswer)
       
        
        updateUI()
    }
    
    @IBOutlet weak var progressBar: UIProgressView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }
    
    func updateUI() {
        if questionBrain.isFinished {
            questionLabel.text = "\(questionBrain.getResultColor())!"
            firstButton.isHidden = true
            secondButton.isHidden = true
            thirdButton.isHidden = true
            fourthButton.isHidden = true
            progressBar.setProgress(1.0, animated: true)
        } else {
            questionLabel.text = questionBrain.questionItself().question
            firstButton.setTitle(questionBrain.blueButtonText(), for: .normal)
            secondButton.setTitle(questionBrain.greenButtonText(), for: .normal)
            thirdButton.setTitle(questionBrain.pinkButtonText(), for: .normal)
            fourthButton.setTitle(questionBrain.yellowButtonText(), for: .normal)
            
            let progress = Float(questionBrain.currentQuestionIndex + 1) / Float(questionBrain.totalQuestionCount)
            progressBar.setProgress(progress, animated: true)
        }
    }


}

