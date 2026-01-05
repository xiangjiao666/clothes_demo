import UIKit

class BannerHeaderView: UICollectionReusableView {
    private let bannerScrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.isPagingEnabled = true
        sv.showsHorizontalScrollIndicator = false
        return sv
    }()
    
    private let bannerImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 12
        return iv
    }()
    
    private let bannerContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    private lazy var bannerTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "圣诞主题专区 🎄"
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textColor = .white
        label.shadowColor = UIColor(red: 198/255, green: 40/255, blue: 40/255, alpha: 0.5)
        label.shadowOffset = CGSize(width: 0, height: 2)
        return label
    }()
    
    private let bannerSubtitleLabel: UILabel = {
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
        button.configuration?.baseBackgroundColor = UIColor(red: 198/255, green: 40/255, blue: 40/255, alpha: 0.9)
        button.configuration?.baseForegroundColor = .white
        button.configuration?.cornerStyle = .medium
        button.configuration?.title = "🎁 查看活动"
        button.configuration?.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20)
        return button
    }()
    
    private let pageControl: CustomPageControl = {
        let control = CustomPageControl(numberOfPages: 2)
        return control
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        // 添加并配置滚动视图
        addSubview(bannerScrollView)
        bannerScrollView.translatesAutoresizingMaskIntoConstraints = false
        
        // 添加banner图片
        bannerScrollView.addSubview(bannerImageView)
        bannerImageView.translatesAutoresizingMaskIntoConstraints = false
        
        // 添加banner内容
        bannerImageView.addSubview(bannerContainer)
        bannerContainer.addSubview(bannerTitleLabel)
        bannerContainer.addSubview(bannerSubtitleLabel)
        bannerContainer.addSubview(bannerButton)
        
        [bannerContainer, bannerTitleLabel, bannerSubtitleLabel, bannerButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        // 添加页面控制器
        addSubview(pageControl)
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // 滚动视图约束
            bannerScrollView.topAnchor.constraint(equalTo: topAnchor),
            bannerScrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            bannerScrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            bannerScrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            // banner图片约束
            bannerImageView.topAnchor.constraint(equalTo: bannerScrollView.topAnchor),
            bannerImageView.leadingAnchor.constraint(equalTo: bannerScrollView.leadingAnchor),
            bannerImageView.trailingAnchor.constraint(equalTo: bannerScrollView.trailingAnchor),
            bannerImageView.bottomAnchor.constraint(equalTo: bannerScrollView.bottomAnchor),
            bannerImageView.widthAnchor.constraint(equalTo: bannerScrollView.widthAnchor),
            bannerImageView.heightAnchor.constraint(equalTo: bannerScrollView.heightAnchor),
            
            // banner内容约束
            bannerContainer.leadingAnchor.constraint(equalTo: bannerImageView.leadingAnchor, constant: 20),
            bannerContainer.trailingAnchor.constraint(equalTo: bannerImageView.trailingAnchor, constant: -20),
            bannerContainer.bottomAnchor.constraint(equalTo: bannerImageView.bottomAnchor, constant: -30),
            
            bannerTitleLabel.leadingAnchor.constraint(equalTo: bannerContainer.leadingAnchor),
            bannerTitleLabel.bottomAnchor.constraint(equalTo: bannerSubtitleLabel.topAnchor, constant: -8),
            
            bannerSubtitleLabel.leadingAnchor.constraint(equalTo: bannerContainer.leadingAnchor),
            bannerSubtitleLabel.bottomAnchor.constraint(equalTo: bannerButton.topAnchor, constant: -16),
            
            bannerButton.leadingAnchor.constraint(equalTo: bannerContainer.leadingAnchor),
            bannerButton.bottomAnchor.constraint(equalTo: bannerContainer.bottomAnchor),
            
            // 页面控制器约束
            pageControl.centerXAnchor.constraint(equalTo: centerXAnchor),
            pageControl.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16)
        ])
        
        // 添加渐变层
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(0.4).cgColor
        ]
        gradientLayer.locations = [0.5, 1.0]
        gradientLayer.frame = bounds
        bannerImageView.layer.addSublayer(gradientLayer)
        
        // 添加雪花动画效果
        let snowEmitter = CAEmitterLayer()
        snowEmitter.emitterPosition = CGPoint(x: bounds.width / 2, y: -50)
        snowEmitter.emitterShape = .line
        snowEmitter.emitterSize = CGSize(width: bounds.width * 2, height: 1)
        
        let snowflake = CAEmitterCell()
        snowflake.contents = UIImage(systemName: "snowflake")?.cgImage
        snowflake.birthRate = 15
        snowflake.lifetime = 10
        snowflake.velocity = 100
        snowflake.velocityRange = 40
        snowflake.yAcceleration = 30
        snowflake.scale = 0.2
        snowflake.scaleRange = 0.1
        snowflake.spin = 0.5
        snowflake.spinRange = 1
        snowflake.color = UIColor.white.cgColor
        snowflake.alphaSpeed = -0.1
        snowflake.emissionRange = .pi / 3
        
        let smallSnowflake = CAEmitterCell()
        smallSnowflake.contents = UIImage(systemName: "snowflake")?.cgImage
        smallSnowflake.birthRate = 25
        smallSnowflake.lifetime = 8
        smallSnowflake.velocity = 80
        smallSnowflake.velocityRange = 30
        smallSnowflake.yAcceleration = 20
        smallSnowflake.scale = 0.15
        smallSnowflake.scaleRange = 0.05
        smallSnowflake.spin = 0.5
        smallSnowflake.spinRange = 1
        smallSnowflake.color = UIColor.white.cgColor
        smallSnowflake.alphaSpeed = -0.1
        smallSnowflake.emissionRange = .pi / 3
        
        let tinySnowflake = CAEmitterCell()
        tinySnowflake.contents = UIImage(systemName: "snowflake")?.cgImage
        tinySnowflake.birthRate = 35
        tinySnowflake.lifetime = 6
        tinySnowflake.velocity = 60
        tinySnowflake.velocityRange = 20
        tinySnowflake.yAcceleration = 15
        tinySnowflake.scale = 0.1
        tinySnowflake.scaleRange = 0.03
        tinySnowflake.spin = 0.5
        tinySnowflake.spinRange = 1
        tinySnowflake.color = UIColor.white.cgColor
        tinySnowflake.alphaSpeed = -0.1
        tinySnowflake.emissionRange = .pi / 3
        
        snowEmitter.emitterCells = [snowflake, smallSnowflake, tinySnowflake]
        layer.addSublayer(snowEmitter)
    }
    
    func configure() {
        if let bannerImage = UIImage(named: "banner_christmas") {
            bannerImageView.image = bannerImage
        }
    }
    
    // 处理滚动效果
    func applyScrollEffect(alpha: CGFloat, transform: CGAffineTransform) {
        // 应用透明度
        bannerImageView.alpha = alpha
        bannerContainer.alpha = alpha
        pageControl.alpha = alpha
        
        // 应用变换
        self.transform = transform
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        // 更新渐变层frame
        if let gradientLayer = bannerImageView.layer.sublayers?.first as? CAGradientLayer {
            gradientLayer.frame = bounds
        }
    }
} 