import UIKit

class HomeViewController: UIViewController {
    
    private lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "搜索"
        searchBar.searchBarStyle = .minimal
        searchBar.backgroundColor = .systemGray6
        searchBar.layer.cornerRadius = 12
        searchBar.layer.masksToBounds = true
        
        if let searchField = searchBar.value(forKey: "searchField") as? UITextField {
            searchField.backgroundColor = .systemGray6
            searchField.layer.cornerRadius = 12
            searchField.layer.masksToBounds = true
            
            searchField.leftView?.frame = CGRect(x: 0, y: 0, width: 20, height: searchField.frame.height)
            
            if let leftView = searchField.leftView as? UIImageView {
                leftView.tintColor = .gray
                leftView.contentMode = .scaleAspectFit
                leftView.frame = CGRect(x: 0, y: 0, width: 14, height: 14)
            }
        }
        
        return searchBar
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "EcoFit"
        label.font = .systemFont(ofSize: 22, weight: .regular)
        return label
    }()
    
    private lazy var sloganLabel: UILabel = {
        let label = UILabel()
        label.text = "遇见EcoFit邂逅你"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    private lazy var scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = false
        scrollView.delegate = self
        return scrollView
    }()
    
    private lazy var contentView: UIView = {
        let view = UIView()
        return view
    }()
    
    private lazy var bannerImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.backgroundColor = .systemGray6 // 临时背景色
        return imageView
    }()
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .white
        cv.delegate = self
        cv.dataSource = self
        
        cv.register(HomeProductCell.self, forCellWithReuseIdentifier: "HomeProductCell")
        cv.register(BannerHeaderView.self, 
                   forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
                   withReuseIdentifier: "BannerHeader")
        
        return cv
    }()
    
    private var products: [Models.Product] = [
        Models.Product(
            id: "1",
            title: "Crying圣诞红波士顿包·圣诞红",
            price: 108.0,
            deposit: 9500,
            images: [],
            imageUrl: "bag1"
        ),
        // ... 其他产品
    ]
    
    private var lastContentOffset: CGFloat = 0
    private var isNavigationBarHidden = false
    
    private lazy var bannerContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    private lazy var bannerTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "圣诞主题专区"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = .white
        label.shadowColor = .black.withAlphaComponent(0.3)
        label.shadowOffset = CGSize(width: 0, height: 1)
        return label
    }()
    
    private lazy var bannerSubtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "短租一个更划算"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white
        label.shadowColor = .black.withAlphaComponent(0.3)
        label.shadowOffset = CGSize(width: 0, height: 1)
        return label
    }()
    
    private lazy var bannerButton: UIButton = {
        let button = UIButton(configuration: .filled())
        button.configuration?.baseBackgroundColor = .black.withAlphaComponent(0.7)
        button.configuration?.baseForegroundColor = .white
        button.configuration?.cornerStyle = .medium
        button.configuration?.title = "查看介绍"
        button.configuration?.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20)
        button.addTarget(self, action: #selector(bannerButtonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var floatingTitleView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.alpha = 0 // 初始时完全透明
        return view
    }()
    
    private lazy var floatingTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "精选服装"
        if let customFont = UIFont(name: "UICycle", size: 22) {
            label.font = customFont
        }
        return label
    }()
    
    private lazy var bannerScrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.delegate = self
        return scrollView
    }()
    
    private lazy var pageControl: CustomPageControl = {
        let control = CustomPageControl(numberOfPages: 2)
        return control
    }()
    
    private lazy var secondBannerView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 12
        view.clipsToBounds = true
        return view
    }()
    
    private lazy var secondBannerContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    private lazy var secondBannerTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "校园洗衣"
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textColor = .white
        label.shadowColor = .black.withAlphaComponent(0.3)
        label.shadowOffset = CGSize(width: 0, height: 1)
        return label
    }()
    
    private lazy var secondBannerButton: UIButton = {
        let button = UIButton(configuration: .filled())
        button.configuration?.baseBackgroundColor = .black.withAlphaComponent(0.7)
        button.configuration?.baseForegroundColor = .white
        button.configuration?.cornerStyle = .medium
        button.configuration?.title = "查看介绍"
        button.configuration?.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20)
        button.addTarget(self, action: #selector(secondBannerButtonTapped), for: .touchUpInside)
        return button
    }()
    
    private var snowEmitterLayer: CAEmitterLayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        loadMockData()
        setupSnowEffect()
    }
    
    private func setupNavigationBar() {
        // 创建一个渐变背景的导航栏
        let titleContainer = UIView(frame: CGRect(x: 0, y: 0, width: 150, height: 44))
        
        // 修改标题样式
        titleLabel.frame = CGRect(x: 16, y: 0, width: 100, height: 26)
        titleLabel.text = "EcoFit"
        titleLabel.font = .systemFont(ofSize: 26, weight: .bold)  // 更大更粗的字体
        titleLabel.textColor = .black  // 改回黑色
        
        // 修改副标题样��
        sloganLabel.frame = CGRect(x: 16, y: 26, width: 120, height: 18)
        sloganLabel.text = "遇见EcoFit邂逅你"
        sloganLabel.font = .systemFont(ofSize: 13, weight: .medium)  // 稍微加粗
        sloganLabel.textColor = UIColor(red: 40/255, green: 167/255, blue: 69/255, alpha: 0.9)
        
        // 添加装饰元素
        let decorationView = UIView(frame: CGRect(x: 8, y: 8, width: 4, height: 28))
        decorationView.backgroundColor = UIColor(red: 198/255, green: 40/255, blue: 40/255, alpha: 1)
        decorationView.layer.cornerRadius = 2
        titleContainer.addSubview(decorationView)
        
        titleContainer.addSubview(titleLabel)
        titleContainer.addSubview(sloganLabel)
        
        // 修改搜索框样式
        let searchBarWidth: CGFloat = 120
        let searchBarHeight: CGFloat = 32  // 稍微增加高度
        
        let searchContainer = UIView(frame: CGRect(x: 0, y: 0, width: searchBarWidth, height: searchBarHeight))
        searchBar.frame = CGRect(x: 0, y: 0, width: searchBarWidth, height: searchBarHeight)
        
        // 美化搜索框
        if let searchField = searchBar.value(forKey: "searchField") as? UITextField {
            searchField.backgroundColor = .white
            searchField.layer.cornerRadius = 16
            searchField.layer.borderWidth = 1
            searchField.layer.borderColor = UIColor(red: 198/255, green: 40/255, blue: 40/255, alpha: 0.2).cgColor
            searchField.layer.shadowColor = UIColor(red: 198/255, green: 40/255, blue: 40/255, alpha: 0.1).cgColor
            searchField.layer.shadowOffset = CGSize(width: 0, height: 2)
            searchField.layer.shadowRadius = 4
            searchField.layer.shadowOpacity = 0.5
            
            // 修改搜索图标颜色
            if let leftView = searchField.leftView as? UIImageView {
                leftView.tintColor = UIColor(red: 198/255, green: 40/255, blue: 40/255, alpha: 0.6)
                leftView.contentMode = .scaleAspectFit
            }
        }
        
        searchContainer.addSubview(searchBar)
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: titleContainer)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: searchContainer)
        
        // 设置导航栏样式
        navigationController?.navigationBar.tintColor = .black
        navigationController?.navigationBar.backgroundColor = .white
        navigationController?.navigationBar.layer.shadowColor = UIColor.black.cgColor
        navigationController?.navigationBar.layer.shadowOffset = CGSize(width: 0, height: 2)
        navigationController?.navigationBar.layer.shadowRadius = 4
        navigationController?.navigationBar.layer.shadowOpacity = 0.05
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // 添加collectionView
        view.addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func loadMockData() {
        products = [
            Models.Product(
                id: "1",
                title: "Crying圣诞红mini波士顿包·圣诞红",
                price: 108.0,
                deposit: 9500,
                images: [],
                imageUrl: "bag1"
            ),
            Models.Product(
                id: "2", 
                title: "「LA」珍妮の圣诞夜宴·原创大蝴蝶结抹胸",
                price: 128.0,
                deposit: 12000,
                images: [],
                imageUrl: "dress1"
            ),
            Models.Product(
                id: "3",
                title: "梁子「温莎古堡」粉色围巾领复古大衣",
                price: 168.0,
                deposit: 15000,
                images: [],
                imageUrl: "coat1"
            ),
            Models.Product(
                id: "4",
                title: "麋鹿小姐｜圣诞红色包臀裙",
                price: 148.0,
                deposit: 13000,
                images: [],
                imageUrl: "dress2"
            ),
            Models.Product(
                id: "5",
                title: "YSL SOLFERINO 中号包",
                price: 88.0,
                deposit: 8000,
                images: [],
                imageUrl: "bag2"
            ),
            Models.Product(
                id: "6",
                title: "Zimmermann 蕾丝雪纺连衣裙",
                price: 158.0,
                deposit: 14000,
                images: [],
                imageUrl: "dress3"
            ),
            Models.Product(
                id: "7",
                title: "Toteme 羊毛阔腿裤",
                price: 78.0,
                deposit: 7000,
                images: [],
                imageUrl: "pants1"
            ),
            Models.Product(
                id: "8",
                title: "Max Mara 羊绒大衣",
                price: 198.0,
                deposit: 18000,
                images: [],
                imageUrl: "coat2"
            ),
            Models.Product(
                id: "9",
                title: "Theory 职业西装套装",
                price: 168.0,
                deposit: 15000,
                images: [],
                imageUrl: "suit1"
            ),
            Models.Product(
                id: "10",
                title: "Self-Portrait 百褶裙",
                price: 88.0,
                deposit: 8000,
                images: [],
                imageUrl: "skirt1"
            ),
            Models.Product(
                id: "11",
                title: "Gucci Marmont 链条包",
                price: 128.0,
                deposit: 12000,
                images: [],
                imageUrl: "bag3"
            ),
            Models.Product(
                id: "12",
                title: "Prada Re-Edition 2005 尼龙包",
                price: 98.0,
                deposit: 9000,
                images: [],
                imageUrl: "bag4"
            )
        ]
        collectionView.reloadData()
    }
    
    @objc private func bannerButtonTapped() {
        // 处理按钮点击事件
        print("Banner button tapped")
    }
    
    @objc private func secondBannerButtonTapped() {
        print("Second banner button tapped")
    }
    
    private func setupSnowEffect() {
        let snowEmitter = CAEmitterLayer()
        snowEmitter.emitterPosition = CGPoint(x: view.bounds.width / 2, y: -50)
        snowEmitter.emitterShape = .line
        snowEmitter.emitterSize = CGSize(width: view.bounds.width, height: 1)
        
        let snowflake = CAEmitterCell()
        snowflake.contents = UIImage(systemName: "snow")?.cgImage
        snowflake.birthRate = 1
        snowflake.lifetime = 20
        snowflake.velocity = 50
        snowflake.velocityRange = 20
        snowflake.yAcceleration = 10
        snowflake.scale = 0.1
        snowflake.scaleRange = 0.05
        snowflake.spin = 0.5
        snowflake.spinRange = 1
        snowflake.color = UIColor.white.cgColor
        
        snowEmitter.emitterCells = [snowflake]
        view.layer.addSublayer(snowEmitter)
        
        self.snowEmitterLayer = snowEmitter
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // 显示雪花效果
        snowEmitterLayer?.birthRate = 1
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        // 隐藏雪花效果
        snowEmitterLayer?.birthRate = 0
    }
}

// MARK: - UICollectionViewDataSource
extension HomeViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return products.count
    }
    
    func collectionView(_ collectionView: UICollectionView, 
                       cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeProductCell", 
                                                          for: indexPath) as? HomeProductCell else {
            return UICollectionViewCell()
        }
        let product = products[indexPath.item]
        cell.configure(with: product)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                       viewForSupplementaryElementOfKind kind: String,
                       at indexPath: IndexPath) -> UICollectionReusableView {
        if kind == UICollectionView.elementKindSectionHeader {
            let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: "BannerHeader",
                for: indexPath) as! BannerHeaderView
            header.configure()
            return header
        }
        return UICollectionReusableView()
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension HomeViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 16
        let width = (view.bounds.width - padding * 3) / 2
        return CGSize(width: width, height: width * 1.8)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 24, left: 16, bottom: 16, right: 16)
    }
    
    func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 20
    }
    
    func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 16
    }
    
    func collectionView(_ collectionView: UICollectionView,
                       layout collectionViewLayout: UICollectionViewLayout,
                       referenceSizeForHeaderInSection section: Int) -> CGSize {
        // Banner的高度
        return CGSize(width: view.bounds.width, height: view.bounds.height * 0.6)
    }
}

// MARK: - UIScrollViewDelegate
extension HomeViewController: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offset = scrollView.contentOffset.y
        
        // 获取header视图
        if let header = collectionView.supplementaryView(
            forElementKind: UICollectionView.elementKindSectionHeader,
            at: IndexPath(item: 0, section: 0)) as? BannerHeaderView {
            
            // 调整参数
            let bannerHeight = view.bounds.height * 0.6
            let fadeOutThreshold: CGFloat = 800  // 大幅增加淡出阈值
            let translateThreshold: CGFloat = 600  // 增加位移阈值
            
            // 防止向上滑动超过banner
            if offset < 0 {
                collectionView.contentOffset.y = 0
                return
            }
            
            if offset > 0 {
                // banner的淡出效果 - 使用自定义曲线让淡出更加平滑
                let fadeProgress = pow(min(offset / fadeOutThreshold, 1.0), 2.0)  // 使用平方函数使淡出更加渐进
                
                // 商品列表的位移效果
                let translateProgress = min(offset / translateThreshold, 1.0)
                let translateY = -offset * (1.0 + translateProgress * 0.5)  // 减小位移速度
                
                // 应用变换
                header.applyScrollEffect(
                    alpha: 1 - fadeProgress,
                    transform: CGAffineTransform(translationX: 0, y: translateY)
                )
                
                // 处理导航栏 - 延迟导航栏的隐藏
                if !isNavigationBarHidden && offset > 100 {  // 增加触发阈值
                    UIView.animate(withDuration: 0.3) {  // 增加动画时长
                        self.navigationController?.navigationBar.transform = CGAffineTransform(translationX: 0, y: -91)
                        self.navigationController?.navigationBar.alpha = 0
                    }
                    isNavigationBarHidden = true
                }
                
                // 优化商品列表的补位效果 - 延迟补位开始时机
                if fadeProgress > 0.8 {  // 延迟补位开始时机
                    let compensationProgress = (fadeProgress - 0.8) / 0.2  // 将补位过程集中在最后20%
                    let compensation = bannerHeight * pow(compensationProgress, 1.5)  // 使用幂函数使补位更加平滑
                    
                    // 使用动画使过渡更平滑
                    UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseOut) {
                        self.collectionView.contentInset = UIEdgeInsets(
                            top: max(0, bannerHeight - compensation),
                            left: 0,
                            bottom: 0,
                            right: 0
                        )
                    }
                }
            } else {
                // 重置所有效果
                header.applyScrollEffect(alpha: 1, transform: .identity)
                
                UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseOut) {
                    self.collectionView.contentInset = UIEdgeInsets(
                        top: bannerHeight,
                        left: 0,
                        bottom: 0,
                        right: 0
                    )
                }
                
                // 重置导航栏
                if isNavigationBarHidden {
                    UIView.animate(withDuration: 0.3) {
                        self.navigationController?.navigationBar.transform = .identity
                        self.navigationController?.navigationBar.alpha = 1
                    }
                    isNavigationBarHidden = false
                }
            }
        }
    }
}

// MARK: - UICollectionViewDelegate
extension HomeViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let product = products[indexPath.item]
        let detailVC = ProductDetailViewController()
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.product = product
        navigationController?.pushViewController(detailVC, animated: true)
    }
} 