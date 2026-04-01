//
//  SwipeViewController.swift
//  Joysale
//
//  Created by HTS-PRO-2018 on 05/12/25.
//

 
 /*

import UIKit

class SwipeVc: UIViewController {

    // MARK: - UI Elements
    let cardView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.2
        v.layer.shadowOffset = .zero
        v.layer.shadowRadius = 8
        return v
    }()

    let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 16
        iv.clipsToBounds = true
        iv.backgroundColor = UIColor.red
        return iv
    }()
    
    let titleLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.boldSystemFont(ofSize: 24)
        return l
    }()
    
    let priceLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.boldSystemFont(ofSize: 18)
        l.textColor = .darkGray
        return l
    }()
    
    // Bottom buttons
    let dislikeButton: UIButton = {
        let b = UIButton()
        if #available(iOS 13.0, *) {
            b.setImage(UIImage(systemName: "xmark.circle.fill"), for: .normal)
        }
        b.tintColor = .red
        b.tag = 1
        return b
    }()
    
    let undoButton: UIButton = {
        let b = UIButton()
        if #available(iOS 13.0, *) {
            b.setImage(UIImage(systemName: "arrow.uturn.left.circle.fill"), for: .normal)
        }
        b.tintColor = .gray
        b.tag = 2
        return b
    }()
    
    let likeButton: UIButton = {
        let b = UIButton()
        if #available(iOS 13.0, *) {
            b.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
        }
        b.tintColor = .green
        b.tag = 3
        return b
    }()
    
    
    // Sample data
    var products: [Product] = [
        Product(name: "Focaccia", price: "1.30 JOD", image: "food1"),
        Product(name: "Bagel O's", price: "1.20 JOD", image: "food2"),
        Product(name: "solai O's", price: "1.20 JOD", image: "food2"),
        Product(name: "arun O's", price: "1.20 JOD", image: "food2"),
        Product(name: "kumar O's", price: "1.20 JOD", image: "food2"),
        Product(name: "raju O's", price: "1.20 JOD", image: "food2"),
        Product(name: "pandi O's", price: "1.20 JOD", image: "food2"),
    ]
    
    var currentIndex = 0
    var cardOriginalCenter: CGPoint = .zero
    var historyStack: [Int] = []

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if #available(iOS 13.0, *) {
            view.backgroundColor = UIColor.systemGroupedBackground
        }
        
        setupUI()
        loadCard()
        
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        cardView.addGestureRecognizer(pan)
    }
}

extension SwipeVc {
    
    // MARK: - UI Setup
    func setupUI() {
        
        view.addSubview(cardView)
        cardView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            cardView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
            cardView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            
            // 🔥 Increased card height here
            cardView.heightAnchor.constraint(equalToConstant: 600)
        ])
        
        cardView.addSubview(imageView)
        cardView.addSubview(titleLabel)
        cardView.addSubview(priceLabel)
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            imageView.leftAnchor.constraint(equalTo: cardView.leftAnchor),
            imageView.rightAnchor.constraint(equalTo: cardView.rightAnchor),
           
            // 🔥 Image adjusts automatically with card height
            imageView.heightAnchor.constraint(equalTo: cardView.heightAnchor, multiplier: 0.80),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            titleLabel.leftAnchor.constraint(equalTo: cardView.leftAnchor, constant: 16),
            
            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            priceLabel.leftAnchor.constraint(equalTo: titleLabel.leftAnchor)
        ])
        
        // Bottom Buttons
        let buttonStack = UIStackView(arrangedSubviews: [dislikeButton, undoButton, likeButton])
        buttonStack.axis = .horizontal
        buttonStack.distribution = .equalSpacing
        buttonStack.alignment = .center
        
        view.addSubview(buttonStack)
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            buttonStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 20),
            buttonStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonStack.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.7),
            buttonStack.heightAnchor.constraint(equalToConstant: 80)
        ])
        
        dislikeButton.addTarget(self, action: #selector(buttonAction(_:)), for: .touchUpInside)
        likeButton.addTarget(self, action: #selector(buttonAction(_:)), for: .touchUpInside)
        undoButton.addTarget(self, action: #selector(undoAction), for: .touchUpInside)

    }

    
    // MARK: - Load Data
    func loadCard() {
        guard currentIndex < products.count else { return }
        
        let p = products[currentIndex]
        imageView.image = UIImage(named: p.image)
        titleLabel.text = p.name
        priceLabel.text = p.price
        
        resetCardPosition()
    }
    

    // MARK: - Pan Gesture
    @objc func handlePan(_ gesture: UIPanGestureRecognizer) {
        
        let card = gesture.view!
        let translation = gesture.translation(in: view)
        
        switch gesture.state {
        case .began:
            cardOriginalCenter = card.center
            
        case .changed:
            card.center = CGPoint(
                x: cardOriginalCenter.x + translation.x,
                y: cardOriginalCenter.y + translation.y
            )
            let rotation = translation.x / view.frame.width * 0.3
            card.transform = CGAffineTransform(rotationAngle: rotation)
            
        case .ended:
            if translation.x > 120 {
                swipeCard(toRight: true)
            } else if translation.x < -120 {
                swipeCard(toRight: false)
            } else {
                resetCardPosition()
            }
            
        default:
            break
        }
    }

    

    
    func swipeCard(toRight: Bool) {

        // Save current index before moving forward
        historyStack.append(currentIndex)

        let endX = toRight ? view.frame.width * 2 : -view.frame.width * 2

        UIView.animate(withDuration: 0.3, animations: {
            self.cardView.center.x = endX
            self.cardView.alpha = 0
        }) { _ in
            self.currentIndex += 1
            if self.currentIndex < self.products.count {
                self.loadCard()
                self.cardView.alpha = 1
            }
        }

        print(toRight ? "❤️ Liked" : "❌ Disliked")
    }
    
    @objc func undoAction() {
        // No previous cards?
        guard let lastIndex = historyStack.popLast() else { return }

        currentIndex = lastIndex

        loadCard()

        // Animate card from bottom (nice effect)
        cardView.center = CGPoint(x: view.center.x, y: view.frame.height + 300)
        cardView.alpha = 1

        UIView.animate(withDuration: 0.3) {
            self.cardView.center = self.cardOriginalCenter
        }
    }


    
    
    // MARK: - Reset Card
    func resetCardPosition() {
        UIView.animate(withDuration: 0.2) {
            self.cardView.center = self.cardOriginalCenter
            self.cardView.transform = .identity
        }
    }

    
    // MARK: - Button Actions
    @objc func buttonAction(_ sender: UIButton) {
        if sender.tag == 1 {
            swipeCard(toRight: false)
        } else if sender.tag == 3 {
            swipeCard(toRight: true)
        }
    }
}


// MARK: - Product Model
struct Product {
    let name: String
    let price: String
    let image: String
}






*/
 
 
//
//  SwipeVc.swift
//  Joysale
//

import UIKit
import Alamofire

// MARK: - Models
struct ProductResponse: Decodable {
    let status: String
    let productarr: [Product]
}

struct Product: Decodable {
    let name: String
    let id: String
}

class SwipeVc: UIViewController {

    // MARK: - API Pagination
    private var offset = 0
    private let limit = 20
    private var isLoading = false

    // MARK: - Data
    private var products: [Product] = []
    private var currentIndex = 0
    private var historyStack: [Int] = []

    // MARK: - UI
    private let cardView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 16
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.2
        v.layer.shadowOffset = .zero
        v.layer.shadowRadius = 8
        return v
    }()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.boldSystemFont(ofSize: 26)
        return l
    }()
    
    let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 16
        iv.clipsToBounds = true
        iv.backgroundColor = UIColor.red
        return iv
    }()
    
    let priceLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.boldSystemFont(ofSize: 18)
        l.textColor = .darkGray
        return l
    }()


    private let idLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.systemFont(ofSize: 18)
        l.textColor = .darkGray
        return l
    }()

    private lazy var dislikeButton: UIButton = {
        let b = UIButton()
        if #available(iOS 13.0, *) {
            b.setImage(UIImage(systemName: "xmark.circle.fill"), for: .normal)
        }
        b.tintColor = .red
        b.tag = 1
        b.addTarget(self, action: #selector(buttonAction(_:)), for: .touchUpInside)
        return b
    }()

    private lazy var undoButton: UIButton = {
        let b = UIButton()
        if #available(iOS 13.0, *) {
            b.setImage(UIImage(systemName: "arrow.uturn.left.circle.fill"), for: .normal)
        }
        b.tintColor = .gray
        b.tag = 2
        b.addTarget(self, action: #selector(undoAction), for: .touchUpInside)
        return b
    }()

    private lazy var likeButton: UIButton = {
        let b = UIButton()
        if #available(iOS 13.0, *) {
            b.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .normal)
        }
        b.tintColor = .green
        b.tag = 3
        b.addTarget(self, action: #selector(buttonAction(_:)), for: .touchUpInside)
        return b
    }()

    private var cardOriginalCenter: CGPoint = .zero

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        if #available(iOS 13.0, *) {
            view.backgroundColor = .systemGroupedBackground
        } else {
            // Fallback on earlier versions
        }

        setupUI()
        fetchNextPage()

        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        cardView.addGestureRecognizer(pan)
    }

    
    func setupUI() {
        
        view.addSubview(cardView)
        cardView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            cardView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
            cardView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.9),
            
            // 🔥 Increased card height here
            cardView.heightAnchor.constraint(equalToConstant: 550)
        ])
        
        cardView.addSubview(imageView)
        cardView.addSubview(titleLabel)
        cardView.addSubview(priceLabel)
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            imageView.leftAnchor.constraint(equalTo: cardView.leftAnchor),
            imageView.rightAnchor.constraint(equalTo: cardView.rightAnchor),
           
            // 🔥 Image adjusts automatically with card height
            imageView.heightAnchor.constraint(equalTo: cardView.heightAnchor, multiplier: 0.80),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            titleLabel.leftAnchor.constraint(equalTo: cardView.leftAnchor, constant: 16),
            
            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            priceLabel.leftAnchor.constraint(equalTo: titleLabel.leftAnchor)
        ])
        
        // Bottom Buttons
        let buttonStack = UIStackView(arrangedSubviews: [dislikeButton, undoButton, likeButton])
        buttonStack.axis = .horizontal
        buttonStack.distribution = .equalSpacing
        buttonStack.alignment = .center
        
        view.addSubview(buttonStack)
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            buttonStack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 20),
            buttonStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonStack.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.7),
            buttonStack.heightAnchor.constraint(equalToConstant: 80)
        ])
        
        dislikeButton.addTarget(self, action: #selector(buttonAction(_:)), for: .touchUpInside)
        likeButton.addTarget(self, action: #selector(buttonAction(_:)), for: .touchUpInside)
        undoButton.addTarget(self, action: #selector(undoAction), for: .touchUpInside)

    }

    // MARK: - API: Offset + Limit
    private func fetchNextPage() {
        guard !isLoading else { return }
        isLoading = true

        let url = "https://yourapi.com/productList" // <-- replace with your actual endpoint
        let params: [String: Any] = ["offset": offset, "limit": limit]

        AF.request(url, method: .get, parameters: params).responseDecodable(of: ProductResponse.self) { [weak self] res in
            guard let self = self else { return }
            self.isLoading = false

            switch res.result {
            case .success(let data):
                if data.productarr.isEmpty { return }
                self.products.append(contentsOf: data.productarr)
                self.offset += self.limit

                // Load first card if not loaded
                if self.currentIndex == 0 {
                    self.loadCard()
                }

            case .failure(let err):
                print("API ERROR:", err)
            }
        }
    }

    // MARK: - Load Card (THIS MUST EXIST)
    private func loadCard() {
        // If we don't have any item at current index attempt to fetch more
        if currentIndex >= products.count {
            fetchNextPage()
            return
        }

        let p = products[currentIndex]
        titleLabel.text = p.name
        idLabel.text = "ID: \(p.id)"

        // Capture the original center for gestures
        cardOriginalCenter = cardView.center
    }

    // MARK: - Gesture Handling
    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        guard let card = gesture.view else { return }
        let translation = gesture.translation(in: view)

        switch gesture.state {
        case .began:
            cardOriginalCenter = card.center
        case .changed:
            card.center = CGPoint(x: cardOriginalCenter.x + translation.x, y: cardOriginalCenter.y + translation.y)
            let rotation = translation.x / view.frame.width * 0.3
            card.transform = CGAffineTransform(rotationAngle: rotation)
        case .ended, .cancelled:
            if translation.x > 120 {
                swipeCard(toRight: true)
            } else if translation.x < -120 {
                swipeCard(toRight: false)
            } else {
                resetCard()
            }
        default:
            break
        }
    }

    private func resetCard() {
        UIView.animate(withDuration: 0.2) {
            self.cardView.center = self.cardOriginalCenter
            self.cardView.transform = .identity
        }
    }

    private func swipeCard(toRight: Bool) {
        historyStack.append(currentIndex)

        let endX = toRight ? view.frame.width * 2 : -view.frame.width * 2

        UIView.animate(withDuration: 0.3, animations: {
            self.cardView.center.x = endX
            self.cardView.alpha = 0
        }) { _ in
            self.currentIndex += 1

            // If we've exhausted the loaded array, try to fetch the next page
            if self.currentIndex >= self.products.count {
                self.fetchNextPage()
            }

            if self.currentIndex < self.products.count {
                self.loadCard()
                self.cardView.alpha = 1
            } else {
                // No card yet, keep card hidden until fetch completes
                self.cardView.alpha = 0
            }
        }

        print(toRight ? "❤️ Liked" : "❌ Disliked")
    }

    // MARK: - Buttons
    @objc private func buttonAction(_ sender: UIButton) {
        if sender.tag == 1 { swipeCard(toRight: false) }
        else if sender.tag == 3 { swipeCard(toRight: true) }
    }

    @objc private func undoAction() {
        guard let last = historyStack.popLast() else { return }
        currentIndex = last
        loadCard()

        cardView.center = CGPoint(x: view.center.x, y: view.frame.height + 300)
        cardView.alpha = 1

        UIView.animate(withDuration: 0.3) {
            self.cardView.center = self.cardOriginalCenter
        }
    }
}

