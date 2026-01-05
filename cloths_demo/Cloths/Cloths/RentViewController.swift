import UIKit

class RentViewController: UIViewController {
    
    // 搜索框
    private lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "搜索"
        searchBar.searchBarStyle = .minimal
        searchBar.backgroundColor = .systemGray6
        searchBar.layer.cornerRadius = 15
        searchBar.layer.masksToBounds = true
        
        // 调整搜索框内部样式
        if let searchField = searchBar.value(forKey: "searchField") as? UITextField {
            searchField.backgroundColor = .systemGray6
            searchField.layer.cornerRadius = 15
            searchField.layer.masksToBounds = true
            
            // 调整搜索图标
            if let leftView = searchField.leftView as? UIImageView {
                leftView.tintColor = .gray
                leftView.contentMode = .scaleAspectFit
            }
        }
        return searchBar
    }()
    
    // 顶部分类导航栏
    private lazy var categoryView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 分类按钮
    private lazy var clothesButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("衣服", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(categoryButtonTapped(_:)), for: .touchUpInside)
        button.tag = 0  // 添加tag以区分按钮
        return button
    }()
    
    private lazy var accessoriesButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("配饰", for: .normal)
        button.setTitleColor(.gray, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(categoryButtonTapped(_:)), for: .touchUpInside)
        button.tag = 1  // 添加tag以区分按钮
        return button
    }()
    
    // 添加节日专区按钮
    private lazy var festivalButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("节日专区", for: .normal)
        button.setTitleColor(.gray, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(categoryButtonTapped(_:)), for: .touchUpInside)
        button.tag = 2  // 添加tag以区分按钮
        return button
    }()
    
    // 选中指示器
    private lazy var indicatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.layer.cornerRadius = 1
        return view
    }()
    
    // 商品列表
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 16
        
        // 调整商品卡片的尺寸
        let padding: CGFloat = 16
        let width = (UIScreen.main.bounds.width - padding * 3) / 2
        layout.itemSize = CGSize(width: width, height: width * 2.4)
        layout.sectionInset = UIEdgeInsets(top: padding, left: padding, bottom: padding, right: padding)
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(ProductCell.self, forCellWithReuseIdentifier: "ProductCell")
        
        
        // 207 = categoryCollectionView(110) + topFilterCollectionView(30) + filterCollectionView(32) + 间距(35)
        collectionView.contentInset = UIEdgeInsets(top: 207, left: 0, bottom: 0, right: 0)
        collectionView.verticalScrollIndicatorInsets = UIEdgeInsets(top: 207, left: 0, bottom: 0, right: 0)
        
        return collectionView
    }()
    
    private var products: [Models.Product] = []
    
    private let filterCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 20
        layout.minimumLineSpacing = 20
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        
        // 计算总内容宽度并设置内边距使其居中
        let totalWidth = CGFloat(3) * 80 // 3个项目，每个80宽
        let spacing = CGFloat(2) * 20 // 2个间距，每个20
        let contentWidth = totalWidth + spacing
        let screenWidth = UIScreen.main.bounds.width
        let horizontalInset = (screenWidth - contentWidth) / 2
        
        cv.contentInset = UIEdgeInsets(top: 0, left: horizontalInset, bottom: 0, right: horizontalInset)
        return cv
    }()
    
    private let filters = ["S", "天气", "颜色"]
    
    private let topFilterCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 20
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        return cv
    }()
    
    private let topFilters = ["西装外套", "连衣裙", "套装", "衬衫", "风衣", "毛衫", "半裙", "上衣", "汉服"]
    
    private let categoryCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 0
        layout.minimumLineSpacing = 0
        layout.sectionInset = .zero
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .white
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.isScrollEnabled = false
        return collectionView
    }()
    
    private let categories = [
        ("汉服", "category_hanfu"),      // 汉服分类图标
        ("洛丽塔", "category_lolita"),   // 洛丽塔分类图标
        ("COS服", "category_cosplay"),   // COS服分类图标
        ("打歌服", "category_dance")     // 打歌服分类图标
    ]
    
    // 创建一个容器视图来包含所有要隐藏的元素
    private let headerContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 添加一个属性来存储所有商品
    private var allProducts: [Models.Product] = []
    
    // 添加一个属性来记录当前选中的筛选器
    private var selectedFilter: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        setupTopFilters()
        setupFilterCollectionView()
        loadMockData()
        
        // 确保初始状态下没有选中的选项
        if let topFilterCell = topFilterCollectionView.cellForItem(at: IndexPath(item: 0, section: 0)) as? TopFilterCell {
            topFilterCell.isSelected = false
        }
    }
    
    private func setupNavigationBar() {
        // 设置搜索栏在左侧
        let searchContainer = UIView(frame: CGRect(x: 0, y: 0, width: 150, height: 30))
        searchBar.frame = searchContainer.bounds
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: searchContainer)
        
        // 修改分类按钮容器的宽度，使其更宽以容纳三个按钮和间距
        let categoryContainer = UIView(frame: CGRect(x: 0, y: 0, width: 250, height: 44))
        categoryContainer.backgroundColor = .clear
        
        // 添加分类按钮到容器中
        categoryContainer.addSubview(clothesButton)
        categoryContainer.addSubview(accessoriesButton)
        categoryContainer.addSubview(festivalButton)
        categoryContainer.addSubview(indicatorView)
        
        // 置分类按钮约束
        clothesButton.translatesAutoresizingMaskIntoConstraints = false
        accessoriesButton.translatesAutoresizingMaskIntoConstraints = false
        festivalButton.translatesAutoresizingMaskIntoConstraints = false
        indicatorView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // 修改按钮约束，使其居中显示
            clothesButton.centerYAnchor.constraint(equalTo: categoryContainer.centerYAnchor),
            clothesButton.centerXAnchor.constraint(equalTo: categoryContainer.centerXAnchor, constant: -80), // 左边按钮
            
            accessoriesButton.centerYAnchor.constraint(equalTo: categoryContainer.centerYAnchor),
            accessoriesButton.centerXAnchor.constraint(equalTo: categoryContainer.centerXAnchor), // 中间按钮
            
            festivalButton.centerYAnchor.constraint(equalTo: categoryContainer.centerYAnchor),
            festivalButton.centerXAnchor.constraint(equalTo: categoryContainer.centerXAnchor, constant: 80), // 右边按钮
            
            indicatorView.topAnchor.constraint(equalTo: clothesButton.bottomAnchor, constant: 2),
            indicatorView.centerXAnchor.constraint(equalTo: clothesButton.centerXAnchor),
            indicatorView.widthAnchor.constraint(equalToConstant: 20),
            indicatorView.heightAnchor.constraint(equalToConstant: 2)
        ])
        
        navigationItem.titleView = categoryContainer
        
        // 移除导航栏底部线条
        navigationController?.navigationBar.shadowImage = UIImage()
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // 添加基础视图
        view.addSubview(categoryView)
        view.addSubview(collectionView)
        view.addSubview(headerContainerView)
        
        // 添加分类按钮到 categoryView
        categoryView.addSubview(clothesButton)
        categoryView.addSubview(accessoriesButton)
        categoryView.addSubview(festivalButton)
        categoryView.addSubview(indicatorView)
        
        // 添加要隐藏的元素到 headerContainerView
        headerContainerView.addSubview(categoryCollectionView)
        headerContainerView.addSubview(topFilterCollectionView)
        headerContainerView.addSubview(filterCollectionView)
        
        // 设置所有视图的 translatesAutoresizingMaskIntoConstraints
        [categoryView, collectionView, headerContainerView, 
         clothesButton, accessoriesButton, festivalButton, indicatorView,
         categoryCollectionView, topFilterCollectionView, filterCollectionView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // categoryView 约束
            categoryView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            categoryView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            categoryView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            categoryView.heightAnchor.constraint(equalToConstant: 44),
            
            // 分类按钮约束
            clothesButton.centerYAnchor.constraint(equalTo: categoryView.centerYAnchor),
            clothesButton.centerXAnchor.constraint(equalTo: categoryView.centerXAnchor, constant: -50),
            
            accessoriesButton.centerYAnchor.constraint(equalTo: categoryView.centerYAnchor),
            accessoriesButton.centerXAnchor.constraint(equalTo: categoryView.centerXAnchor, constant: 50),
            
            festivalButton.centerYAnchor.constraint(equalTo: categoryView.centerYAnchor),
            festivalButton.centerXAnchor.constraint(equalTo: categoryView.centerXAnchor, constant: 50),
            
            indicatorView.bottomAnchor.constraint(equalTo: categoryView.bottomAnchor),
            indicatorView.centerXAnchor.constraint(equalTo: clothesButton.centerXAnchor),
            indicatorView.widthAnchor.constraint(equalToConstant: 20),
            indicatorView.heightAnchor.constraint(equalToConstant: 2),
            
            // collectionView 约束
            collectionView.topAnchor.constraint(equalTo: categoryView.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            // headerContainerView 约束
            headerContainerView.topAnchor.constraint(equalTo: categoryView.bottomAnchor),
            headerContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            headerContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            // categoryCollectionView 约束
            categoryCollectionView.topAnchor.constraint(equalTo: headerContainerView.topAnchor),
            categoryCollectionView.leadingAnchor.constraint(equalTo: headerContainerView.leadingAnchor),
            categoryCollectionView.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor),
            categoryCollectionView.heightAnchor.constraint(equalToConstant: 110),
            
            // topFilterCollectionView 约束
            topFilterCollectionView.topAnchor.constraint(equalTo: categoryCollectionView.bottomAnchor, constant: 10),
            topFilterCollectionView.leadingAnchor.constraint(equalTo: headerContainerView.leadingAnchor),
            topFilterCollectionView.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor),
            topFilterCollectionView.heightAnchor.constraint(equalToConstant: 30),
            
            // filterCollectionView 约束
            filterCollectionView.topAnchor.constraint(equalTo: topFilterCollectionView.bottomAnchor, constant: 15),
            filterCollectionView.leadingAnchor.constraint(equalTo: headerContainerView.leadingAnchor),
            filterCollectionView.trailingAnchor.constraint(equalTo: headerContainerView.trailingAnchor),
            filterCollectionView.heightAnchor.constraint(equalToConstant: 32),
            filterCollectionView.bottomAnchor.constraint(equalTo: headerContainerView.bottomAnchor)
        ])
        
        setupCategoryCollectionView()
        setupTopFilters()
        setupFilterCollectionView()
    }
    
    private func setupFilterCollectionView() {
        filterCollectionView.delegate = self
        filterCollectionView.dataSource = self
        filterCollectionView.register(FilterCell.self, forCellWithReuseIdentifier: FilterCell.identifier)
    }
    
    private func setupTopFilters() {
        topFilterCollectionView.delegate = self
        topFilterCollectionView.dataSource = self
        topFilterCollectionView.register(TopFilterCell.self, forCellWithReuseIdentifier: TopFilterCell.identifier)
        topFilterCollectionView.contentInset = UIEdgeInsets(top: 0, left: 15, bottom: 0, right: 15)
        
        // 默认选中第一个选项
        let indexPath = IndexPath(item: 0, section: 0)
        topFilterCollectionView.selectItem(at: indexPath, animated: false, scrollPosition: .left)
    }
    
    @objc private func categoryButtonTapped(_ sender: UIButton) {
        // 重置所有按钮颜色
        [clothesButton, accessoriesButton, festivalButton].forEach { button in
            button.setTitleColor(.gray, for: .normal)
        }
        
        // 设置选中按钮颜色
        sender.setTitleColor(.black, for: .normal)
        
        // 移动指示器
        UIView.animate(withDuration: 0.3) {
            switch sender.tag {
            case 0:  // 衣服
                self.indicatorView.transform = .identity
                self.loadClothesData()
            case 1:  // 配饰
                let offsetX = self.accessoriesButton.center.x - self.clothesButton.center.x
                self.indicatorView.transform = CGAffineTransform(translationX: offsetX, y: 0)
                self.loadAccessoriesData()
            case 2:  // 节日专区
                let offsetX = self.festivalButton.center.x - self.clothesButton.center.x
                self.indicatorView.transform = CGAffineTransform(translationX: offsetX, y: 0)
                self.loadFestivalData()
            default:
                break
            }
        }
    }
    
    private func loadClothesData() {
        products = [
            Models.Product(
                id: "1",
                title: "Burberry 经典风衣",
                price: 188.0,
                deposit: 16000,
                images: [],
                imageUrl: "coat3"
            ),
            Models.Product(
                id: "2",
                title: "Valentino 蝴蝶结连衣裙",
                price: 168.0,
                deposit: 15000,
                images: [],
                imageUrl: "dress4"
            ),
            Models.Product(
                id: "3",
                title: "Fendi Baguette 手提包",
                price: 118.0,
                deposit: 11000,
                images: [],
                imageUrl: "bag5"
            ),
            Models.Product(
                id: "4",
                title: "Bottega Veneta 编织包",
                price: 138.0,
                deposit: 13000,
                images: [],
                imageUrl: "bag6"
            ),
            Models.Product(
                id: "5",
                title: "Alexander McQueen 西装外套",
                price: 178.0,
                deposit: 16000,
                images: [],
                imageUrl: "coat4"
            ),
            Models.Product(
                id: "6",
                title: "Isabel Marant 针织开衫",
                price: 88.0,
                deposit: 8000,
                images: [],
                imageUrl: "sweater1"
            ),
            Models.Product(
                id: "7",
                title: "Acne Studios 牛仔裤",
                price: 68.0,
                deposit: 6000,
                images: [],
                imageUrl: "jeans1"
            ),
            Models.Product(
                id: "8",
                title: "Loewe 拼色针织衫",
                price: 98.0,
                deposit: 9000,
                images: [],
                imageUrl: "sweater2"
            ),
            Models.Product(
                id: "9",
                title: "Miu Miu 百褶短裙",
                price: 108.0,
                deposit: 10000,
                images: [],
                imageUrl: "skirt2"
            ),
            Models.Product(
                id: "10",
                title: "Saint Laurent 皮夹克",
                price: 208.0,
                deposit: 19000,
                images: [],
                imageUrl: "jacket1"
            ),
            Models.Product(
                id: "11",
                title: "Chloe 真丝衬衫",
                price: 88.0,
                deposit: 8000,
                images: [],
                imageUrl: "shirt1"
            ),
            Models.Product(
                id: "12",
                title: "Balenciaga 卫衣",
                price: 98.0,
                deposit: 9000,
                images: [],
                imageUrl: "hoodie1"
            ),
            Models.Product(
                id: "13",
                title: "Hermès 真丝方巾",
                price: 68.0,
                deposit: 6000,
                images: [],
                imageUrl: "scarf1"
            ),
            Models.Product(
                id: "14",
                title: "Prada 尼龙半身裙",
                price: 88.0,
                deposit: 8000,
                images: [],
                imageUrl: "skirt3"
            ),
            Models.Product(
                id: "15",
                title: "Gucci 羊毛针织衫",
                price: 108.0,
                deposit: 10000,
                images: [],
                imageUrl: "sweater3"
            ),
            Models.Product(
                id: "16",
                title: "Dior 提花针织开衫",
                price: 128.0,
                deposit: 12000,
                images: [],
                imageUrl: "cardigan1"
            ),
            Models.Product(
                id: "17",
                title: "Fendi 羊绒围巾",
                price: 58.0,
                deposit: 5000,
                images: [],
                imageUrl: "scarf2"
            ),
            Models.Product(
                id: "18",
                title: "Chanel 小香风外套",
                price: 188.0,
                deposit: 18000,
                images: [],
                imageUrl: "jacket2"
            ),
            Models.Product(
                id: "19",
                title: "YSL 丝绒连衣裙",
                price: 158.0,
                deposit: 15000,
                images: [],
                imageUrl: "dress5"
            ),
            Models.Product(
                id: "20",
                title: "Celine 阔腿牛仔裤",
                price: 78.0,
                deposit: 7000,
                images: [],
                imageUrl: "jeans2"
            ),
            Models.Product(
                id: "21",
                title: "Bottega Veneta 皮衣",
                price: 198.0,
                deposit: 19000,
                images: [],
                imageUrl: "leather1"
            ),
            Models.Product(
                id: "22",
                title: "Max Mara 羊毛大衣",
                price: 218.0,
                deposit: 20000,
                images: [],
                imageUrl: "coat5"
            ),
            Models.Product(
                id: "23",
                title: "Valentino 蕾丝上衣",
                price: 138.0,
                deposit: 13000,
                images: [],
                imageUrl: "top1"
            ),
            Models.Product(
                id: "24",
                title: "Burberry 风衣",
                price: 168.0,
                deposit: 16000,
                images: [],
                imageUrl: "trench1"
            )
        ]
        collectionView.reloadData()
    }
    
    private func loadAccessoriesData() {
        products = [
            Models.Product(
                id: "13",
                title: "项链",
                price: 9.9,
                deposit: 0,
                images: [],
                imageUrl: "necklace1"
            ),
            Models.Product(
                id: "14",
                title: "手链",
                price: 7.9,
                deposit: 0,
                images: [],
                imageUrl: "bracelet1"
            ),
            Models.Product(
                id: "15",
                title: "耳环",
                price: 6,
                deposit: 0,
                images: [],
                imageUrl: "earring1"
            ),
            Models.Product(
                id: "16",
                title: "戒指",
                price: 6.9,
                deposit: 0,
                images: [],
                imageUrl: "ring1"
            ),
            Models.Product(
                id: "17",
                title: "手表",
                price: 12.9,
                deposit: 0,
                images: [],
                imageUrl: "necklace1"
            ),
            Models.Product(
                id: "18",
                title: "发",
                price: 4.9,
                deposit: 0,
                images: [],
                imageUrl: "bracelet1"
            ),
            Models.Product(
                id: "19",
                title: "胸针",
                price: 8.9,
                deposit: 0,
                images: [],
                imageUrl: "earring1"
            ),
            Models.Product(
                id: "20",
                title: "墨镜",
                price: 15.9,
                deposit: 0,
                images: [],
                imageUrl: "ring1"
            ),
            Models.Product(
                id: "21",
                title: "帽子",
                price: 11.9,
                deposit: 0,
                images: [],
                imageUrl: "necklace1"
            ),
            Models.Product(
                id: "22",
                title: "围巾",
                price: 13.9,
                deposit: 0,
                images: [],
                imageUrl: "bracelet1"
            ),
            Models.Product(
                id: "23",
                title: "手包",
                price: 19.9,
                deposit: 0,
                images: [],
                imageUrl: "earring1"
            ),
            Models.Product(
                id: "24",
                title: "腰带",
                price: 11,
                deposit: 0,
                images: [],
                imageUrl: "ring1"
            )
        ]
        collectionView.reloadData()
    }
    
    private func loadFestivalData() {
        products = [
            Models.Product(
                id: "f1",
                title: "圣诞主题毛衣",
                price: 88.0,
                deposit: 5000,
                images: [],
                imageUrl: "christmas_sweater1"
            ),
            Models.Product(
                id: "f2",
                title: "圣诞老人套装",
                price: 128.0,
                deposit: 8000,
                images: [],
                imageUrl: "santa_costume1"
            ),
            // ... 添加更多节日相关商品
        ]
        collectionView.reloadData()
    }
    
    private func loadMockData() {
        // 将所有商品加载到 allProducts 中
        allProducts = [
            Models.Product(
                id: "empty1",
                title: "VICUTU 羊毛双排扣西装",
                price: 48.0,
                deposit: 1800,
                images: [],
                imageUrl: "suit_placeholder1"
            ),
            Models.Product(
                id: "empty2",
                title: "Hugo Boss 商务修身西装",
                price: 45.0,
                deposit: 1500,
                images: [],
                imageUrl: "suit_placeholder2"
            ),
            Models.Product(
                id: "empty3",
                title: "Self-Portrait 蕾丝连衣裙",
                price: 42.0,
                deposit: 1200,
                images: [],
                imageUrl: "dress_placeholder1"
            ),
            Models.Product(
                id: "empty4",
                title: "Zimmermann 真丝印花长裙",
                price: 49.0,
                deposit: 2000,
                images: [],
                imageUrl: "dress_placeholder2"
            ),
            Models.Product(
                id: "empty5",
                title: "明华堂 传统绣花汉服",
                price: 38.0,
                deposit: 1000,
                images: [],
                imageUrl: "hanfu_placeholder1"
            ),
            Models.Product(
                id: "empty6",
                title: "重回汉唐 立领刺绣汉服",
                price: 42.0,
                deposit: 1200,
                images: [],
                imageUrl: "hanfu_placeholder2"
            ),
            // 原有的商品数据
            Models.Product(
                id: "1",
                title: "Max Mara 羊毛大衣",
                price: 49.0,
                deposit: 1800,
                images: [],
                imageUrl: "coat1"
            ),
            // ... 其他原有商品 ...
        ]
        
        // 初始显示所有商品
        products = allProducts
        collectionView.reloadData()
    }
    
    // 修改筛选方法
    private func filterProducts(by category: String?) {
        // 准备新的商品数据
        let newProducts: [Models.Product]
        
        if category == "汉服" {
            newProducts = allProducts.filter { product in
                return product.title.lowercased().contains("汉服")
            }
        } else if category == nil {
            newProducts = allProducts
        } else {
            newProducts = allProducts.filter { product in
                return product.title.lowercased().contains(category!.lowercased())
            }
        }
        
        // 添加淡入淡出动画
        UIView.transition(with: collectionView,
                         duration: 0.3,
                         options: .transitionCrossDissolve,
                         animations: {
            self.products = newProducts
            self.collectionView.reloadData()
        })
    }
    
    // 添加设置 categoryCollectionView 的方法
    private func setupCategoryCollectionView() {
        categoryCollectionView.delegate = self
        categoryCollectionView.dataSource = self
        categoryCollectionView.register(SimpleCategoryCell.self, forCellWithReuseIdentifier: "SimpleCategoryCell")
    }
}

// MARK: - UICollectionViewDataSource
extension RentViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == categoryCollectionView {
            return categories.count
        } else if collectionView == topFilterCollectionView {
            return topFilters.count
        } else if collectionView == filterCollectionView {
            return filters.count
        }
        return products.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == categoryCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SimpleCategoryCell", for: indexPath) as! SimpleCategoryCell
            let (title, imageName) = categories[indexPath.item]
            cell.configure(title: title, imageName: imageName)
            return cell
        } else if collectionView == topFilterCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TopFilterCell.identifier, for: indexPath) as! TopFilterCell
            cell.configure(with: topFilters[indexPath.item])
            return cell
        } else if collectionView == filterCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: FilterCell.identifier, for: indexPath) as! FilterCell
            cell.configure(with: filters[indexPath.item])
            return cell
        }
        // 商品列表的 cell
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProductCell", for: indexPath) as? ProductCell else {
            return UICollectionViewCell()
        }
        let product = products[indexPath.item]
        cell.configure(with: product)
        return cell
    }
}

// MARK: - UICollectionViewDelegate
extension RentViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == topFilterCollectionView {
            // 如果点击已选中的项目，取消选中
            if let selectedFilter = selectedFilter, selectedFilter == topFilters[indexPath.item] {
                self.selectedFilter = nil
                collectionView.deselectItem(at: indexPath, animated: true)
                filterProducts(by: nil)
            } else {
                let selectedCategory = topFilters[indexPath.item]
                selectedFilter = selectedCategory
                filterProducts(by: selectedCategory)
            }
        } else if collectionView == self.collectionView {
            // 只有在主商品列表中才处理商品详情
            let product = products[indexPath.item]
            let detailVC = ProductDetailViewController()
            detailVC.hidesBottomBarWhenPushed = true
            detailVC.product = product
            
            // 添加这些行来保持导航栏状态
            navigationController?.setNavigationBarHidden(false, animated: false)
            navigationController?.navigationBar.isTranslucent = false
            navigationController?.navigationBar.backgroundColor = .white
            
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension RentViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == categoryCollectionView {
            let width = UIScreen.main.bounds.width / CGFloat(categories.count)
            return CGSize(width: width, height: 100)
        } else if collectionView == topFilterCollectionView {
            let title = topFilters[indexPath.item]
            let width = title.size(withAttributes: [.font: UIFont.systemFont(ofSize: 13)]).width + 20
            return CGSize(width: width, height: 30)
        } else if collectionView == filterCollectionView {
            return CGSize(width: 80, height: 32)
        }
        // 商品列表的尺寸
        let padding: CGFloat = 16
        let width = (UIScreen.main.bounds.width - padding * 3) / 2
        return CGSize(width: width, height: width * 2.2)
    }
}

// 修改 UIScrollViewDelegate 方法
extension RentViewController: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView == collectionView else { return }
        
        let offsetY = scrollView.contentOffset.y + scrollView.contentInset.top
        headerContainerView.transform = CGAffineTransform(translationX: 0, y: -offsetY)
    }
} 