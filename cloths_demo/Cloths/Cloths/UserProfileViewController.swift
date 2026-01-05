import UIKit

class UserProfileViewController: UIViewController {
    
    // 头像部分
    private let avatarLabel: UILabel = {
        let label = UILabel()
        label.text = "头像"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 30
        imageView.backgroundColor = .systemGray6
        imageView.image = UIImage(systemName: "person.circle.fill")
        imageView.tintColor = .systemGray3
        return imageView
    }()
    
    // 昵称部分
    private let nicknameLabel: UILabel = {
        let label = UILabel()
        label.text = "我的昵称"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let nicknameValueLabel: UILabel = {
        let label = UILabel()
        label.text = "if"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    // Student ID 部分
    private let studentIdLabel: UILabel = {
        let label = UILabel()
        label.text = "Student ID"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let studentIdValueLabel: UILabel = {
        let label = UILabel()
        label.text = "未填写"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .systemGray
        return label
    }()
    
    // Student Email 部分
    private let studentEmailLabel: UILabel = {
        let label = UILabel()
        label.text = "Student email"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let studentEmailValueLabel: UILabel = {
        let label = UILabel()
        label.text = "未填写"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .systemGray
        return label
    }()
    
    // 手机号部分
    private let phoneLabel: UILabel = {
        let label = UILabel()
        label.text = "手机号"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let phoneValueLabel: UILabel = {
        let label = UILabel()
        label.text = "+8613159450158"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    // 实名认证部分
    private let verificationLabel: UILabel = {
        let label = UILabel()
        label.text = "实名认证"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let verificationValueLabel: UILabel = {
        let label = UILabel()
        label.text = "未认证"  // 使用斜体模拟手写效果
        label.font = .italicSystemFont(ofSize: 16)
        label.textColor = .systemRed
        return label
    }()
    
    // 动态展示商品开关
    private let dynamicDisplayLabel: UILabel = {
        let label = UILabel()
        label.text = "动态展示商品"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let dynamicDisplaySwitch: UISwitch = {
        let toggle = UISwitch()
        toggle.onTintColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 使用主题蓝色
        return toggle
    }()
    
    // 注销账号部分
    private let logoutLabel: UILabel = {
        let label = UILabel()
        label.text = "注销账号"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    // 箭头图标
    private let arrowConfig = UIImage.SymbolConfiguration(pointSize: 15, weight: .light)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "个人信息"
        
        // 添加返回按钮
        let backButton = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain,
            target: self,
            action: #selector(backButtonTapped)
        )
        backButton.tintColor = .black
        navigationItem.leftBarButtonItem = backButton
        
        // 添加所有子视图
        [avatarLabel, avatarImageView, nicknameLabel, nicknameValueLabel,
         studentIdLabel, studentIdValueLabel, studentEmailLabel, studentEmailValueLabel,
         phoneLabel, phoneValueLabel, verificationLabel, verificationValueLabel,
         dynamicDisplayLabel, dynamicDisplaySwitch, logoutLabel].forEach { view.addSubview($0) }
        
        // 添加分割线
        addSeparatorLines()
    }
    
    private func setupConstraints() {
        // 设置所有视图的自动布局约束
        [avatarLabel, avatarImageView, nicknameLabel, nicknameValueLabel,
         studentIdLabel, studentIdValueLabel, studentEmailLabel, studentEmailValueLabel,
         phoneLabel, phoneValueLabel, verificationLabel, verificationValueLabel,
         dynamicDisplayLabel, dynamicDisplaySwitch, logoutLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        let margin: CGFloat = 16
        let itemHeight: CGFloat = 60
        
        NSLayoutConstraint.activate([
            // 头像部分约束
            avatarLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            avatarLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            avatarLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            avatarImageView.centerYAnchor.constraint(equalTo: avatarLabel.centerYAnchor),
            avatarImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            avatarImageView.widthAnchor.constraint(equalToConstant: 60),
            avatarImageView.heightAnchor.constraint(equalToConstant: 60),
            
            // 昵称部分约束
            nicknameLabel.topAnchor.constraint(equalTo: avatarLabel.bottomAnchor),
            nicknameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            nicknameLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            nicknameValueLabel.centerYAnchor.constraint(equalTo: nicknameLabel.centerYAnchor),
            nicknameValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            
            // Student ID 部分约束
            studentIdLabel.topAnchor.constraint(equalTo: nicknameLabel.bottomAnchor),
            studentIdLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            studentIdLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            studentIdValueLabel.centerYAnchor.constraint(equalTo: studentIdLabel.centerYAnchor),
            studentIdValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            
            // Student Email 部分约束
            studentEmailLabel.topAnchor.constraint(equalTo: studentIdLabel.bottomAnchor),
            studentEmailLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            studentEmailLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            studentEmailValueLabel.centerYAnchor.constraint(equalTo: studentEmailLabel.centerYAnchor),
            studentEmailValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            
            // 手机号部分约束
            phoneLabel.topAnchor.constraint(equalTo: studentEmailLabel.bottomAnchor),
            phoneLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            phoneLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            phoneValueLabel.centerYAnchor.constraint(equalTo: phoneLabel.centerYAnchor),
            phoneValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            
            // 实名认证部分约束
            verificationLabel.topAnchor.constraint(equalTo: phoneLabel.bottomAnchor),
            verificationLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            verificationLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            verificationValueLabel.centerYAnchor.constraint(equalTo: verificationLabel.centerYAnchor),
            verificationValueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            
            // 动态展示商品开关约束
            dynamicDisplayLabel.topAnchor.constraint(equalTo: verificationLabel.bottomAnchor),
            dynamicDisplayLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            dynamicDisplayLabel.heightAnchor.constraint(equalToConstant: itemHeight),
            
            dynamicDisplaySwitch.centerYAnchor.constraint(equalTo: dynamicDisplayLabel.centerYAnchor),
            dynamicDisplaySwitch.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            
            // 注销账号部分约束
            logoutLabel.topAnchor.constraint(equalTo: dynamicDisplayLabel.bottomAnchor),
            logoutLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            logoutLabel.heightAnchor.constraint(equalToConstant: itemHeight)
        ])
        
        // 创建箭头图标
        let avatarArrow = createArrowImageView()
        let nicknameArrow = createArrowImageView()
        let studentIdArrow = createArrowImageView()
        let studentEmailArrow = createArrowImageView()
        let phoneArrow = createArrowImageView()
        let verificationArrow = createArrowImageView()
        let logoutArrow = createArrowImageView()
        
        [avatarArrow, nicknameArrow, studentIdArrow, studentEmailArrow,
         phoneArrow, verificationArrow, logoutArrow].forEach { view.addSubview($0) }
        
        NSLayoutConstraint.activate([
            // 头像箭头约束
            avatarArrow.centerYAnchor.constraint(equalTo: avatarImageView.centerYAnchor),
            avatarArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            avatarArrow.widthAnchor.constraint(equalToConstant: 8),
            avatarArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // 昵称箭头约束
            nicknameArrow.centerYAnchor.constraint(equalTo: nicknameLabel.centerYAnchor),
            nicknameArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            nicknameArrow.widthAnchor.constraint(equalToConstant: 8),
            nicknameArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // Student ID 箭头约束
            studentIdArrow.centerYAnchor.constraint(equalTo: studentIdLabel.centerYAnchor),
            studentIdArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            studentIdArrow.widthAnchor.constraint(equalToConstant: 8),
            studentIdArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // Student Email 箭头约束
            studentEmailArrow.centerYAnchor.constraint(equalTo: studentEmailLabel.centerYAnchor),
            studentEmailArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            studentEmailArrow.widthAnchor.constraint(equalToConstant: 8),
            studentEmailArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // 手机号箭头约束
            phoneArrow.centerYAnchor.constraint(equalTo: phoneLabel.centerYAnchor),
            phoneArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            phoneArrow.widthAnchor.constraint(equalToConstant: 8),
            phoneArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // 实名认证箭头约束
            verificationArrow.centerYAnchor.constraint(equalTo: verificationLabel.centerYAnchor),
            verificationArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            verificationArrow.widthAnchor.constraint(equalToConstant: 8),
            verificationArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // 注销账号箭头约束
            logoutArrow.centerYAnchor.constraint(equalTo: logoutLabel.centerYAnchor),
            logoutArrow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            logoutArrow.widthAnchor.constraint(equalToConstant: 8),
            logoutArrow.heightAnchor.constraint(equalToConstant: 13)
        ])
        
        // 调整值标签的约束，让它们在箭头左侧
        NSLayoutConstraint.activate([
            nicknameValueLabel.trailingAnchor.constraint(equalTo: nicknameArrow.leadingAnchor, constant: -8),
            studentIdValueLabel.trailingAnchor.constraint(equalTo: studentIdArrow.leadingAnchor, constant: -8),
            studentEmailValueLabel.trailingAnchor.constraint(equalTo: studentEmailArrow.leadingAnchor, constant: -8),
            phoneValueLabel.trailingAnchor.constraint(equalTo: phoneArrow.leadingAnchor, constant: -8),
            verificationValueLabel.trailingAnchor.constraint(equalTo: verificationArrow.leadingAnchor, constant: -8)
        ])
    }
    
    private func addSeparatorLines() {
        // 添加分割线
        let items: [UILabel] = [avatarLabel, nicknameLabel, studentIdLabel,
                               studentEmailLabel, phoneLabel, verificationLabel,
                               dynamicDisplayLabel, logoutLabel]
        
        items.forEach { item in
            let separator = UIView()
            separator.backgroundColor = .systemGray5
            view.addSubview(separator)
            separator.translatesAutoresizingMaskIntoConstraints = false
            
            NSLayoutConstraint.activate([
                separator.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                separator.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                separator.bottomAnchor.constraint(equalTo: item.bottomAnchor),
                separator.heightAnchor.constraint(equalToConstant: 0.5)
            ])
        }
    }
    
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    // 创建一个方法来生成箭头图标视图
    private func createArrowImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "chevron.right", withConfiguration: arrowConfig)
        imageView.tintColor = .systemGray3
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }
} 