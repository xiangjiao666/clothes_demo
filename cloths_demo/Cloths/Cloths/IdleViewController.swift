import UIKit

class IdleViewController: UIViewController {
    
    // 标题标签
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "我的闲置"
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textColor = .black
        label.textAlignment = .center
        return label
    }()
    
    // 可提现金额卡片
    private let balanceCard: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 浅蓝色
        view.layer.cornerRadius = 12
        return view
    }()
    
    // 可提现金额标题
    private let balanceTitle: UILabel = {
        let label = UILabel()
        label.text = "可提现金额(元)"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .white
        return label
    }()
    
    // 余额数字
    private let balanceAmount: UILabel = {
        let label = UILabel()
        label.text = "0.00"
        label.font = .systemFont(ofSize: 32, weight: .medium)
        label.textColor = .white
        return label
    }()
    
    // 累计收入
    private let totalIncome: UILabel = {
        let label = UILabel()
        label.text = "累计收入：¥0.00元"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .white
        return label
    }()
    
    // 详细按钮
    private let detailsButton: UILabel = {
        let label = UILabel()
        label.text = ">详细"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .white
        return label
    }()
    
    // 提现按钮
    private let withdrawButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("提现", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.backgroundColor = .yellow
        button.layer.cornerRadius = 15
        return button
    }()
    
    // 分类标签栏
    private let tabBar: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 我发布的标签
    private let publishedTab: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("我发布的", for: .normal)
        button.setTitleColor(UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0), for: .selected)  // 浅蓝色
        button.setTitleColor(.black, for: .normal)
        button.isSelected = true
        return button
    }()
    
    // 已售/已租标签
    private let soldTab: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("已售/已租", for: .normal)
        button.setTitleColor(UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0), for: .selected)  // 浅蓝色
        button.setTitleColor(.black, for: .normal)
        return button
    }()
    
    // 草稿箱标签
    private let draftTab: UIButton = {
        let button = UIButton(type: .custom)
        button.setTitle("草稿箱", for: .normal)
        button.setTitleColor(UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0), for: .selected)  // 浅蓝色
        button.setTitleColor(.black, for: .normal)
        return button
    }()
    
    // 底部指示器
    private let indicatorView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 浅蓝色
        return view
    }()
    
    // 空状态视图
    private let emptyStateView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 空状态图片
    private let emptyStateImage: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "doc.text.magnifyingglass")
        imageView.tintColor = .systemGray4
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    // 空状态文本
    private let emptyStateLabel: UILabel = {
        let label = UILabel()
        label.text = "暂无数据"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        label.textAlignment = .center
        return label
    }()
    
    // 底部发布按钮
    private let publishButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+发布闲置", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 浅蓝色
        button.titleLabel?.font = .systemFont(ofSize: 16)
        button.layer.cornerRadius = 22
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        // 添加视图
        view.addSubview(titleLabel)
        view.addSubview(balanceCard)
        balanceCard.addSubview(balanceTitle)
        balanceCard.addSubview(balanceAmount)
        balanceCard.addSubview(totalIncome)
        balanceCard.addSubview(detailsButton)
        balanceCard.addSubview(withdrawButton)
        
        view.addSubview(tabBar)
        tabBar.addSubview(publishedTab)
        tabBar.addSubview(soldTab)
        tabBar.addSubview(draftTab)
        tabBar.addSubview(indicatorView)
        
        view.addSubview(emptyStateView)
        emptyStateView.addSubview(emptyStateImage)
        emptyStateView.addSubview(emptyStateLabel)
        
        view.addSubview(publishButton)
        
        setupConstraints()
        setupActions()
    }
    
    private func setupConstraints() {
        [titleLabel, balanceCard, balanceTitle, balanceAmount, totalIncome,
         detailsButton, withdrawButton, tabBar, publishedTab, soldTab, draftTab,
         indicatorView, emptyStateView, emptyStateImage, emptyStateLabel,
         publishButton].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        NSLayoutConstraint.activate([
            // 标题约束
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // 余额卡片约束
            balanceCard.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            balanceCard.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            balanceCard.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            balanceCard.heightAnchor.constraint(equalToConstant: 120),
            
            // 余额标题约束
            balanceTitle.topAnchor.constraint(equalTo: balanceCard.topAnchor, constant: 16),
            balanceTitle.leadingAnchor.constraint(equalTo: balanceCard.leadingAnchor, constant: 16),
            
            // 余额数字约束
            balanceAmount.topAnchor.constraint(equalTo: balanceTitle.bottomAnchor, constant: 8),
            balanceAmount.leadingAnchor.constraint(equalTo: balanceCard.leadingAnchor, constant: 16),
            
            // 累计收入约束
            totalIncome.leadingAnchor.constraint(equalTo: balanceAmount.leadingAnchor),
            totalIncome.bottomAnchor.constraint(equalTo: balanceCard.bottomAnchor, constant: -16),
            
            // 详细按钮约束
            detailsButton.centerYAnchor.constraint(equalTo: totalIncome.centerYAnchor),
            detailsButton.leadingAnchor.constraint(equalTo: totalIncome.trailingAnchor, constant: 4),
            
            // 提现按钮约束
            withdrawButton.centerYAnchor.constraint(equalTo: balanceAmount.centerYAnchor),
            withdrawButton.trailingAnchor.constraint(equalTo: balanceCard.trailingAnchor, constant: -16),
            withdrawButton.widthAnchor.constraint(equalToConstant: 60),
            withdrawButton.heightAnchor.constraint(equalToConstant: 30),
            
            // 标签栏约束
            tabBar.topAnchor.constraint(equalTo: balanceCard.bottomAnchor, constant: 16),
            tabBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabBar.heightAnchor.constraint(equalToConstant: 44),
            
            // 标签按钮约束
            publishedTab.leadingAnchor.constraint(equalTo: tabBar.leadingAnchor),
            publishedTab.topAnchor.constraint(equalTo: tabBar.topAnchor),
            publishedTab.widthAnchor.constraint(equalTo: tabBar.widthAnchor, multiplier: 1/3),
            publishedTab.bottomAnchor.constraint(equalTo: tabBar.bottomAnchor),
            
            soldTab.leadingAnchor.constraint(equalTo: publishedTab.trailingAnchor),
            soldTab.topAnchor.constraint(equalTo: tabBar.topAnchor),
            soldTab.widthAnchor.constraint(equalTo: tabBar.widthAnchor, multiplier: 1/3),
            soldTab.bottomAnchor.constraint(equalTo: tabBar.bottomAnchor),
            
            draftTab.leadingAnchor.constraint(equalTo: soldTab.trailingAnchor),
            draftTab.topAnchor.constraint(equalTo: tabBar.topAnchor),
            draftTab.widthAnchor.constraint(equalTo: tabBar.widthAnchor, multiplier: 1/3),
            draftTab.bottomAnchor.constraint(equalTo: tabBar.bottomAnchor),
            
            // 指示器约束
            indicatorView.bottomAnchor.constraint(equalTo: tabBar.bottomAnchor),
            indicatorView.centerXAnchor.constraint(equalTo: publishedTab.centerXAnchor),
            indicatorView.widthAnchor.constraint(equalToConstant: 30),
            indicatorView.heightAnchor.constraint(equalToConstant: 2),
            
            // 空状态视图约束
            emptyStateView.topAnchor.constraint(equalTo: tabBar.bottomAnchor),
            emptyStateView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyStateView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptyStateView.bottomAnchor.constraint(equalTo: publishButton.topAnchor),
            
            // 空状态图片约束
            emptyStateImage.centerXAnchor.constraint(equalTo: emptyStateView.centerXAnchor),
            emptyStateImage.centerYAnchor.constraint(equalTo: emptyStateView.centerYAnchor, constant: -30),
            emptyStateImage.widthAnchor.constraint(equalToConstant: 60),
            emptyStateImage.heightAnchor.constraint(equalToConstant: 60),
            
            // 空状态文本约束
            emptyStateLabel.topAnchor.constraint(equalTo: emptyStateImage.bottomAnchor, constant: 8),
            emptyStateLabel.centerXAnchor.constraint(equalTo: emptyStateView.centerXAnchor),
            
            // 发布按钮约束
            publishButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            publishButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            publishButton.widthAnchor.constraint(equalToConstant: 200),
            publishButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    private func setupActions() {
        [publishedTab, soldTab, draftTab].forEach { button in
            button.addTarget(self, action: #selector(tabButtonTapped(_:)), for: .touchUpInside)
        }
        
        publishButton.addTarget(self, action: #selector(publishButtonTapped), for: .touchUpInside)
    }
    
    @objc private func tabButtonTapped(_ sender: UIButton) {
        [publishedTab, soldTab, draftTab].forEach { $0.isSelected = false }
        sender.isSelected = true
        
        UIView.animate(withDuration: 0.3) {
            self.indicatorView.center.x = sender.center.x
        }
    }
    
    @objc private func publishButtonTapped() {
        let publishVC = PublishIdleViewController()
        publishVC.hidesBottomBarWhenPushed = true  // 隐藏底部标签栏
        navigationController?.pushViewController(publishVC, animated: true)
    }
} 