//
//  QuestionBrain.swift
//  PastelPersona
//
//  Created by Selin Su Özdemir on 29.07.2025.
//

struct QuestionBrain {
    let questions: [Questions] = [
        Questions(
            question: "It's a perfect Sunday. What are you doing?",
            blueAnswer: "Reading a book near the window.",
            greenAnswer: "Going for a nature walk.",
            pinkAnswer: "Meeting friends for brunch.",
            yellowAnswer: "Volunteering or joining a local event."
        ),
        Questions(
            question: "Pick a drink to start your day:",
            blueAnswer: "Black coffee.",
            greenAnswer: "Green smoothie.",
            pinkAnswer: "Iced latte with syrup.",
            yellowAnswer: "Fresh orange juice."
        ),
        Questions(
            question: "Your dream home is...",
            blueAnswer: "A cozy seaside cottage.",
            greenAnswer: "A cabin deep in the woods.",
            pinkAnswer: "A colorful city loft.",
            yellowAnswer: "A sunny Mediterranean villa."
        ),
        Questions(
            question: "Choose a hobby:",
            blueAnswer: "Painting or writing.",
            greenAnswer: "Gardening or hiking.",
            pinkAnswer: "Dancing or styling outfits.",
            yellowAnswer: "Organizing or helping in community work."
        ),
        Questions(
            question: "Which weather makes you happiest?",
            blueAnswer: "Rainy and calm.",
            greenAnswer: "Sunny with a cool breeze.",
            pinkAnswer: "Bright and warm.",
            yellowAnswer: "Mildly cloudy with gentle sunshine."
        ),
        Questions(
            question: "Pick a playlist name:",
            blueAnswer: "Quiet Evenings",
            greenAnswer: "Earth Vibes",
            pinkAnswer: "Bubble Pop Energy",
            yellowAnswer: "Golden Hour Glow"
        ),
        Questions(
            question: "How do you prefer to spend your free time?",
            blueAnswer: "Alone, reflecting or journaling.",
            greenAnswer: "Exploring new places outdoors.",
            pinkAnswer: "At events, surrounded by people.",
            yellowAnswer: "Joining clubs or learning something new."
        ),
        Questions(
            question: "Choose a room aesthetic:",
            blueAnswer: "Minimalist with soft blues.",
            greenAnswer: "Plants, wood textures, natural light.",
            pinkAnswer: "Neon signs, bold prints, cozy chaos.",
            yellowAnswer: "Warm tones, bookshelves, personal touches."
        ),
        Questions(
            question: "What motivates you the most?",
            blueAnswer: "Inner peace and understanding.",
            greenAnswer: "Growth and balance.",
            pinkAnswer: "Joy and excitement.",
            yellowAnswer: "Purpose and making a difference."
        ),
        Questions(
            question: "Which animal feels like your spirit?",
            blueAnswer: "Dolphin – calm and intelligent.",
            greenAnswer: "Deer – gentle and aware.",
            pinkAnswer: "Cat – curious and confident.",
            yellowAnswer: "Dog – loyal and full of heart."
        ),
        Questions(
            question: "Which sound is most relaxing to you?",
            blueAnswer: "Waves crashing softly.",
            greenAnswer: "Leaves rustling in the wind.",
            pinkAnswer: "Laughter and chatter.",
            yellowAnswer: "Chimes and morning birds."
        ),
        Questions(
            question: "What's your ideal way to celebrate your birthday?",
            blueAnswer: "A quiet day of reflection or travel.",
            greenAnswer: "A picnic with close friends outdoors.",
            pinkAnswer: "A big party with decorations and music.",
            yellowAnswer: "Doing something kind or fun with a group."
        ),
        Questions(
            question: "Which item would you take to a desert island?",
            blueAnswer: "A journal and pen.",
            greenAnswer: "A survival guidebook.",
            pinkAnswer: "A mirror and cute outfits.",
            yellowAnswer: "A walkie-talkie to contact help."
        ),
        Questions(
            question: "Choose a dessert:",
            blueAnswer: "Blueberry cheesecake.",
            greenAnswer: "Fruit salad with mint.",
            pinkAnswer: "Strawberry cupcake with glitter.",
            yellowAnswer: "Lemon tart with powdered sugar."
        ),
        Questions(
            question: "How do you handle conflict?",
            blueAnswer: "Step back and think quietly.",
            greenAnswer: "Talk it out calmly in nature.",
            pinkAnswer: "Express yourself fully and emotionally.",
            yellowAnswer: "Mediate and try to keep peace."
        )
        
    ]
    
    
    var currentQuestionIndex = 0
    var blueScore = 0
    var greenScore = 0
    var pinkScore = 0
    var yellowScore = 0
    
    mutating func updateScore(_ userAnswer: String) {
        if userAnswer == questions[currentQuestionIndex].blueAnswer {
            blueScore += 1
        } else if userAnswer == questions[currentQuestionIndex].greenAnswer {
            greenScore += 1
        } else if userAnswer == questions[currentQuestionIndex].pinkAnswer {
            pinkScore += 1
        } else if userAnswer == questions[currentQuestionIndex].yellowAnswer {
            yellowScore += 1
        }
        
        currentQuestionIndex += 1
    }
    
    var totalQuestionCount: Int {
        return questions.count
    }

    var isFinished: Bool {
        return currentQuestionIndex >= questions.count
    }
    
    func getResultColor() -> String {
        let scores = [
            "Blue 🩵": blueScore,
            "Green 💚": greenScore,
            "Pink 🩷": pinkScore,
            "Yellow 💛": yellowScore
        ]

        let maxScore = scores.values.max() ?? 0
        let topColors = scores.filter { $0.value == maxScore }.map { $0.key }

        if topColors.count == 1 {
            return "You are \(topColors.first!)"
        } else {
            let joinedColors = topColors.joined(separator: ", ")
            return "You're a mix of: \(joinedColors)"
        }
    }

    
    func questionItself() -> Questions {
        return questions[currentQuestionIndex]
    }
    func blueButtonText() -> String {
        return questions[currentQuestionIndex].blueAnswer
    }
    func pinkButtonText() -> String {
        return questions[currentQuestionIndex].pinkAnswer
    }
    func greenButtonText() -> String {
        return questions[currentQuestionIndex].greenAnswer
    }
    func yellowButtonText() -> String {
        return questions[currentQuestionIndex].yellowAnswer
    }
}
