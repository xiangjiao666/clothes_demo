import UIKit

class ProfileViewController: UIViewController {
    
    // 顶部用户信息视图
    private let userInfoView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 恢复蓝色背景
        return view
    }()
    
    // 添加白色背景卡片视图
    private let userInfoCard: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 12
        return view
    }()
    
    // 用户头像
    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 35  
        imageView.layer.borderWidth = 2    // 白色边框
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.backgroundColor = .systemGray6
        imageView.image = UIImage(systemName: "person.circle.fill")
        imageView.tintColor = .white
        return imageView
    }()
    
    // 加入会员按钮
    private let joinMemberButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("加入会员", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.backgroundColor = .yellow
        button.layer.cornerRadius = 15
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowOpacity = 0.1
        button.layer.shadowRadius = 4
        return button
    }()
    
    // 用户名标签
    private let usernameLabel: UILabel = {
        let label = UILabel()
        label.text = "if"
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textColor = .black  
        return label
    }()
    
    // 数据统计视图
    private let statsView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6  
        return view
    }()
    
    // 统计项标题
    private let wishlistLabel = UILabel()
    private let creditLabel = UILabel()
    private let couponsLabel = UILabel()
    
    // 统计项数值
    private let wishlistValueLabel = UILabel()
    private let creditValueLabel = UILabel()
    private let couponsValueLabel = UILabel()
    
    // 风格档案标题
    private let styleProfileContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let styleProfileTitle: UILabel = {
        let label = UILabel()
        label.text = "风格档案"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        return label
    }()
    
    // 风格选项容器
    private let styleOptionsContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 常用功能标题
    private let commonFunctionsContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let commonFunctionsTitle: UILabel = {
        let label = UILabel()
        label.text = "常用功能"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        return label
    }()
    
    // 我的服务标题
    private let myServicesContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let myServicesTitle: UILabel = {
        let label = UILabel()
        label.text = "我的服务"
        label.font = .systemFont(ofSize: 16, weight: .medium)
        return label
    }()
    
    // 客服电话
    private let servicePhoneLabel: UILabel = {
        let label = UILabel()
        label.text = "客服电话：400-040-9588"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        label.textAlignment = .center
        return label
    }()
    
    // 服务时间
    private let serviceTimeLabel: UILabel = {
        let label = UILabel()
        label.text = "服务时间：周一至周日（10:00-20:00）"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        label.textAlignment = .center
        return label
    }()
    
    // 添加风格选项 StackView
    private let styleOptionsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.alignment = .center
        return stackView
    }()
    
    // 添加常用功能 StackView
    private let commonFunctionsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.alignment = .center
        return stackView
    }()
    
    // 添加我的服务 StackView
    private let myServicesStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.alignment = .center
        return stackView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupStats()
        setupStyleOptions()
        setupCommonFunctions()
        setupMyServices()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGray6  
        
        // 添加子视图
        view.addSubview(userInfoView)
        userInfoView.addSubview(userInfoCard)  
        userInfoCard.addSubview(avatarImageView)  
        userInfoCard.addSubview(joinMemberButton)
        userInfoCard.addSubview(usernameLabel)
        
        view.addSubview(statsView)
        view.addSubview(styleProfileContainer)
        styleProfileContainer.addSubview(styleProfileTitle)
        styleProfileContainer.addSubview(styleOptionsStackView)  // 添加到容器中
        
        view.addSubview(commonFunctionsContainer)
        commonFunctionsContainer.addSubview(commonFunctionsTitle)
        commonFunctionsContainer.addSubview(commonFunctionsStackView)  // 添加到容器中
        
        view.addSubview(myServicesContainer)
        myServicesContainer.addSubview(myServicesTitle)
        myServicesContainer.addSubview(myServicesStackView)  // 添加到容器中
        
        view.addSubview(servicePhoneLabel)
        view.addSubview(serviceTimeLabel)
        
        setupConstraints()
        setupStats()
        setupStyleOptions()
        setupCommonFunctions()
        setupMyServices()
        
        // 为用户信息卡片添加点击手势
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(userInfoCardTapped))
        userInfoCard.addGestureRecognizer(tapGesture)
        userInfoCard.isUserInteractionEnabled = true
    }
    
    private func setupConstraints() {
        [userInfoView, userInfoCard, avatarImageView, joinMemberButton, usernameLabel,
         statsView, styleProfileContainer, styleProfileTitle, styleOptionsContainer,
         commonFunctionsContainer, commonFunctionsTitle,
         myServicesContainer, myServicesTitle,
         servicePhoneLabel, serviceTimeLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 用户信息视图约束
            userInfoView.topAnchor.constraint(equalTo: view.topAnchor),
            userInfoView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            userInfoView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            userInfoView.heightAnchor.constraint(equalToConstant: 200),
            
            // 添加白色卡片约束
            userInfoCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            userInfoCard.leadingAnchor.constraint(equalTo: userInfoView.leadingAnchor, constant: 16),
            userInfoCard.trailingAnchor.constraint(equalTo: userInfoView.trailingAnchor, constant: -16),
            userInfoCard.heightAnchor.constraint(equalToConstant: 90),
            
            // 修改头像约束 
            avatarImageView.centerYAnchor.constraint(equalTo: userInfoCard.centerYAnchor),
            avatarImageView.leadingAnchor.constraint(equalTo: userInfoCard.leadingAnchor, constant: 16),
            avatarImageView.widthAnchor.constraint(equalToConstant: 70),
            avatarImageView.heightAnchor.constraint(equalToConstant: 70),
            
            // 修改用户名约束 
            usernameLabel.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor),  // 垂直居中对齐
            usernameLabel.leadingAnchor.constraint(equalTo: avatarImageView.trailingAnchor, constant: 16),  // 头像右侧16点间距
            
            // 修改会员按钮约束 
            joinMemberButton.centerYAnchor.constraint(equalTo: userInfoCard.centerYAnchor),
            joinMemberButton.trailingAnchor.constraint(equalTo: userInfoCard.trailingAnchor, constant: -16),
            joinMemberButton.widthAnchor.constraint(equalToConstant: 90),
            joinMemberButton.heightAnchor.constraint(equalToConstant: 32),
            
            // 统计视图约束
            statsView.topAnchor.constraint(equalTo: userInfoView.bottomAnchor),
            statsView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            statsView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            statsView.heightAnchor.constraint(equalToConstant: 80),
            
            // 风格档案容器约束
            styleProfileContainer.topAnchor.constraint(equalTo: statsView.bottomAnchor, constant: 8),
            styleProfileContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            styleProfileContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            styleProfileContainer.heightAnchor.constraint(equalToConstant: 120),
            
            // 风格档案标题约束
            styleProfileTitle.topAnchor.constraint(equalTo: styleProfileContainer.topAnchor, constant: 16),
            styleProfileTitle.leadingAnchor.constraint(equalTo: styleProfileContainer.leadingAnchor, constant: 16),
            
            // 常用功能容器约束
            commonFunctionsContainer.topAnchor.constraint(equalTo: styleProfileContainer.bottomAnchor, constant: 8),
            commonFunctionsContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            commonFunctionsContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            commonFunctionsContainer.heightAnchor.constraint(equalToConstant: 120),
            
            // 常用功能标题约束
            commonFunctionsTitle.topAnchor.constraint(equalTo: commonFunctionsContainer.topAnchor, constant: 16),
            commonFunctionsTitle.leadingAnchor.constraint(equalTo: commonFunctionsContainer.leadingAnchor, constant: 16),
            
            // 我的服务容器约束
            myServicesContainer.topAnchor.constraint(equalTo: commonFunctionsContainer.bottomAnchor, constant: 8),
            myServicesContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            myServicesContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            myServicesContainer.heightAnchor.constraint(equalToConstant: 120),
            
            // 我的服务标题约束
            myServicesTitle.topAnchor.constraint(equalTo: myServicesContainer.topAnchor, constant: 16),
            myServicesTitle.leadingAnchor.constraint(equalTo: myServicesContainer.leadingAnchor, constant: 16),
            
            // 图标网格约束 
            styleOptionsStackView.topAnchor.constraint(equalTo: styleProfileTitle.bottomAnchor, constant: 20),
            styleOptionsStackView.leadingAnchor.constraint(equalTo: styleProfileContainer.leadingAnchor, constant: 20),
            styleOptionsStackView.trailingAnchor.constraint(equalTo: styleProfileContainer.trailingAnchor, constant: -20),
            styleOptionsStackView.bottomAnchor.constraint(equalTo: styleProfileContainer.bottomAnchor, constant: -16),
            
            commonFunctionsStackView.topAnchor.constraint(equalTo: commonFunctionsTitle.bottomAnchor, constant: 20),
            commonFunctionsStackView.leadingAnchor.constraint(equalTo: commonFunctionsContainer.leadingAnchor, constant: 20),
            commonFunctionsStackView.trailingAnchor.constraint(equalTo: commonFunctionsContainer.trailingAnchor, constant: -20),
            commonFunctionsStackView.bottomAnchor.constraint(equalTo: commonFunctionsContainer.bottomAnchor, constant: -16),
            
            myServicesStackView.topAnchor.constraint(equalTo: myServicesTitle.bottomAnchor, constant: 20),
            myServicesStackView.leadingAnchor.constraint(equalTo: myServicesContainer.leadingAnchor, constant: 20),
            myServicesStackView.trailingAnchor.constraint(equalTo: myServicesContainer.trailingAnchor, constant: -20),
            myServicesStackView.bottomAnchor.constraint(equalTo: myServicesContainer.bottomAnchor, constant: -16),
            
            // 修改客服电话和服务时间的约束
            servicePhoneLabel.bottomAnchor.constraint(equalTo: serviceTimeLabel.topAnchor, constant: -4),
            servicePhoneLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            serviceTimeLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            serviceTimeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // 确保所有容器之间有正确的间距
            styleProfileContainer.topAnchor.constraint(equalTo: statsView.bottomAnchor, constant: 8),
            commonFunctionsContainer.topAnchor.constraint(equalTo: styleProfileContainer.bottomAnchor, constant: 8),
            myServicesContainer.topAnchor.constraint(equalTo: commonFunctionsContainer.bottomAnchor, constant: 8),
            
            // 添加底部容器到客服信息的间距
            myServicesContainer.bottomAnchor.constraint(lessThanOrEqualTo: servicePhoneLabel.topAnchor, constant: -16)
        ])
        
        // 为所有白色容器添加圆角和阴影
        [styleProfileContainer, commonFunctionsContainer, myServicesContainer].forEach {
            $0.layer.cornerRadius = 12
            $0.layer.shadowColor = UIColor.black.cgColor
            $0.layer.shadowOffset = CGSize(width: 0, height: 2)
            $0.layer.shadowOpacity = 0.1
            $0.layer.shadowRadius = 4
        }
        
        
        statsView.layer.cornerRadius = 0
        statsView.layer.shadowOpacity = 0
    }
    
    private func setupStats() {
        // 添加统计项
        let stats = [
            ("愿望衣橱(款)", "0"),
            ("信用账户(元)", "0"),
            ("优惠券(张)", "0")
        ]
        
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.alignment = .center
        stackView.backgroundColor = .systemGray6  
        statsView.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: statsView.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: statsView.leadingAnchor, constant: 40),
            stackView.trailingAnchor.constraint(equalTo: statsView.trailingAnchor, constant: -40),
            stackView.bottomAnchor.constraint(equalTo: statsView.bottomAnchor)  // 确保填满整个高度
        ])
        
        stats.forEach { title, value in
            let itemStack = UIStackView()
            itemStack.axis = .vertical
            itemStack.alignment = .center
            itemStack.spacing = 8  // 增加间距
            
            let valueLabel = UILabel()
            valueLabel.text = value
            valueLabel.font = .systemFont(ofSize: 20, weight: .medium)  // 增大字号
            valueLabel.textColor = .black
            
            let titleLabel = UILabel()
            titleLabel.text = title
            titleLabel.font = .systemFont(ofSize: 14)
            titleLabel.textColor = .systemGray
            
            itemStack.addArrangedSubview(valueLabel)
            itemStack.addArrangedSubview(titleLabel)
            stackView.addArrangedSubview(itemStack)
        }
    }
    
    private func setupStyleOptions() {
        let options = [
            ("风格", "tshirt"),           // 衣服图标
            ("尺码", "ruler"),            // 尺子图标
            ("场合", "building.2"),       // 建筑图标
            ("偏好", "heart")             // 心形图标
        ]
        
        let stackView = createIconGrid(options)
        styleProfileContainer.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: styleProfileTitle.bottomAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: styleProfileContainer.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: styleProfileContainer.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: styleProfileContainer.bottomAnchor, constant: -16)
        ])
    }
    
    private func setupCommonFunctions() {
        let functions = [
            ("待付款", "creditcard"),           // 信用卡图标
            ("晒单", "camera"),                 // 相机图标
            ("我的地址", "mappin.circle"),      // 定位图标
            ("会员卡兑换", "gift"),             // 礼物图标
            ("观看记录", "clock")               // 时钟图标
        ]
        
        let stackView = createIconGrid(functions)
        commonFunctionsContainer.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: commonFunctionsTitle.bottomAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: commonFunctionsContainer.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: commonFunctionsContainer.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: commonFunctionsContainer.bottomAnchor, constant: -16)
        ])
    }
    
    private func setupMyServices() {
        let services = [
            ("专属顾问", "person.2.circle"),     // 双人图标
            ("常见问题", "questionmark.circle"),  // 问号图标
            ("联系客服", "headphones"),          // 耳机图标
            ("设置", "gearshape")               // 齿轮图标
        ]
        
        let stackView = createIconGrid(services)
        myServicesContainer.addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: myServicesTitle.bottomAnchor, constant: 16),
            stackView.leadingAnchor.constraint(equalTo: myServicesContainer.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: myServicesContainer.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: myServicesContainer.bottomAnchor, constant: -16)
        ])
    }
    
    private func createIconGrid(_ items: [(String, String)]) -> UIStackView {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually  
        stackView.alignment = .top
        
        items.forEach { title, iconName in
            let itemStack = UIStackView()
            itemStack.axis = .vertical
            itemStack.alignment = .center
            itemStack.spacing = 12  // 增加图标和文字的间距
            
            let iconView = UIImageView()
            iconView.image = UIImage(systemName: iconName)
            iconView.tintColor = .black  // 使用黑色图标
            iconView.contentMode = .scaleAspectFit
            iconView.widthAnchor.constraint(equalToConstant: 26).isActive = true   // 稍微调整图标大小
            iconView.heightAnchor.constraint(equalToConstant: 26).isActive = true
            
            let titleLabel = UILabel()
            titleLabel.text = title
            titleLabel.font = .systemFont(ofSize: 13)  
            titleLabel.textColor = .darkGray
            titleLabel.textAlignment = .center
            
            itemStack.addArrangedSubview(iconView)
            itemStack.addArrangedSubview(titleLabel)
            stackView.addArrangedSubview(itemStack)
        }
        
        return stackView
    }
    
    // 添加点击事件处理方法
    @objc private func userInfoCardTapped() {
        let userProfileVC = UserProfileViewController()
        userProfileVC.hidesBottomBarWhenPushed = true  // 隐藏底部标签栏
        navigationController?.pushViewController(userProfileVC, animated: true)
    }
} 