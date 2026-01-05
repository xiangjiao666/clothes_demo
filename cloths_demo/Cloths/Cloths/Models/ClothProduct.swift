import Foundation

enum Models {
    struct Product {
        let id: String
        let title: String
        let price: Double
        let deposit: Int
        let images: [String]
        let imageUrl: String
        
        init(id: String, 
             title: String, 
             price: Double, 
             deposit: Int = 9500, 
             images: [String] = [], 
             imageUrl: String) {
            self.id = id
            self.title = title
            self.price = price
            self.deposit = deposit
            self.images = images
            self.imageUrl = imageUrl
        }
    }
} 