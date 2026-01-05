import UIKit

class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewControllers()
        setupCustomTabBar()
    }
    
    private func setupViewControllers() {
        let homeVC = HomeViewController()
        let homeNav = UINavigationController(rootViewController: homeVC)
        homeNav.tabBarItem = UITabBarItem(title: "首页", image: UIImage(systemName: "house"), tag: 0)
        
        let rentVC = RentViewController()
        let rentNav = UINavigationController(rootViewController: rentVC)
        rentNav.tabBarItem = UITabBarItem(
            title: "租赁",
            image: UIImage(systemName: "bag"),
            selectedImage: UIImage(systemName: "bag.fill")
        )
        
        let idleVC = IdleViewController()
        let idleNav = UINavigationController(rootViewController: idleVC)
        idleNav.tabBarItem = UITabBarItem(
            title: "闲置",
            image: UIImage(systemName: "plus.circle"),
            selectedImage: UIImage(systemName: "plus.circle.fill")
        )
        
        let communityVC = CommunityViewController()
        let communityNav = UINavigationController(rootViewController: communityVC)
        communityNav.tabBarItem = UITabBarItem(
            title: "社区",
            image: UIImage(systemName: "bubble.left.and.bubble.right"),
            selectedImage: UIImage(systemName: "bubble.left.and.bubble.right.fill")
        )
        
        let profileVC = ProfileViewController()
        let profileNav = UINavigationController(rootViewController: profileVC)
        profileNav.tabBarItem = UITabBarItem(
            title: "我的",
            image: UIImage(systemName: "person"),
            selectedImage: UIImage(systemName: "person.fill")
        )
        
        viewControllers = [homeNav, rentNav, idleNav, communityNav, profileNav]
    }
    
    private func setupCustomTabBar() {
        let themeColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 浅蓝色
        tabBar.tintColor = themeColor
        tabBar.backgroundColor = .systemBackground
    }
} 