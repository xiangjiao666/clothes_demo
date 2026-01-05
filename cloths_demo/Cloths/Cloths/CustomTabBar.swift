import UIKit

class CustomTabBar: UITabBar {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        let items = [
            UITabBarItem(title: "首页", image: UIImage(systemName: "house"), tag: 0),
            UITabBarItem(title: "租赁", image: UIImage(systemName: "bag"), tag: 1),
            UITabBarItem(title: "会员", image: UIImage(systemName: "person.circle"), tag: 2),
            UITabBarItem(title: "晒单", image: UIImage(systemName: "camera"), tag: 3),
            UITabBarItem(title: "我的", image: UIImage(systemName: "person"), tag: 4)
        ]
        
        items.forEach { item in
            item.setTitleTextAttributes([.font: UIFont.systemFont(ofSize: 12)], for: .normal)
        }
        
        self.items = items
    }
} 