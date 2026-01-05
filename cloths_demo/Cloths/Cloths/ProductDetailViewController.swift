import UIKit

class ProductDetailViewController: UIViewController {
    
    // 商品图片轮播
    private let imageCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 0
        layout.minimumInteritemSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .white
        cv.isPagingEnabled = true
        cv.showsHorizontalScrollIndicator = false
        return cv
    }()
    
    // 页面指示器
    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPageIndicatorTintColor = .black
        pc.pageIndicatorTintColor = .systemGray4
        pc.currentPage = 0
        return pc
    }()
    
    // 返回按钮
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        button.tintColor = .black
        button.backgroundColor = .clear
        return button
    }()
    
    // 商品信息容器
    private let infoContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 价格标签
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .medium)
        label.textColor = .black
        return label
    }()
    
    // 会员价标签
    private let memberPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .systemGreen
        label.backgroundColor = .systemGreen.withAlphaComponent(0.1)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        label.textAlignment = .center
        return label
    }()
    
    // 非会员价格标签
    private let nonMemberPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .systemGray
        return label
    }()
    
    // 信用免押标签
    private let creditLabel: UILabel = {
        let label = UILabel()
        label.text = "信用免押"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemBlue
        label.backgroundColor = .systemBlue.withAlphaComponent(0.1)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        label.textAlignment = .center
        return label
    }()
    
    // 商品标题
    public let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18)
        label.textColor = .black
        label.numberOfLines = 2
        return label
    }()
    
    // 押金信息
    public let depositLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.textColor = .systemGray
        return label
    }()
    
    // 底部操作栏
    private let bottomBar: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        let separator = UIView()
        separator.backgroundColor = .systemGray5
        view.addSubview(separator)
        separator.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            separator.topAnchor.constraint(equalTo: view.topAnchor),
            separator.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            separator.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            separator.heightAnchor.constraint(equalToConstant: 0.5)
        ])
        return view
    }()
    
    // 客服按钮
    private let serviceButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 16)
        button.setImage(UIImage(systemName: "headphones", withConfiguration: config), for: .normal)
        button.setTitle(" 客服", for: .normal)
        button.tintColor = .darkGray
        button.titleLabel?.font = .systemFont(ofSize: 13)
        return button
    }()
    
    // 收藏按钮
    private let favoriteButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 16)
        button.setImage(UIImage(systemName: "heart", withConfiguration: config), for: .normal)
        button.setTitle(" 收藏", for: .normal)
        button.tintColor = .darkGray
        button.titleLabel?.font = .systemFont(ofSize: 13)
        return button
    }()
    
    // 免押租按钮
    private lazy var rentButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("免押租", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .black
        button.layer.cornerRadius = 4
        button.titleLabel?.font = .systemFont(ofSize: 16)
        return button
    }()
    
    // 分段控制器
    private let segmentedControl: UISegmentedControl = {
        let items = ["商品详情", "租赁说明", "常见问题"]
        let sc = UISegmentedControl(items: items)
        sc.selectedSegmentIndex = 0
        
        // 完全移除默认样式
        sc.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        sc.setBackgroundImage(UIImage(), for: .selected, barMetrics: .default)
        sc.setDividerImage(UIImage(), forLeftSegmentState: .normal, rightSegmentState: .normal, barMetrics: .default)
        
        // 设置文字样式
        sc.setTitleTextAttributes([
            .font: UIFont.systemFont(ofSize: 15),
            .foregroundColor: UIColor.systemGray
        ], for: .normal)
        
        sc.setTitleTextAttributes([
            .font: UIFont.systemFont(ofSize: 15, weight: .medium),
            .foregroundColor: UIColor.black
        ], for: .selected)
        
        return sc
    }()
    
    // 下划线指示器
    private let indicatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.layer.cornerRadius = 1.5  // 让指示器更细一些
        return view
    }()
    
    // 商品详情内容视图
    private let detailContentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 商品属性标签
    private let attributesStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 15
        stack.distribution = .fill
        return stack
    }()
    
    // 添加 ScrollView
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsVerticalScrollIndicator = true
        sv.backgroundColor = .white
        sv.alwaysBounceVertical = true
        return sv
    }()
    
    // 添加内容容器视图
    private let contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 添加租赁信息视图
    private let rentInfoView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 4
        return view
    }()
    
    private let rentInfoLabel: UILabel = {
        let label = UILabel()
        label.text = "7天起租·可续租·不可买断"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // 在类的属性部分添加
    private var detailContentHeight: CGFloat = 0
    
    // 添加评论相关的 UI 组件
    private let commentsContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        
        // 创建渐变分割线容器
        let commentSeparator = UIView()
        commentSeparator.backgroundColor = .clear
        view.addSubview(commentSeparator)
        
        // 添加渐变层
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.systemGray5.cgColor,
            UIColor.systemGray6.cgColor,
            UIColor.white.cgColor
        ]
        gradientLayer.locations = [0, 0.3, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
        commentSeparator.layer.addSublayer(gradientLayer)
        
        commentSeparator.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            commentSeparator.topAnchor.constraint(equalTo: view.topAnchor),
            commentSeparator.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            commentSeparator.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            commentSeparator.heightAnchor.constraint(equalToConstant: 10)  // 调整渐变区域的高度
        ])
        
        // 更新渐变层的frame
        gradientLayer.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 10)
        
        return view
    }()
    
    private let commentsHeaderView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let userImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 20
        imageView.backgroundColor = .systemGray6
        return imageView
    }()
    
    private let userNameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        return label
    }()
    
    private let userInfoLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    private let likesButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "hand.thumbsup"), for: .normal)
        button.tintColor = .systemGray
        return button
    }()
    
    private let likesCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    private let commentTextLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        label.numberOfLines = 0
        return label
    }()
    
    // 添加第二个评论的 UI 组件
    private let secondCommentsHeaderView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let secondUserImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 20
        imageView.backgroundColor = .systemGray6
        return imageView
    }()
    
    private let secondUserNameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        return label
    }()
    
    private let secondUserInfoLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    private let secondLikesButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "hand.thumbsup"), for: .normal)
        button.tintColor = .systemGray
        return button
    }()
    
    private let secondLikesCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    private let secondCommentTextLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        label.numberOfLines = 0
        return label
    }()
    
    // 在类的属性部分添加
    private let commentsTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "uicer晒单"
        label.font = .systemFont(ofSize: 20, weight: .bold)  // 使用粗体
        label.textColor = .black
        return label
    }()
    
    // 在类的属性部分添加
    private let commentImagesContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let commentImageStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        return stack
    }()
    
    // 添加浮层视图
    private let overlayView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        view.alpha = 0
        return view
    }()
    
    private let rentDetailView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 12
        // 只设置部
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        return view
    }()
    
    // 添加日期选择器相关属性
    private let datePickerOverlay: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        view.alpha = 0
        return view
    }()
    
    private let datePickerContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 12
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        return view
    }()
    
    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .dateAndTime
        picker.preferredDatePickerStyle = .wheels
        picker.locale = Locale(identifier: "zh_CN")
        picker.minuteInterval = 10
        
        // 设置最小日期为当前时间
        picker.minimumDate = Date()
        
        // 设置最大日期为一年后（可选）
        let calendar = Calendar.current
        if let maxDate = calendar.date(byAdding: .year, value: 1, to: Date()) {
            picker.maximumDate = maxDate
        }
        
        return picker
    }()
    
    // 类的属性部分加 datePickerView
    private var datePickerView: UIView!
    
    // 添加一个枚举来标识当前选择的是起始还是结束时间
    private enum DatePickerMode {
        case start
        case end
    }
    
    // 添加一个属性来记录当前择模式
    private var currentDatePickerMode: DatePickerMode = .start
    
    // 在类属性部分添加日期选择相关的标签
    private var startDateLabel: UILabel!
    private var startDateValueLabel: UILabel!
    private var endDateLabel: UILabel!
    private var endDateValueLabel: UILabel!
    private var durationLabel: UILabel!
    
    // 修改属性声明
    private let imageView: UIImageView = {  // 改为 UIImageView
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        return iv
    }()
    
    // 添加商品模型属性
    var product: Models.Product? {
        didSet {
            guard let product = product else { return }
            titleLabel.text = product.title
            priceLabel.text = "¥\(Int(product.price))/天"
            depositLabel.text = "押金：¥\(product.deposit)"
            
            // 使用与商品卡片相同的图
            if let image = UIImage(named: product.imageUrl) {
                imageView.image = image  // 使用 imageView 而不是 imageCollectionView
                imageView.contentMode = .scaleAspectFill
            } else {
                // 使用占位图
                let config = UIImage.SymbolConfiguration(pointSize: 40)
                imageView.image = UIImage(systemName: "tshirt.fill", withConfiguration: config)
                imageView.tintColor = .systemGray4
                imageView.contentMode = .center
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupAttributes()
        setupOverlay()
        
        scrollView.delegate = self
        segmentedControl.addTarget(self, action: #selector(segmentChanged(_:)), for: .valueChanged)
        setupDatePicker()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // 确保导航栏显示
        navigationController?.setNavigationBarHidden(false, animated: false)
        navigationController?.navigationBar.isTranslucent = false
        navigationController?.navigationBar.backgroundColor = .white
        
        // 添加这行来隐藏导航栏的返回按钮
        navigationItem.hidesBackButton = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        // 恢复导航栏的原始状态
        navigationController?.navigationBar.isTranslucent = true
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // 只添加返回按钮，移除分享按钮相关代码
        view.addSubview(backButton)
        
        // 添加返回按钮点击事件
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        // 修改返回按钮的约束，调整位置到导航栏的高度
        backButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),  // 移除 constant: 10
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalToConstant: 36),
            backButton.heightAnchor.constraint(equalToConstant: 36)
        ])
        
        // 1. 加 scrollView 和 contentView
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // 2. 添加内容到 contentView
        contentView.addSubview(imageView)  // 使用 imageView 而不是 imageCollectionView
        contentView.addSubview(priceLabel)
        contentView.addSubview(memberPriceLabel)
        contentView.addSubview(nonMemberPriceLabel)
        contentView.addSubview(creditLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(depositLabel)
        contentView.addSubview(rentInfoView)
        contentView.addSubview(rentInfoLabel)
        
        // 将段控制器和详情内容添加到单独的容器中
        let detailContainer = UIView()
        detailContainer.backgroundColor = .white
        contentView.addSubview(detailContainer)
        detailContainer.addSubview(segmentedControl)
        detailContainer.addSubview(indicatorView)
        detailContainer.addSubview(detailContentView)
        detailContentView.addSubview(attributesStackView)
        
        detailContainer.translatesAutoresizingMaskIntoConstraints = false
        attributesStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            detailContainer.topAnchor.constraint(equalTo: depositLabel.bottomAnchor, constant: 0),
            detailContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            detailContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            detailContainer.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            // 修改 attributesStackView 的约束，移除底部约束
            attributesStackView.topAnchor.constraint(equalTo: detailContentView.topAnchor, constant: 16),
            attributesStackView.leadingAnchor.constraint(equalTo: detailContentView.leadingAnchor, constant: 16),
            attributesStackView.trailingAnchor.constraint(equalTo: detailContentView.trailingAnchor, constant: -16)
        ])
        
        // 初始隐藏详情内容
        detailContainer.alpha = 0
        detailContainer.transform = CGAffineTransform(translationX: 0, y: 200)
        
        // 3. 添加悬浮按钮
        view.addSubview(backButton)
        view.addSubview(pageControl)
        
        // 4. 添加底部栏
        view.addSubview(bottomBar)
        bottomBar.addSubview(serviceButton)
        bottomBar.addSubview(favoriteButton)
        bottomBar.addSubview(rentButton)
        
        // 5. 设置约束
        setupConstraints()
        
        // 添加返回按钮击事件
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        // 添加返回钮到视图层级
        view.addSubview(backButton)
        
        // 设置返回按钮的约束
        backButton.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backButton.widthAnchor.constraint(equalToConstant: 36),
            backButton.heightAnchor.constraint(equalToConstant: 36)
        ])
        
        setupComments()
        
        // 添加租赁按钮点击事件
        rentButton.addTarget(self, action: #selector(rentButtonTapped), for: .touchUpInside)
    }
    
    private func setupConstraints() {
        [scrollView, contentView, imageView, backButton, pageControl,
         bottomBar, priceLabel, memberPriceLabel, nonMemberPriceLabel, creditLabel,
         titleLabel, depositLabel, rentInfoView, rentInfoLabel, segmentedControl,
         indicatorView, detailContentView, attributesStackView,
         serviceButton, favoriteButton, rentButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // ScrollView 
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor),
            
            // ContentView 约束
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            // 图片轮播约束
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: view.widthAnchor, multiplier: 1.2),
            
            // 价格标签约束
            priceLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            
            // 员价标签约束 - 移除固定宽度约束
            memberPriceLabel.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor),
            memberPriceLabel.leadingAnchor.constraint(equalTo: priceLabel.trailingAnchor, constant: 8),
            
            // 信用免押标签约束 - 直接跟在会员价后面
            creditLabel.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor),
            creditLabel.leadingAnchor.constraint(equalTo: memberPriceLabel.trailingAnchor, constant: 4),  // 减小间距
            
            // 非会员价标签约束
            nonMemberPriceLabel.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 8),
            nonMemberPriceLabel.leadingAnchor.constraint(equalTo: priceLabel.leadingAnchor),
            
            // 商品标题约束
            titleLabel.topAnchor.constraint(equalTo: nonMemberPriceLabel.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            // 租赁信息视图约束
            rentInfoView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            rentInfoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            rentInfoView.trailingAnchor.constraint(equalTo: rentInfoLabel.trailingAnchor, constant: 8),
            rentInfoView.heightAnchor.constraint(equalToConstant: 24),
            
            rentInfoLabel.centerYAnchor.constraint(equalTo: rentInfoView.centerYAnchor),
            rentInfoLabel.leadingAnchor.constraint(equalTo: rentInfoView.leadingAnchor, constant: 8),
            
            // 金信息约束
            depositLabel.topAnchor.constraint(equalTo: rentInfoView.bottomAnchor, constant: 12),
            depositLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            
            // 底部栏约束
            bottomBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomBar.heightAnchor.constraint(equalToConstant: 80),
            
            // 底部钮约束
            serviceButton.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor),
            serviceButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            serviceButton.widthAnchor.constraint(equalToConstant: 60),
            
            favoriteButton.leadingAnchor.constraint(equalTo: serviceButton.trailingAnchor),
            favoriteButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            favoriteButton.widthAnchor.constraint(equalToConstant: 60),
            
            rentButton.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -16),
            rentButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            rentButton.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width - 152),
            rentButton.heightAnchor.constraint(equalToConstant: 44),
            
            // 分段控制器约束
            segmentedControl.topAnchor.constraint(equalTo: segmentedControl.superview!.topAnchor),
            segmentedControl.leadingAnchor.constraint(equalTo: segmentedControl.superview!.leadingAnchor),
            segmentedControl.trailingAnchor.constraint(equalTo: segmentedControl.superview!.trailingAnchor),
            segmentedControl.heightAnchor.constraint(equalToConstant: 44),
            
            // 更新指示器约束
            indicatorView.topAnchor.constraint(equalTo: segmentedControl.bottomAnchor, constant: 2),
            indicatorView.heightAnchor.constraint(equalToConstant: 3),
            indicatorView.widthAnchor.constraint(equalToConstant: 20),
            indicatorView.centerXAnchor.constraint(equalTo: segmentedControl.leadingAnchor, constant: UIScreen.main.bounds.width / 6),
            
            // 详内容视图约束
            detailContentView.topAnchor.constraint(equalTo: indicatorView.bottomAnchor),
            detailContentView.leadingAnchor.constraint(equalTo: detailContentView.superview!.leadingAnchor),
            detailContentView.trailingAnchor.constraint(equalTo: detailContentView.superview!.trailingAnchor),
            detailContentView.bottomAnchor.constraint(equalTo: detailContentView.superview!.bottomAnchor),
            
            // 确保 contentView 有足够的高度来显示所有内容
            contentView.bottomAnchor.constraint(equalTo: detailContentView.bottomAnchor, constant: 50)
        ])
    }
    
    // 添加按钮事件处理方法
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    // 添加一个公共的置方法
    public func configure(title: String, price: Double) {
        priceLabel.text = "¥\(Int(price))/天"
        memberPriceLabel.text = " 会员价 "
        nonMemberPriceLabel.text = "非会员价:¥\(Int(price*2))/天"
        titleLabel.text = title
        depositLabel.text = "商品押金:¥1,999"
    }
    
    // 设置商品属性
    private func setupAttributes() {
        // 基础信息部分
        let basicAttributes = [
            ("适合季节", "春季、秋季"),
            ("厚薄指数", "适中"),
            ("商品版型", "宽松"),
            ("弹力指数", "无弹"),
            ("透明指数", "不透"),
            ("面料成分", "外层: 100%棉，内衬: 100%聚酯纤维")
        ]

        // 尺码信息
        let sizeInfo = [
            ("S码", "衣长110cm 袖长58cm 胸围84-88cm"),
            ("M码", "衣长115cm 袖长60cm 胸围88-92cm"),
            ("L码", "衣长120cm 袖长62cm 胸围92-96cm")
        ]

        // 商品亮点部分
        let highlights = [
            "✨ 汉服经典设计，传承传统美学",
            "✨ 选用优质面料，柔软舒适",
            "✨ 手工刺绣，细节精致",
            "✨ 宽松版型，遮肉显瘦",
            "✨ 文化传承之选，优雅大气"
        ]

        // 穿搭建议部分
        let stylingTips = [
            "💫 搭配发簪和绣花鞋，古风满满",
            "💫 配简约平底鞋，适合日常出行",
            "💫 选用丝巾和披肩，适应秋冬气候"
        ]
        
        // 添加标题函数
        func addSectionTitle(_ title: String) {
            let titleLabel = UILabel()
            titleLabel.text = title
            titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
            titleLabel.textColor = .black
            attributesStackView.addArrangedSubview(titleLabel)
            
            // 添加间距
            let spacer = UIView()
            spacer.heightAnchor.constraint(equalToConstant: 8).isActive = true
            attributesStackView.addArrangedSubview(spacer)
        }
        
        // 添基础信息
        addSectionTitle("基础信息")
        for (title, value) in basicAttributes {
            let rowStack = createAttributeRow(title: title, value: value)
            attributesStackView.addArrangedSubview(rowStack)
        }
        
        // 添加间距
        let spacer1 = UIView()
        spacer1.heightAnchor.constraint(equalToConstant: 20).isActive = true
        attributesStackView.addArrangedSubview(spacer1)
        
        // 添加尺码信息
        addSectionTitle("尺码参考")
        for (size, measurements) in sizeInfo {
            let rowStack = createAttributeRow(title: size, value: measurements)
            attributesStackView.addArrangedSubview(rowStack)
        }
        
        // 添加距
        let spacer2 = UIView()
        spacer2.heightAnchor.constraint(equalToConstant: 20).isActive = true
        attributesStackView.addArrangedSubview(spacer2)
        
        // 添加商品亮点
        addSectionTitle("商品亮点")
        for highlight in highlights {
            let label = UILabel()
            label.text = highlight
            label.font = .systemFont(ofSize: 14)
            label.textColor = .black
            label.numberOfLines = 0
            attributesStackView.addArrangedSubview(label)
            
            // 添加小间距
            let miniSpacer = UIView()
            miniSpacer.heightAnchor.constraint(equalToConstant: 8).isActive = true
            attributesStackView.addArrangedSubview(miniSpacer)
        }
        
        // 添加间距
        let spacer3 = UIView()
        spacer3.heightAnchor.constraint(equalToConstant: 20).isActive = true
        attributesStackView.addArrangedSubview(spacer3)
        
        // 添加穿搭建议
        addSectionTitle("穿搭建议")
        for tip in stylingTips {
            let label = UILabel()
            label.text = tip
            label.font = .systemFont(ofSize: 14)
            label.textColor = .black
            label.numberOfLines = 0
            attributesStackView.addArrangedSubview(label)
            
            // 添加小间距
            let miniSpacer = UIView()
            miniSpacer.heightAnchor.constraint(equalToConstant: 8).isActive = true
            attributesStackView.addArrangedSubview(miniSpacer)
        }
    }
    
    // 添加创建属性辅助方法
    private func createAttributeRow(title: String, value: String) -> UIStackView {
        let rowStack = UIStackView()
        rowStack.axis = .horizontal
        rowStack.spacing = 20
        rowStack.alignment = .top
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 14)
        titleLabel.textColor = .gray
        titleLabel.setContentHuggingPriority(.required, for: .horizontal)
        
        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: 14)
        valueLabel.textColor = .black
        valueLabel.numberOfLines = 0
        
        rowStack.addArrangedSubview(titleLabel)
        rowStack.addArrangedSubview(valueLabel)
        
        return rowStack
    }
    
    // 处理分段制器变化
    @objc private func segmentChanged(_ sender: UISegmentedControl) {
        UIView.animate(withDuration: 0.3) {
            let segmentWidth = UIScreen.main.bounds.width / 3
            let centerX = segmentWidth * CGFloat(sender.selectedSegmentIndex) + segmentWidth / 2
            self.indicatorView.transform = CGAffineTransform(translationX: centerX - UIScreen.main.bounds.width / 6, y: 0)
        }
    }
    
    @objc private func rentButtonTapped() {
        showRentDetail()
    }
    
    // 在 setupAttributes() 方法的最添加评论区域
    private func setupComments() {
        let commentContainer = UIView()
        commentContainer.backgroundColor = .white
        detailContentView.addSubview(commentContainer)
        
        // 添加评论标题
        let commentTitle = UILabel()
        commentTitle.text = "uicer晒单"
        commentTitle.font = .systemFont(ofSize: 20, weight: .bold)
        
        // 添加用户头像
        let userAvatar = UIImageView()
        userAvatar.contentMode = .scaleAspectFill
        userAvatar.clipsToBounds = true
        userAvatar.layer.cornerRadius = 25
        userAvatar.backgroundColor = .systemGray6
        userAvatar.image = UIImage(named: "comment_user_1")
        
        // 添加用户信息
        let userNameLabel = UILabel()
        userNameLabel.text = "李喵娘"
        userNameLabel.font = .systemFont(ofSize: 14, weight: .medium)
        
        let userInfoLabel = UILabel()
        userInfoLabel.text = "168cm | M码"
        userInfoLabel.font = .systemFont(ofSize: 12)
        userInfoLabel.textColor = .systemGray
        
        // 添加点赞信息
        let likeIcon = UIImageView()
        likeIcon.image = UIImage(systemName: "hand.thumbsup")
        likeIcon.tintColor = .systemGray
        
        let likeCount = UILabel()
        likeCount.text = "999+"
        likeCount.font = .systemFont(ofSize: 12)
        likeCount.textColor = .systemGray
        
        // 添加评论内容
        let commentContent = UILabel()
        commentContent.text = "暮暮春三月 江南草长 杂花生树 群莺乱飞\n\n公园的樱花和郁金香都开了，整体色调很搭。面料是亮晶晶的，自带反光板效果，显白，身材友好；图里有精细刺绣花纹的，白狐狸各种形态；赶紧入！是花都可以搭配！1-5月了不同滤镜，图3是本色"
        commentContent.numberOfLines = 0
        commentContent.font = .systemFont(ofSize: 14)
        
        // 添加评论图片容器
        let commentImageContainer = UIView()
        
        // 添加到视图层级
        commentContainer.addSubview(commentTitle)
        commentContainer.addSubview(userAvatar)
        commentContainer.addSubview(userNameLabel)
        commentContainer.addSubview(userInfoLabel)
        commentContainer.addSubview(likeIcon)
        commentContainer.addSubview(likeCount)
        commentContainer.addSubview(commentContent)
        commentContainer.addSubview(commentImageContainer)
        
        // 设置约束
        [commentContainer, commentTitle, userAvatar, userNameLabel, userInfoLabel,
         likeIcon, likeCount, commentContent, commentImageContainer].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 评论容器约束 - 修改这里
            commentContainer.topAnchor.constraint(equalTo: attributesStackView.bottomAnchor),  // 移除 constant: 20
            commentContainer.leadingAnchor.constraint(equalTo: detailContentView.leadingAnchor),
            commentContainer.trailingAnchor.constraint(equalTo: detailContentView.trailingAnchor),
            commentContainer.bottomAnchor.constraint(equalTo: detailContentView.bottomAnchor),  // 移除 constant: -20
            
            // 评论标题约束
            commentTitle.topAnchor.constraint(equalTo: commentContainer.topAnchor, constant: 16),
            commentTitle.leadingAnchor.constraint(equalTo: commentContainer.leadingAnchor, constant: 16),
            
            // 用户头像约束
            userAvatar.topAnchor.constraint(equalTo: commentTitle.bottomAnchor, constant: 16),
            userAvatar.leadingAnchor.constraint(equalTo: commentContainer.leadingAnchor, constant: 16),
            userAvatar.widthAnchor.constraint(equalToConstant: 50),
            userAvatar.heightAnchor.constraint(equalToConstant: 50),
            
            // 用户名约束
            userNameLabel.topAnchor.constraint(equalTo: userAvatar.topAnchor),
            userNameLabel.leadingAnchor.constraint(equalTo: userAvatar.trailingAnchor, constant: 12),
            
            // 用户信息约束
            userInfoLabel.topAnchor.constraint(equalTo: userNameLabel.bottomAnchor, constant: 4),
            userInfoLabel.leadingAnchor.constraint(equalTo: userNameLabel.leadingAnchor),
            
            // 点赞图标约束
            likeIcon.centerYAnchor.constraint(equalTo: userAvatar.centerYAnchor),
            likeIcon.trailingAnchor.constraint(equalTo: likeCount.leadingAnchor, constant: -4),
            likeIcon.widthAnchor.constraint(equalToConstant: 16),
            likeIcon.heightAnchor.constraint(equalToConstant: 16),
            
            // 点赞数约束
            likeCount.centerYAnchor.constraint(equalTo: likeIcon.centerYAnchor),
            likeCount.trailingAnchor.constraint(equalTo: commentContainer.trailingAnchor, constant: -16),
            
            // 评论内容约束
            commentContent.topAnchor.constraint(equalTo: userAvatar.bottomAnchor, constant: 12),
            commentContent.leadingAnchor.constraint(equalTo: commentContainer.leadingAnchor, constant: 16),
            commentContent.trailingAnchor.constraint(equalTo: commentContainer.trailingAnchor, constant: -16),
            
            // 评论图片容器约束
            commentImageContainer.topAnchor.constraint(equalTo: commentContent.bottomAnchor, constant: 12),
            commentImageContainer.leadingAnchor.constraint(equalTo: commentContainer.leadingAnchor, constant: 16),
            commentImageContainer.trailingAnchor.constraint(equalTo: commentContainer.trailingAnchor, constant: -16),
            commentImageContainer.heightAnchor.constraint(equalTo: commentImageContainer.widthAnchor, multiplier: 0.33),
            commentImageContainer.bottomAnchor.constraint(lessThanOrEqualTo: commentContainer.bottomAnchor, constant: -16)
        ])
        
        // 创建三张评论图片
        let image1 = UIImageView()
        image1.contentMode = .scaleAspectFill
        image1.clipsToBounds = true
        image1.backgroundColor = .systemGray6
        image1.layer.cornerRadius = 4
        image1.image = UIImage(named: "comment_photo_1")
        
        let image2 = UIImageView()
        image2.contentMode = .scaleAspectFill
        image2.clipsToBounds = true
        image2.backgroundColor = .systemGray6
        image2.layer.cornerRadius = 4
        image2.image = UIImage(named: "comment_photo_2")
        
        let image3 = UIImageView()
        image3.contentMode = .scaleAspectFill
        image3.clipsToBounds = true
        image3.backgroundColor = .systemGray6
        image3.layer.cornerRadius = 4
        image3.image = UIImage(named: "comment_photo_3")
        
        // 添加图片到容器
        commentImageContainer.addSubview(image1)
        commentImageContainer.addSubview(image2)
        commentImageContainer.addSubview(image3)
        
        // 设置图片约束
        [image1, image2, image3].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 三张图片约束
            image1.leadingAnchor.constraint(equalTo: commentImageContainer.leadingAnchor),
            image1.topAnchor.constraint(equalTo: commentImageContainer.topAnchor),
            image1.bottomAnchor.constraint(equalTo: commentImageContainer.bottomAnchor),
            image1.widthAnchor.constraint(equalTo: commentImageContainer.widthAnchor, multiplier: 0.32),
            
            image2.centerXAnchor.constraint(equalTo: commentImageContainer.centerXAnchor),
            image2.topAnchor.constraint(equalTo: commentImageContainer.topAnchor),
            image2.bottomAnchor.constraint(equalTo: commentImageContainer.bottomAnchor),
            image2.widthAnchor.constraint(equalTo: image1.widthAnchor),
            
            image3.trailingAnchor.constraint(equalTo: commentImageContainer.trailingAnchor),
            image3.topAnchor.constraint(equalTo: commentImageContainer.topAnchor),
            image3.bottomAnchor.constraint(equalTo: commentImageContainer.bottomAnchor),
            image3.widthAnchor.constraint(equalTo: image1.widthAnchor)
        ])
    }
    
    // 添加浮层视图设置方法
    private func setupOverlay() {
        view.addSubview(overlayView)
        view.addSubview(rentDetailView)
        
        overlayView.translatesAutoresizingMaskIntoConstraints = false
        rentDetailView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            overlayView.topAnchor.constraint(equalTo: view.topAnchor),
            overlayView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            rentDetailView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            rentDetailView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            rentDetailView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            rentDetailView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.45)
        ])
        
        // 初始状态下将浮层视图移到屏幕外
        rentDetailView.transform = CGAffineTransform(translationX: 0, y: view.bounds.height)
        
        // 添加点击手势来关闭层
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissRentDetail))
        overlayView.addGestureRecognizer(tapGesture)
        
        setupRentDetailView()
    }
    
    // 显示浮层
    private func showRentDetail() {
        overlayView.alpha = 0
        UIView.animate(withDuration: 0.3) {
            self.overlayView.alpha = 1
            self.rentDetailView.transform = .identity
        }
        
        // 添加商品信息视图
        let productInfoView = UIView()
        rentDetailView.addSubview(productInfoView)
        productInfoView.translatesAutoresizingMaskIntoConstraints = false
        
        // 添加商品图片
        let productImageView = UIImageView()
        productImageView.contentMode = .scaleAspectFit
        productImageView.clipsToBounds = true
        productImageView.backgroundColor = .white
        productImageView.layer.cornerRadius = 8
        productInfoView.addSubview(productImageView)
        productImageView.translatesAutoresizingMaskIntoConstraints = false
        
        // 使用与商品卡片相同的图片
        if let product = product {
            productImageView.image = UIImage(named: product.imageUrl)
        }
        
        NSLayoutConstraint.activate([
            productInfoView.topAnchor.constraint(equalTo: rentDetailView.topAnchor, constant: 16),
            productInfoView.leadingAnchor.constraint(equalTo: rentDetailView.leadingAnchor, constant: 16),
            productInfoView.trailingAnchor.constraint(equalTo: rentDetailView.trailingAnchor, constant: -16),
            productInfoView.heightAnchor.constraint(equalToConstant: 100),
            
            productImageView.leadingAnchor.constraint(equalTo: productInfoView.leadingAnchor),
            productImageView.topAnchor.constraint(equalTo: productInfoView.topAnchor),
            productImageView.widthAnchor.constraint(equalToConstant: 80),
            productImageView.heightAnchor.constraint(equalToConstant: 80)
        ])
    }
    
    // 关闭浮层
    @objc private func dismissRentDetail() {
        UIView.animate(withDuration: 0.3) {
            self.overlayView.alpha = 0
            self.rentDetailView.transform = CGAffineTransform(translationX: 0, y: self.view.bounds.height)
        }
    }
    
    // 在 rentDetailView 中添加商品信息视图
    private func setupRentDetailView() {
        // 商品信息容器
        let productInfoView = UIView()
        productInfoView.backgroundColor = .white
        
        // 商品片
        let productImageView = UIImageView()
        productImageView.contentMode = .scaleAspectFill
        productImageView.clipsToBounds = true
        productImageView.backgroundColor = .systemGray6
        productImageView.layer.cornerRadius = 4
        
        // 商品价格
        let priceLabel = UILabel()
        priceLabel.text = "¥54/天"
        priceLabel.font = .systemFont(ofSize: 19, weight: .light)
        priceLabel.textColor = .black
        
        // 会员价标签
        let memberPriceLabel = UILabel()
        memberPriceLabel.text = "会员价"
        memberPriceLabel.font = .systemFont(ofSize: 12)
        memberPriceLabel.textColor = .systemGreen
        memberPriceLabel.backgroundColor = .systemGreen.withAlphaComponent(0.1)
        memberPriceLabel.layer.cornerRadius = 2
        memberPriceLabel.layer.masksToBounds = true
        memberPriceLabel.textAlignment = .center
        
        // 非会员价格
        let nonMemberPriceLabel = UILabel()
        nonMemberPriceLabel.text = "非会员价:¥108/天"
        nonMemberPriceLabel.font = .systemFont(ofSize: 12)
        nonMemberPriceLabel.textColor = .systemGray
        
        // 已选择标签
        let selectedLabel = UILabel()
        selectedLabel.text = "已选择："
        selectedLabel.font = .systemFont(ofSize: 14)
        selectedLabel.textColor = .systemGray
        
        // 选择的尺码
        let sizeLabel = UILabel()
        sizeLabel.text = "尺码S"
        sizeLabel.font = .systemFont(ofSize: 14)
        sizeLabel.textColor = .black
        
        // 添加到浮层视图
        rentDetailView.addSubview(productInfoView)
        productInfoView.addSubview(productImageView)
        productInfoView.addSubview(priceLabel)
        productInfoView.addSubview(memberPriceLabel)
        productInfoView.addSubview(nonMemberPriceLabel)
        productInfoView.addSubview(selectedLabel)
        productInfoView.addSubview(sizeLabel)
        
        // 设置约束
        [productInfoView, productImageView, priceLabel, memberPriceLabel,
         nonMemberPriceLabel, selectedLabel, sizeLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 商品信息容器约束
            productInfoView.topAnchor.constraint(equalTo: rentDetailView.topAnchor),
            productInfoView.leadingAnchor.constraint(equalTo: rentDetailView.leadingAnchor),
            productInfoView.trailingAnchor.constraint(equalTo: rentDetailView.trailingAnchor),
            productInfoView.heightAnchor.constraint(equalToConstant: 100),
            
            // 商品图片约束
            productImageView.leadingAnchor.constraint(equalTo: productInfoView.leadingAnchor, constant: 16),
            productImageView.centerYAnchor.constraint(equalTo: productInfoView.centerYAnchor),
            productImageView.widthAnchor.constraint(equalToConstant: 80),
            productImageView.heightAnchor.constraint(equalToConstant: 80),
            
            // 价格标签约束
            priceLabel.topAnchor.constraint(equalTo: productImageView.topAnchor, constant: 4),
            priceLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            
            // 会员价标签约束
            memberPriceLabel.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor),
            memberPriceLabel.leadingAnchor.constraint(equalTo: priceLabel.trailingAnchor, constant: 8),
            memberPriceLabel.widthAnchor.constraint(equalToConstant: 50),
            memberPriceLabel.heightAnchor.constraint(equalToConstant: 20),
            
            // 非会员价格约束
            nonMemberPriceLabel.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 4),
            nonMemberPriceLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            
            // 已选择标签约束
            selectedLabel.bottomAnchor.constraint(equalTo: productImageView.bottomAnchor),
            selectedLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            
            // 尺码标签约束
            sizeLabel.centerYAnchor.constraint(equalTo: selectedLabel.centerYAnchor),
            sizeLabel.leadingAnchor.constraint(equalTo: selectedLabel.trailingAnchor, constant: 4)
        ])
        
        // 添加租用天数标题
        let rentDaysLabel = UILabel()
        rentDaysLabel.text = "租用天数"
        rentDaysLabel.font = .systemFont(ofSize: 16)
        rentDaysLabel.textColor = .black
        
        // 添加日期选器
        datePickerView = UIView()
        datePickerView.backgroundColor = .white
        datePickerView.layer.cornerRadius = 8
        datePickerView.layer.borderWidth = 0.5
        datePickerView.layer.borderColor = UIColor.systemGray4.cgColor
        
        // 开始日期
        startDateLabel = UILabel()
        startDateLabel.text = "周一"
        startDateLabel.font = .systemFont(ofSize: 12)
        startDateLabel.textColor = .systemGray
        startDateLabel.textAlignment = .center
        
        startDateValueLabel = UILabel()
        startDateValueLabel.text = "11月25日 09:30"
        startDateValueLabel.font = .systemFont(ofSize: 16)
        startDateValueLabel.textColor = .black
        startDateValueLabel.textAlignment = .center
        
        // 租期显示
        durationLabel = UILabel()
        durationLabel.text = "共2天"
        durationLabel.font = .systemFont(ofSize: 14)
        durationLabel.textColor = .systemGray
        durationLabel.textAlignment = .center
        
        // 结束日期
        endDateLabel = UILabel()
        endDateLabel.text = "周三"
        endDateLabel.font = .systemFont(ofSize: 12)
        endDateLabel.textColor = .systemGray
        endDateLabel.textAlignment = .center
        
        endDateValueLabel = UILabel()
        endDateValueLabel.text = "11月27日 09:30"
        endDateValueLabel.font = .systemFont(ofSize: 16)
        endDateValueLabel.textColor = .black
        endDateValueLabel.textAlignment = .center
        
        // 添加到视图层
        rentDetailView.addSubview(rentDaysLabel)
        rentDetailView.addSubview(datePickerView)
        datePickerView.addSubview(startDateLabel)
        datePickerView.addSubview(startDateValueLabel)
        datePickerView.addSubview(durationLabel)
        datePickerView.addSubview(endDateLabel)
        datePickerView.addSubview(endDateValueLabel)
        
        // 设置约束
        [rentDaysLabel, datePickerView, startDateLabel, startDateValueLabel,
         durationLabel, endDateLabel, endDateValueLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 租用天数标题约束
            rentDaysLabel.topAnchor.constraint(equalTo: productInfoView.bottomAnchor, constant: 20),
            rentDaysLabel.leadingAnchor.constraint(equalTo: rentDetailView.leadingAnchor, constant: 16),
            
            // 日期选择器容器约束
            datePickerView.topAnchor.constraint(equalTo: rentDaysLabel.bottomAnchor, constant: 12),
            datePickerView.leadingAnchor.constraint(equalTo: rentDetailView.leadingAnchor, constant: 16),
            datePickerView.trailingAnchor.constraint(equalTo: rentDetailView.trailingAnchor, constant: -16),
            datePickerView.heightAnchor.constraint(equalToConstant: 80),
            
            // 开始日期约束
            startDateLabel.topAnchor.constraint(equalTo: datePickerView.topAnchor, constant: 12),
            startDateLabel.leadingAnchor.constraint(equalTo: datePickerView.leadingAnchor, constant: 16),
            startDateLabel.widthAnchor.constraint(equalTo: datePickerView.widthAnchor, multiplier: 0.3),
            
            startDateValueLabel.topAnchor.constraint(equalTo: startDateLabel.bottomAnchor, constant: 4),
            startDateValueLabel.centerXAnchor.constraint(equalTo: startDateLabel.centerXAnchor),
            
            // 租期显示约束
            durationLabel.centerYAnchor.constraint(equalTo: datePickerView.centerYAnchor),
            durationLabel.centerXAnchor.constraint(equalTo: datePickerView.centerXAnchor),
            
            // 结束日期约束
            endDateLabel.topAnchor.constraint(equalTo: datePickerView.topAnchor, constant: 12),
            endDateLabel.trailingAnchor.constraint(equalTo: datePickerView.trailingAnchor, constant: -16),
            endDateLabel.widthAnchor.constraint(equalTo: datePickerView.widthAnchor, multiplier: 0.3),
            
            endDateValueLabel.topAnchor.constraint(equalTo: endDateLabel.bottomAnchor, constant: 4),
            endDateValueLabel.centerXAnchor.constraint(equalTo: endDateLabel.centerXAnchor)
        ])
        
        // 添加点击手势
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(datePickerTapped(_:)))
        datePickerView.addGestureRecognizer(tapGesture)
        datePickerView.isUserInteractionEnabled = true
        
        // 添加下一步按钮
        let nextButton = UIButton(type: .system)
        nextButton.setTitle("下一步", for: .normal)
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.backgroundColor = .black
        nextButton.titleLabel?.font = .systemFont(ofSize: 16)
        nextButton.layer.cornerRadius = 4
        
        rentDetailView.addSubview(nextButton)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            nextButton.leadingAnchor.constraint(equalTo: rentDetailView.leadingAnchor, constant: 16),
            nextButton.trailingAnchor.constraint(equalTo: rentDetailView.trailingAnchor, constant: -16),
            nextButton.bottomAnchor.constraint(equalTo: rentDetailView.bottomAnchor, constant: -16),
            nextButton.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        // 添加按钮点击事件
        nextButton.addTarget(self, action: #selector(confirmButtonTapped), for: .touchUpInside)
        
        // 设置默认的起止时间
        let now = Date()
        
        // 将当前时间调整到下一个10分钟
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: now)
        let currentMinute = components.minute ?? 0
        let nextTenMinute = ((currentMinute + 9) / 10) * 10  // 向上取整到最近的10分钟
        
        var adjustedComponents = components
        adjustedComponents.minute = nextTenMinute
        adjustedComponents.second = 0
        
        let adjustedStartDate = calendar.date(from: adjustedComponents) ?? now
        let tomorrow = calendar.date(byAdding: .day, value: 1, to: adjustedStartDate) ?? adjustedStartDate
        
        let formatter = DateFormatter()
        formatter.dateFormat = "MM月dd日 HH:mm"
        
        startDateValueLabel.text = formatter.string(from: adjustedStartDate)
        endDateValueLabel.text = formatter.string(from: tomorrow)
        
        // 更新租期显示
        let days = Calendar.current.dateComponents([.day], from: adjustedStartDate, to: tomorrow).day ?? 0
        durationLabel.text = "共\(days)天"
    }
    
    // 添加下一步钮的点击事件处理
    @objc private func confirmButtonTapped() {
        let rentConfirmVC = RentConfirmViewController()
        rentConfirmVC.product = self.product  // 传递商品信息
        
        // 传递日期信息
        if let startDateText = startDateValueLabel.text,
           let endDateText = endDateValueLabel.text,
           let startDate = parseDate(startDateText),
           let endDate = parseDate(endDateText) {
            rentConfirmVC.updateRentDates(startDate: startDate, endDate: endDate)
        } else {
            // 如果没有选择时间，使用默认时间
            let now = Date()
            let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: now) ?? now
            rentConfirmVC.updateRentDates(startDate: now, endDate: tomorrow)
        }
        
        navigationController?.pushViewController(rentConfirmVC, animated: true)
    }
    
    // 添加日期选择器点击事件
    @objc private func datePickerTapped(_ gesture: UITapGestureRecognizer) {
        // 根据点击位置判断是选择起始还是结束时间
        let location = gesture.location(in: datePickerView)
        let midX = datePickerView.bounds.width / 2
        
        if location.x < midX {
            // 选择起始时间
            currentDatePickerMode = .start
            // 起始时间只需要限制最小时间为当前时间
            datePicker.minimumDate = Date()
            datePicker.maximumDate = nil
            // 设置当前选择的时间为当前时间
            datePicker.date = Date()
            showDatePicker()
        } else {
            // 选择结束时间
            // 检查是否已经选择了起始时间
            guard let startDateText = startDateValueLabel.text,
                  let startDate = parseDate(startDateText) else {
                showAlert(message: "请先选择开始时间")
                return
            }
            
            currentDatePickerMode = .end
            // 设置最小时间为起始时间后1小时
            let minEndDate = Calendar.current.date(byAdding: .hour, value: 1, to: startDate) ?? startDate
            datePicker.minimumDate = minEndDate
            // 可选：设置最大时间为起始时间后30天
            if let maxDate = Calendar.current.date(byAdding: .day, value: 30, to: startDate) {
                datePicker.maximumDate = maxDate
            }
            // 设置当前选择的时间为最小允许时间
            datePicker.date = minEndDate
            showDatePicker()
        }
    }
    
    // 修改 confirmDatePicker 方法，在更新完日期后调用 cancelDatePicker
    @objc private func confirmDatePicker() {
        let selectedDate = datePicker.date
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        
        // 设置周几
        formatter.dateFormat = "EEEE"
        let weekday = formatter.string(from: selectedDate).replacingOccurrences(of: "星期", with: "周")
        
        // 设置日期和时间，只显示到小时
        formatter.dateFormat = "MM月dd日 HH:00"  // 修改这里，移除分钟显示
        let dateString = formatter.string(from: selectedDate)
        
        switch currentDatePickerMode {
        case .start:
            // 更新起始时间
            startDateLabel.text = weekday
            startDateValueLabel.text = dateString
            // 清空结束时间
            endDateLabel.text = "请选择"
            endDateValueLabel.text = "请选择"
            durationLabel.text = "请选择日期"
            
        case .end:
            // 确保结束时间在起始时间之后
            guard let startDate = parseDate(startDateValueLabel.text ?? "") else {
                showAlert(message: "请先选择开始时间")
                return
            }
            
            guard selectedDate > startDate else {
                showAlert(message: "结束时间必须在开始时间之后")
                return
            }
            
            // 更新结束时间
            endDateLabel.text = weekday
            endDateValueLabel.text = dateString
            
            // 计算天数和小时数
            let components = Calendar.current.dateComponents([.day, .hour], from: startDate, to: selectedDate)
            let days = components.day ?? 0
            let hours = components.hour ?? 0
            
            // 更新租期显示
            if hours == 0 {
                durationLabel.text = "共\(days)天"
            } else {
                durationLabel.text = "共\(days)天\(hours)小时"
            }
        }
        
        // 关闭日期选择器
        cancelDatePicker()
    }
    
    // 添加日期选择器相关方法
    private func setupDatePicker() {
        view.addSubview(datePickerOverlay)
        view.addSubview(datePickerContainer)
        
        // 添加取消和确定钮
        let toolBar = UIView()
        toolBar.backgroundColor = .white
        
        let cancelButton = UIButton(type: .system)
        cancelButton.setTitle("取消", for: .normal)
        cancelButton.setTitleColor(.systemGray, for: .normal)
        
        let confirmButton = UIButton(type: .system)
        confirmButton.setTitle("确定", for: .normal)
        confirmButton.setTitleColor(.black, for: .normal)
        
        let titleLabel = UILabel()
        titleLabel.text = "选择日期"
        titleLabel.textAlignment = .center
        titleLabel.font = .systemFont(ofSize: 16, weight: .medium)
        
        datePickerContainer.addSubview(toolBar)
        toolBar.addSubview(cancelButton)
        toolBar.addSubview(confirmButton)
        toolBar.addSubview(titleLabel)
        datePickerContainer.addSubview(datePicker)
        
        [datePickerOverlay, datePickerContainer, toolBar, cancelButton, 
         confirmButton, titleLabel, datePicker].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            datePickerOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            datePickerOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            datePickerOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            datePickerOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            datePickerContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            datePickerContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            datePickerContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            datePickerContainer.heightAnchor.constraint(equalToConstant: 340),
            
            toolBar.topAnchor.constraint(equalTo: datePickerContainer.topAnchor),
            toolBar.leadingAnchor.constraint(equalTo: datePickerContainer.leadingAnchor),
            toolBar.trailingAnchor.constraint(equalTo: datePickerContainer.trailingAnchor),
            toolBar.heightAnchor.constraint(equalToConstant: 44),
            
            cancelButton.leadingAnchor.constraint(equalTo: toolBar.leadingAnchor, constant: 16),
            cancelButton.centerYAnchor.constraint(equalTo: toolBar.centerYAnchor),
            
            confirmButton.trailingAnchor.constraint(equalTo: toolBar.trailingAnchor, constant: -16),
            confirmButton.centerYAnchor.constraint(equalTo: toolBar.centerYAnchor),
            
            titleLabel.centerXAnchor.constraint(equalTo: toolBar.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: toolBar.centerYAnchor),
            
            datePicker.topAnchor.constraint(equalTo: toolBar.bottomAnchor),
            datePicker.leadingAnchor.constraint(equalTo: datePickerContainer.leadingAnchor),
            datePicker.trailingAnchor.constraint(equalTo: datePickerContainer.trailingAnchor),
            datePicker.bottomAnchor.constraint(equalTo: datePickerContainer.bottomAnchor)
        ])
        
        // 初始状态下将日期选择器移到屏幕外
        datePickerContainer.transform = CGAffineTransform(translationX: 0, y: 340)
        
        // 添加按钮事件
        cancelButton.addTarget(self, action: #selector(cancelDatePicker), for: .touchUpInside)
        confirmButton.addTarget(self, action: #selector(confirmDatePicker), for: .touchUpInside)
        
        // 添加点击手势来关闭日期选择器
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(cancelDatePicker))
        datePickerOverlay.addGestureRecognizer(tapGesture)
    }
    
    @objc private func showDatePicker() {
        datePickerOverlay.alpha = 0
        UIView.animate(withDuration: 0.3) {
            self.datePickerOverlay.alpha = 1
            self.datePickerContainer.transform = .identity
        }
    }
    
    @objc private func cancelDatePicker() {
        UIView.animate(withDuration: 0.3) {
            self.datePickerOverlay.alpha = 0
            self.datePickerContainer.transform = CGAffineTransform(translationX: 0, y: 340)
        }
    }
    
    // 添加提示方法
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "提示", 
                                    message: message, 
                                    preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "确定", style: .default))
        present(alert, animated: true)
    }
    
    // 添加日期解析辅助方法
    private func parseDate(_ dateString: String) -> Date? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "MM月dd日 HH:mm"  // 修复日期格式中的乱码
        return formatter.date(from: dateString)
    }
    
    // 添加更新 UI 的方法
    private func updateUI() {
        guard let product = product else { return }
        titleLabel.text = product.title
        priceLabel.text = "¥\(product.price)/天"
        memberPriceLabel.text = " 会员价 "
        nonMemberPriceLabel.text = "非会员价:¥\(Int(Double(product.price) * 2))/天"
        depositLabel.text = "商品押金:¥\(product.deposit)"
        
        // 更新其他 UI 元素...
    }
}

// 添加 UIScrollViewDelegate 方法
extension ProductDetailViewController: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let threshold: CGFloat = 50
        
        // 计算透明度和位移
        let alpha = min(max((offsetY - threshold) / 100, 0), 1)
        let translation = max(50 - (offsetY - threshold), 0)
        
        // 找到详情容器视图
        if let detailContainer = segmentedControl.superview {
            detailContainer.alpha = alpha
            detailContainer.transform = CGAffineTransform(translationX: 0, y: translation)
        }
    }
} 