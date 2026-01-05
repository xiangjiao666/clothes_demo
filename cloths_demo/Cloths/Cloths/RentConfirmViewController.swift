import UIKit

class RentConfirmViewController: UIViewController {
    
    // MARK: - Properties
    
    // 基础容器
    private let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.backgroundColor = .systemGray6
        sv.showsVerticalScrollIndicator = true
        return sv
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        return view
    }()
    
    // 底部确认栏
    private let bottomBar: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 总价标签
    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.text = "消费：¥0"
        label.font = .systemFont(ofSize: 15)
        label.textColor = .black
        return label
    }()
    
    // 优惠价格标签
    private let discountLabel: UILabel = {
        let label = UILabel()
        label.text = "已优惠¥0"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemRed
        return label
    }()
    
    // 确认按钮
    private let confirmButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("免押租", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .black
        button.layer.cornerRadius = 4
        button.titleLabel?.font = .systemFont(ofSize: 16)
        return button
    }()
    
    // 协议按钮
    private let agreementButton: UIButton = {
        let button = UIButton(type: .custom)
        let circleConfig = UIImage.SymbolConfiguration(pointSize: 20, weight: .regular)
        let circleImage = UIImage(systemName: "circle", withConfiguration: circleConfig)?
            .withTintColor(.systemGray3, renderingMode: .alwaysOriginal)
        button.setImage(circleImage, for: .normal)
        return button
    }()
    
    // 协议文本
    private let agreementLabel: UILabel = {
        let label = UILabel()
        label.text = "我已同意《商品租赁协议》"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // 地址选择视图
    private let addressView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        return view
    }()
    
    private let addAddressButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 16)
        let plusImage = UIImage(systemName: "plus.circle", withConfiguration: config)
        button.setImage(plusImage, for: .normal)
        button.setTitle(" 请添加收货地址", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.tintColor = .black
        button.contentHorizontalAlignment = .left
        return button
    }()
    
    private let addressArrow: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "chevron.right")
        imageView.tintColor = .systemGray3
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    // 虚线分隔符
    private let dashedLineView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    // 面交选择视图
    private let meetingView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let meetingLabel: UILabel = {
        let label = UILabel()
        label.text = "选择是否面交"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        return label
    }()
    
    private let meetingSliderContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6.withAlphaComponent(0.5)
        view.layer.cornerRadius = 20
        view.clipsToBounds = true
        return view
    }()
    
    private let meetingSlider: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBlue
        view.layer.cornerRadius = 18
        view.clipsToBounds = true
        return view
    }()
    
    private let noMeetingLabel: UILabel = {
        let label = UILabel()
        label.text = "不面交"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()
    
    private let meetingLabel2: UILabel = {
        let label = UILabel()
        label.text = "面交"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        label.textAlignment = .center
        return label
    }()
    
    // 商品信息视图
    private let productInfoView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let productImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 4
        iv.backgroundColor = .systemGray6
        return iv
    }()
    
    private let productTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        label.numberOfLines = 2
        return label
    }()
    
    private let productSpecLabel: UILabel = {
        let label = UILabel()
        label.text = "选择：尺码 S"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    private let priceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let memberLabel: UILabel = {
        let label = UILabel()
        label.text = "会员"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGreen
        label.backgroundColor = .systemGreen.withAlphaComponent(0.1)
        label.textAlignment = .center
        label.layer.cornerRadius = 2
        label.clipsToBounds = true
        return label
    }()
    
    private let nonMemberPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // 租赁日期标签
    private let startDateTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "预计起租日"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        return label
    }()
    
    private let startDateIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "calendar")
        iv.tintColor = .systemGreen
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    private let startDateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .black
        return label
    }()
    
    private let endDateTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "预计归还日"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        return label
    }()
    
    private let endDateIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "calendar")
        iv.tintColor = .systemRed
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    private let endDateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .black
        return label
    }()
    
    private let durationIcon: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "arrow.right")
        iv.tintColor = .systemGray
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    private let durationLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemGray
        label.textAlignment = .center
        return label
    }()
    
    private let dateHintLabel: UILabel = {
        let label = UILabel()
        label.text = "提示：预计起租日仅供参考，实际起租日为物品到手日"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        label.textAlignment = .center
        return label
    }()
    
    // 商品属性
    var product: Models.Product? {
        didSet {
            updateUI()
        }
    }
    
    // 添加租金相关属性
    private let rentPriceView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let rentPriceTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "租金"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let rentPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        label.textAlignment = .right
        return label
    }()
    
    private let originalPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray3
        label.textAlignment = .right
        
        // 添加删除线
        let attributes: [NSAttributedString.Key: Any] = [
            .strikethroughStyle: NSUnderlineStyle.single.rawValue,
            .strikethroughColor: UIColor.systemGray3,
            .foregroundColor: UIColor.systemGray3
        ]
        label.attributedText = NSAttributedString(string: "¥0", attributes: attributes)
        return label
    }()
    
    private let memberDiscountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        label.text = "会员价优惠权益，租金减免"
        return label
    }()
    
    // 在类的属性部分添加
    private let dateContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 添加押金相关属性
    private let depositView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let depositTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "商品押金"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        return label
    }()
    
    private let depositAmountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .black
        label.textAlignment = .right
        return label
    }()
    
    private let creditFreeLabel: UILabel = {
        let label = UILabel()
        label.text = "芝麻信用免押"
        label.font = .systemFont(ofSize: 13)
        label.textColor = UIColor(red: 0.2, green: 0.5, blue: 1.0, alpha: 1.0)
        label.backgroundColor = UIColor(red: 0.9, green: 0.95, blue: 1.0, alpha: 1.0)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        label.textAlignment = .center
        
        // 增加内边距
        let padding = UIEdgeInsets(top: 4, left: 12, bottom: 4, right: 12)  // 增加左右内边距
        label.layoutMargins = padding
        return label
    }()
    
    private let depositArrow: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "chevron.right")
        iv.tintColor = .systemGray3
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    // 添加租金优惠券相关属性
    private let couponView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let couponTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "租金优惠券"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        return label
    }()
    
    private let couponValueLabel: UILabel = {
        let label = UILabel()
        label.text = "暂无可用 >"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .systemGray
        label.textAlignment = .right
        return label
    }()
    
    // 添加平台押金减免相关属性
    private let platformDepositView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private let platformDepositLabel: UILabel = {
        let label = UILabel()
        label.text = "平台押金减免"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        return label
    }()
    
    private let verifyButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("实名认证提升免押额度 >", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 13)
        button.setTitleColor(UIColor(red: 0.2, green: 0.5, blue: 1.0, alpha: 1.0), for: .normal)
        button.backgroundColor = UIColor(red: 0.9, green: 0.95, blue: 1.0, alpha: 1.0)
        button.layer.cornerRadius = 2
        
        // 增加内边距
        button.contentEdgeInsets = UIEdgeInsets(top: 4, left: 12, bottom: 4, right: 12)  // 增加左右内边距
        return button
    }()
    
    private let depositHintLabel: UILabel = {
        let label = UILabel()
        label.text = "点击【去免押】，600分以上押金最高可全免"
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBasicUI()
        setupBottomBar()
        setupAddressView()
        setupMeetingView()
        setupProductInfoView()
        setupRentPriceView()
        setupCouponView()
        setupDepositView()
        setupPlatformDepositView()
    }
    
    // MARK: - Setup
    
    private func setupBasicUI() {
        view.backgroundColor = .systemGray6
        
        // 配置导航栏
        title = "确认订单"
        navigationController?.navigationBar.titleTextAttributes = [
            .font: UIFont.systemFont(ofSize: 18, weight: .medium),
            .foregroundColor: UIColor.black
        ]
        
        // 添加返回按钮
        let backButton = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left")?
                .withConfiguration(UIImage.SymbolConfiguration(pointSize: 16, weight: .medium)),
            style: .plain,
            target: self,
            action: #selector(backButtonTapped)
        )
        backButton.tintColor = .black
        navigationItem.leftBarButtonItem = backButton
        
        // 设置导航栏样式
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        navigationController?.navigationBar.shadowImage = UIImage()
        navigationController?.navigationBar.isTranslucent = true
        navigationController?.navigationBar.backgroundColor = .clear
        
        // 添加基础视图
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        view.addSubview(bottomBar)
        
        // 设置约束
        [scrollView, contentView, bottomBar].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // ScrollView
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor),
            
            // ContentView
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            // BottomBar
            bottomBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomBar.heightAnchor.constraint(equalToConstant: 80)
        ])
    }
    
    private func setupBottomBar() {
        // 添加底部栏的子视图
        bottomBar.addSubview(agreementButton)
        bottomBar.addSubview(agreementLabel)
        bottomBar.addSubview(totalPriceLabel)
        bottomBar.addSubview(discountLabel)
        bottomBar.addSubview(confirmButton)
        
        // 设置约束
        [agreementButton, agreementLabel, totalPriceLabel, discountLabel, confirmButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            agreementButton.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor, constant: 16),
            agreementButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            agreementButton.widthAnchor.constraint(equalToConstant: 20),
            agreementButton.heightAnchor.constraint(equalToConstant: 20),
            
            agreementLabel.leadingAnchor.constraint(equalTo: agreementButton.trailingAnchor, constant: 4),
            agreementLabel.centerYAnchor.constraint(equalTo: agreementButton.centerYAnchor),
            
            confirmButton.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -16),
            confirmButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            confirmButton.widthAnchor.constraint(equalToConstant: 100),
            confirmButton.heightAnchor.constraint(equalToConstant: 40),
            
            totalPriceLabel.trailingAnchor.constraint(equalTo: confirmButton.leadingAnchor, constant: -16),
            totalPriceLabel.bottomAnchor.constraint(equalTo: bottomBar.centerYAnchor, constant: -2),
            
            discountLabel.trailingAnchor.constraint(equalTo: confirmButton.leadingAnchor, constant: -16),
            discountLabel.topAnchor.constraint(equalTo: bottomBar.centerYAnchor, constant: 2)
        ])
        
        // 添加协议按钮点击事件
        agreementButton.addTarget(self, action: #selector(agreementButtonTapped), for: .touchUpInside)
    }
    
    private func setupAddressView() {
        // 添加地址视图和虚线分隔符 contentView
        contentView.addSubview(addressView)
        contentView.addSubview(dashedLineView)
        addressView.addSubview(addAddressButton)
        addressView.addSubview(addressArrow)
        
        // 修改按钮样式
        addAddressButton.titleLabel?.font = .systemFont(ofSize: 16)
        if #available(iOS 15.0, *) {
            var config = UIButton.Configuration.plain()
            config.contentInsets = NSDirectionalEdgeInsets(top: 12, leading: 0, bottom: 12, trailing: 0)
            addAddressButton.configuration = config
        } else {
            addAddressButton.contentEdgeInsets = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
        }
        
        // 设置约束
        [addressView, addAddressButton, addressArrow, dashedLineView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 地址视图约束 - 增加高度
            addressView.topAnchor.constraint(equalTo: contentView.topAnchor),
            addressView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            addressView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            addressView.heightAnchor.constraint(equalToConstant: 90),  // 从70增加到90
            
            // 添加地址按钮约束 - 调整位置
            addAddressButton.centerXAnchor.constraint(equalTo: addressView.centerXAnchor),  // 居中显示
            addAddressButton.centerYAnchor.constraint(equalTo: addressView.centerYAnchor),
            
            // 箭头图标约束
            addressArrow.centerYAnchor.constraint(equalTo: addressView.centerYAnchor),
            addressArrow.trailingAnchor.constraint(equalTo: addressView.trailingAnchor, constant: -16),
            addressArrow.widthAnchor.constraint(equalToConstant: 8),
            addressArrow.heightAnchor.constraint(equalToConstant: 13),
            
            // 虚线分隔符约束
            dashedLineView.topAnchor.constraint(equalTo: addressView.bottomAnchor),
            dashedLineView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            dashedLineView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            dashedLineView.heightAnchor.constraint(equalToConstant: 1)
        ])
        
        // 添加点击事件
        addAddressButton.addTarget(self, action: #selector(addAddressButtonTapped), for: .touchUpInside)
        
        // 添加整个视图的点击手势
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(addressViewTapped))
        addressView.addGestureRecognizer(tapGesture)
        addressView.isUserInteractionEnabled = true
        
        // 绘制虚线
        let shapeLayer = CAShapeLayer()
        shapeLayer.lineWidth = 1
        
        // 创建渐变层
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 1)
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
        
        // 设置渐变色
        let colors: [CGColor] = [
            UIColor.systemRed.cgColor,
            UIColor.systemBlue.cgColor,
            UIColor.systemRed.cgColor,
            UIColor.systemBlue.cgColor,
            UIColor.systemRed.cgColor,
            UIColor.systemBlue.cgColor,
            UIColor.systemRed.cgColor
        ]
        gradientLayer.colors = colors
        
        // 设置颜色位置
        gradientLayer.locations = [0.0, 0.167, 0.334, 0.5, 0.667, 0.834, 1.0]
        
        // 创建虚线路径
        let path = CGMutablePath()
        let dashLength: CGFloat = UIScreen.main.bounds.width / 14  // 改回原来的长度
        var currentX: CGFloat = 0
        
        while currentX < UIScreen.main.bounds.width {
            path.move(to: CGPoint(x: currentX, y: 0.5))
            path.addLine(to: CGPoint(x: currentX + dashLength, y: 0.5))
            currentX += dashLength * 2
        }
        
        shapeLayer.path = path
        shapeLayer.strokeColor = UIColor.black.cgColor
        shapeLayer.lineCap = .round
        
        // 将渐变层设置为 shapeLayer 的遮罩
        gradientLayer.mask = shapeLayer
        
        // 添加到视图层
        dashedLineView.layer.addSublayer(gradientLayer)
    }
    
    private func setupMeetingView() {
        // 添加视图
        contentView.addSubview(meetingView)
        meetingView.addSubview(meetingLabel)
        meetingView.addSubview(meetingSliderContainer)
        meetingSliderContainer.addSubview(meetingSlider)
        meetingSliderContainer.addSubview(noMeetingLabel)
        meetingSliderContainer.addSubview(meetingLabel2)
        
        // 设置约束
        [meetingView, meetingLabel, meetingSliderContainer, 
         meetingSlider, noMeetingLabel, meetingLabel2].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 面交视图约束 - 添加顶部间距
            meetingView.topAnchor.constraint(equalTo: dashedLineView.bottomAnchor, constant: 12), // 添加12点的间距
            meetingView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            meetingView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            meetingView.heightAnchor.constraint(equalToConstant: 60),
            
            // 标题约束 - 调整为垂直居中
            meetingLabel.leadingAnchor.constraint(equalTo: meetingView.leadingAnchor, constant: 16),
            meetingLabel.centerYAnchor.constraint(equalTo: meetingView.centerYAnchor),
            
            // 滑块容器约束 - 改为靠右且垂直居中
            meetingSliderContainer.trailingAnchor.constraint(equalTo: meetingView.trailingAnchor, constant: -16),
            meetingSliderContainer.centerYAnchor.constraint(equalTo: meetingView.centerYAnchor),
            meetingSliderContainer.widthAnchor.constraint(equalToConstant: 160),
            meetingSliderContainer.heightAnchor.constraint(equalToConstant: 36),
            
            // 滑块约束
            meetingSlider.leadingAnchor.constraint(equalTo: meetingSliderContainer.leadingAnchor, constant: 2),
            meetingSlider.centerYAnchor.constraint(equalTo: meetingSliderContainer.centerYAnchor),
            meetingSlider.widthAnchor.constraint(equalTo: meetingSliderContainer.widthAnchor, multiplier: 0.5, constant: -4),
            meetingSlider.heightAnchor.constraint(equalTo: meetingSliderContainer.heightAnchor, constant: -4),
            
            // 不面交标签束
            noMeetingLabel.centerXAnchor.constraint(equalTo: meetingSlider.centerXAnchor),
            noMeetingLabel.centerYAnchor.constraint(equalTo: meetingSlider.centerYAnchor),
            
            // 面交标签约束
            meetingLabel2.trailingAnchor.constraint(equalTo: meetingSliderContainer.trailingAnchor, constant: -16),
            meetingLabel2.centerYAnchor.constraint(equalTo: meetingSliderContainer.centerYAnchor)
        ])
        
        // 添加点击手势 - 修改为整个容器可点击
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(meetingSliderContainerTapped))
        meetingSliderContainer.addGestureRecognizer(tapGesture)
        meetingSliderContainer.isUserInteractionEnabled = true
    }
    
    private func setupProductInfoView() {
        // 添加视图
        contentView.addSubview(productInfoView)
        contentView.addSubview(dateContainer)
        
        productInfoView.addSubview(productImageView)
        productInfoView.addSubview(productTitleLabel)
        productInfoView.addSubview(productSpecLabel)
        productInfoView.addSubview(priceLabel)
        productInfoView.addSubview(memberLabel)
        productInfoView.addSubview(nonMemberPriceLabel)
        
        // 设置束
        [productInfoView, productImageView, productTitleLabel, productSpecLabel,
         priceLabel, memberLabel, nonMemberPriceLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 商品信息视图约束 - 添加顶部间距
            productInfoView.topAnchor.constraint(equalTo: meetingView.bottomAnchor, constant: 12),
            productInfoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            productInfoView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            productInfoView.heightAnchor.constraint(equalToConstant: 120),
            
            // 商品图片约束
            productImageView.leadingAnchor.constraint(equalTo: productInfoView.leadingAnchor, constant: 16),
            productImageView.centerYAnchor.constraint(equalTo: productInfoView.centerYAnchor),
            productImageView.widthAnchor.constraint(equalToConstant: 80),
            productImageView.heightAnchor.constraint(equalToConstant: 80),
            
            // 商品标题约束
            productTitleLabel.topAnchor.constraint(equalTo: productImageView.topAnchor, constant: 4),
            productTitleLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            productTitleLabel.trailingAnchor.constraint(equalTo: productInfoView.trailingAnchor, constant: -16),
            
            // 商品规格约束
            productSpecLabel.topAnchor.constraint(equalTo: productTitleLabel.bottomAnchor, constant: 8),
            productSpecLabel.leadingAnchor.constraint(equalTo: productTitleLabel.leadingAnchor),
            
            // 价格约束
            priceLabel.leadingAnchor.constraint(equalTo: productTitleLabel.leadingAnchor),
            priceLabel.bottomAnchor.constraint(equalTo: productImageView.bottomAnchor),
            
            // 会员标签约束
            memberLabel.leadingAnchor.constraint(equalTo: priceLabel.trailingAnchor, constant: 8),
            memberLabel.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor),
            memberLabel.widthAnchor.constraint(equalToConstant: 36),
            memberLabel.heightAnchor.constraint(equalToConstant: 18),
            
            // 非会员价��约束
            nonMemberPriceLabel.leadingAnchor.constraint(equalTo: memberLabel.trailingAnchor, constant: 8),
            nonMemberPriceLabel.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor)
        ])
        
        // 添加日期显示视图
        dateContainer.addSubview(startDateTitleLabel)
        dateContainer.addSubview(startDateIcon)
        dateContainer.addSubview(startDateLabel)
        dateContainer.addSubview(endDateTitleLabel)
        dateContainer.addSubview(endDateIcon)
        dateContainer.addSubview(endDateLabel)
        dateContainer.addSubview(durationIcon)
        dateContainer.addSubview(durationLabel)
        dateContainer.addSubview(dateHintLabel)
        
        [startDateTitleLabel, startDateIcon, startDateLabel, 
         endDateTitleLabel, endDateIcon, endDateLabel,
         durationIcon, durationLabel, dateHintLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        dateContainer.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            // 日期容器约束 - 移除与商品信息的间距
            dateContainer.topAnchor.constraint(equalTo: productInfoView.bottomAnchor),  // 移除 constant: 12
            dateContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            dateContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            dateContainer.heightAnchor.constraint(equalToConstant: 120),  // 减小高度
            
            // 起始日期标题和图标约束
            startDateIcon.topAnchor.constraint(equalTo: dateContainer.topAnchor, constant: 16),
            startDateIcon.leadingAnchor.constraint(equalTo: dateContainer.leadingAnchor, constant: 16),  // 改为16
            startDateIcon.widthAnchor.constraint(equalToConstant: 16),
            startDateIcon.heightAnchor.constraint(equalToConstant: 16),
            
            startDateTitleLabel.centerYAnchor.constraint(equalTo: startDateIcon.centerYAnchor),
            startDateTitleLabel.leadingAnchor.constraint(equalTo: startDateIcon.trailingAnchor, constant: 4),
            
            // 起始日期值约束
            startDateLabel.topAnchor.constraint(equalTo: startDateIcon.bottomAnchor, constant: 8),
            startDateLabel.leadingAnchor.constraint(equalTo: startDateIcon.leadingAnchor),
            
            // 结束日期标题和图标约束
            endDateIcon.topAnchor.constraint(equalTo: dateContainer.topAnchor, constant: 16),
            endDateIcon.leadingAnchor.constraint(equalTo: dateContainer.centerXAnchor, constant: 40),  // 从右边改为从中间开始
            endDateIcon.widthAnchor.constraint(equalToConstant: 16),
            endDateIcon.heightAnchor.constraint(equalToConstant: 16),
            
            endDateTitleLabel.centerYAnchor.constraint(equalTo: endDateIcon.centerYAnchor),
            endDateTitleLabel.leadingAnchor.constraint(equalTo: endDateIcon.trailingAnchor, constant: 4),
            
            // 结束日期值约束
            endDateLabel.topAnchor.constraint(equalTo: endDateIcon.bottomAnchor, constant: 8),
            endDateLabel.leadingAnchor.constraint(equalTo: endDateIcon.leadingAnchor),
            endDateLabel.trailingAnchor.constraint(lessThanOrEqualTo: dateContainer.trailingAnchor, constant: -16),
            
            // 箭头和租期约束
            durationIcon.centerXAnchor.constraint(equalTo: dateContainer.centerXAnchor),
            durationIcon.centerYAnchor.constraint(equalTo: startDateLabel.centerYAnchor),
            durationIcon.widthAnchor.constraint(equalToConstant: 16),
            durationIcon.heightAnchor.constraint(equalToConstant: 16),
            
            durationLabel.centerXAnchor.constraint(equalTo: dateContainer.centerXAnchor),
            durationLabel.topAnchor.constraint(equalTo: durationIcon.bottomAnchor, constant: 4),
            
            // 提示文本约束 - 增加与租期标签的间距
            dateHintLabel.centerXAnchor.constraint(equalTo: dateContainer.centerXAnchor),
            dateHintLabel.topAnchor.constraint(equalTo: startDateLabel.bottomAnchor, constant: 24),  // 从12改为24
            dateHintLabel.leadingAnchor.constraint(equalTo: dateContainer.leadingAnchor, constant: 16),
            dateHintLabel.trailingAnchor.constraint(equalTo: dateContainer.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupRentPriceView() {
        // 添加视图
        contentView.addSubview(rentPriceView)
        rentPriceView.addSubview(rentPriceTitleLabel)
        rentPriceView.addSubview(rentPriceLabel)
        rentPriceView.addSubview(originalPriceLabel)
        rentPriceView.addSubview(memberDiscountLabel)
        
        [rentPriceView, rentPriceTitleLabel, rentPriceLabel, 
         originalPriceLabel, memberDiscountLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 租金视图约束
            rentPriceView.topAnchor.constraint(equalTo: dateContainer.bottomAnchor),
            rentPriceView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            rentPriceView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            rentPriceView.heightAnchor.constraint(equalToConstant: 100),
            
            // 租金标题约束
            rentPriceTitleLabel.topAnchor.constraint(equalTo: rentPriceView.topAnchor, constant: 16),
            rentPriceTitleLabel.leadingAnchor.constraint(equalTo: rentPriceView.leadingAnchor, constant: 16),
            
            // 租金价格约束
            rentPriceLabel.centerYAnchor.constraint(equalTo: rentPriceTitleLabel.centerYAnchor),
            rentPriceLabel.trailingAnchor.constraint(equalTo: rentPriceView.trailingAnchor, constant: -16),
            
            // 原价约束
            originalPriceLabel.topAnchor.constraint(equalTo: rentPriceLabel.bottomAnchor, constant: 4),
            originalPriceLabel.trailingAnchor.constraint(equalTo: rentPriceView.trailingAnchor, constant: -16),
            
            // 会员优惠说明约束
            memberDiscountLabel.topAnchor.constraint(equalTo: originalPriceLabel.bottomAnchor, constant: 4),
            memberDiscountLabel.leadingAnchor.constraint(equalTo: rentPriceView.leadingAnchor, constant: 16),
            memberDiscountLabel.trailingAnchor.constraint(equalTo: rentPriceView.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupDepositView() {
        // 添加视图
        contentView.addSubview(depositView)
        depositView.addSubview(depositTitleLabel)
        depositView.addSubview(depositAmountLabel)
        depositView.addSubview(creditFreeLabel)
        depositView.addSubview(depositArrow)
        
        [depositView, depositTitleLabel, depositAmountLabel, 
         creditFreeLabel, depositArrow].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 押金视图约束
            depositView.topAnchor.constraint(equalTo: couponView.bottomAnchor),  // 改为跟在优惠券视图后面
            depositView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            depositView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            depositView.heightAnchor.constraint(equalToConstant: 60),
            
            // 押金标题约束
            depositTitleLabel.leadingAnchor.constraint(equalTo: depositView.leadingAnchor, constant: 16),
            depositTitleLabel.centerYAnchor.constraint(equalTo: depositView.centerYAnchor),
            
            // 信用免押标签约束 - 调整位置和大小
            creditFreeLabel.leadingAnchor.constraint(equalTo: depositTitleLabel.trailingAnchor, constant: 8),  // 紧跟在标题后面
            creditFreeLabel.centerYAnchor.constraint(equalTo: depositTitleLabel.centerYAnchor),
            creditFreeLabel.heightAnchor.constraint(equalToConstant: 24),  // 固定高度
            
            // 押金金额约束 - 调整位置
            depositAmountLabel.trailingAnchor.constraint(equalTo: depositArrow.leadingAnchor, constant: -8),
            depositAmountLabel.centerYAnchor.constraint(equalTo: depositView.centerYAnchor),
            
            // 箭头图标约束
            depositArrow.trailingAnchor.constraint(equalTo: depositView.trailingAnchor, constant: -16),
            depositArrow.centerYAnchor.constraint(equalTo: depositView.centerYAnchor),
            depositArrow.widthAnchor.constraint(equalToConstant: 8),
            depositArrow.heightAnchor.constraint(equalToConstant: 13)
        ])
        
        // 添加点击手势
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(depositViewTapped))
        depositView.addGestureRecognizer(tapGesture)
        depositView.isUserInteractionEnabled = true
    }
    
    private func setupCouponView() {
        contentView.addSubview(couponView)
        couponView.addSubview(couponTitleLabel)
        couponView.addSubview(couponValueLabel)
        
        [couponView, couponTitleLabel, couponValueLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 优惠券视图约束
            couponView.topAnchor.constraint(equalTo: rentPriceView.bottomAnchor),
            couponView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            couponView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            couponView.heightAnchor.constraint(equalToConstant: 50),
            
            // 标题约束
            couponTitleLabel.leadingAnchor.constraint(equalTo: couponView.leadingAnchor, constant: 16),
            couponTitleLabel.centerYAnchor.constraint(equalTo: couponView.centerYAnchor),
            
            // 值约束
            couponValueLabel.trailingAnchor.constraint(equalTo: couponView.trailingAnchor, constant: -16),
            couponValueLabel.centerYAnchor.constraint(equalTo: couponView.centerYAnchor)
        ])
    }
    
    private func setupPlatformDepositView() {
        contentView.addSubview(platformDepositView)
        platformDepositView.addSubview(platformDepositLabel)
        platformDepositView.addSubview(verifyButton)
        platformDepositView.addSubview(depositHintLabel)
        
        [platformDepositView, platformDepositLabel, verifyButton, depositHintLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 平台押金视图约束 - 增加高度以容纳提示文字
            platformDepositView.topAnchor.constraint(equalTo: depositView.bottomAnchor),
            platformDepositView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            platformDepositView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            platformDepositView.heightAnchor.constraint(equalToConstant: 100),  // 增加高度
            platformDepositView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            // 标题约束
            platformDepositLabel.leadingAnchor.constraint(equalTo: platformDepositView.leadingAnchor, constant: 16),
            platformDepositLabel.topAnchor.constraint(equalTo: platformDepositView.topAnchor, constant: 16),
            
            // 认证按钮约束
            verifyButton.trailingAnchor.constraint(equalTo: platformDepositView.trailingAnchor, constant: -16),
            verifyButton.centerYAnchor.constraint(equalTo: platformDepositLabel.centerYAnchor),
            verifyButton.heightAnchor.constraint(equalToConstant: 24),
            
            // 提示文本约束 - 添加回来并调整位置
            depositHintLabel.leadingAnchor.constraint(equalTo: platformDepositView.leadingAnchor, constant: 16),
            depositHintLabel.topAnchor.constraint(equalTo: platformDepositLabel.bottomAnchor, constant: 16),
            depositHintLabel.trailingAnchor.constraint(equalTo: platformDepositView.trailingAnchor, constant: -16)
        ])
    }
    
    // MARK: - Actions
    
    @objc private func agreementButtonTapped() {
        agreementButton.isSelected.toggle()
        
        let circleConfig = UIImage.SymbolConfiguration(pointSize: 20, weight: .regular)
        let circleImage = UIImage(systemName: agreementButton.isSelected ? "circle.fill" : "circle",
                                withConfiguration: circleConfig)?
            .withTintColor(agreementButton.isSelected ? .systemGreen : .systemGray3,
                          renderingMode: .alwaysOriginal)
        
        UIView.animate(withDuration: 0.2) {
            self.agreementButton.setImage(circleImage, for: .normal)
            self.agreementButton.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        } completion: { _ in
            UIView.animate(withDuration: 0.1) {
                self.agreementButton.transform = .identity
            }
        }
    }
    
    @objc private func addAddressButtonTapped() {
        // 处理添加地址按钮点击事件
        print("Add address button tapped")
    }
    
    @objc private func addressViewTapped() {
        // 处理整个地址视图的点击事件
        print("Address view tapped")
    }
    
    @objc private func meetingSliderContainerTapped() {
        let isMeeting = meetingSlider.transform.tx > 0
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.2) {
            if isMeeting {
                // 切换到不面交
                self.meetingSlider.transform = .identity
                self.noMeetingLabel.textColor = .white
                self.meetingLabel2.textColor = .systemGray
            } else {
                // 切换到面交
                let maxTranslation = self.meetingSliderContainer.bounds.width / 2
                self.meetingSlider.transform = CGAffineTransform(translationX: maxTranslation, y: 0)
                self.noMeetingLabel.textColor = .systemGray
                self.meetingLabel2.textColor = .white
            }
        }
    }
    
    @objc private func depositViewTapped() {
        print("Deposit view tapped")
    }
    
    // MARK: - Public Methods
    
    public func updateRentDates(startDate: Date, endDate: Date) {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM月dd日 HH:mm"
        
        // 更新日期显示
        startDateLabel.text = formatter.string(from: startDate)
        endDateLabel.text = formatter.string(from: endDate)
        
        // 计算租期（天数）
        let days = Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 1
        durationLabel.text = "共\(days)天"
        
        // 计算价格
        guard let product = product else { return }
        let totalPrice = Double(days) * product.price
        let nonMemberPrice = totalPrice * 2  // 非会员价格
        
        // 更新租金显示
        rentPriceLabel.text = "¥\(Int(totalPrice))"
        
        // 设置带删除线的原价
        let originalPriceString = "¥\(Int(nonMemberPrice))"
        let attributes: [NSAttributedString.Key: Any] = [
            .strikethroughStyle: NSUnderlineStyle.single.rawValue,
            .strikethroughColor: UIColor.systemGray3,
            .foregroundColor: UIColor.systemGray3
        ]
        originalPriceLabel.attributedText = NSAttributedString(string: originalPriceString, attributes: attributes)
        
        memberDiscountLabel.text = "会员价优惠权益，租金减免¥\(Int(totalPrice))"
        
        // 更新底部总价显示
        totalPriceLabel.text = "消费：¥\(Int(totalPrice))"
        discountLabel.text = "已优惠¥\(Int(totalPrice))"
    }
    
    // MARK: - Actions
    
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    // MARK: - Helper Methods
    
    private func updateUI() {
        guard let product = product else { return }
        
        // 更新商品标题
        productTitleLabel.text = product.title
        
        // 更新商品图片
        if let image = UIImage(named: product.imageUrl) {
            productImageView.image = image
        } else {
            let config = UIImage.SymbolConfiguration(pointSize: 30)
            productImageView.image = UIImage(systemName: "photo", withConfiguration: config)
            productImageView.tintColor = .systemGray4
        }
        
        // 更新价格信息
        priceLabel.text = "¥\(Int(product.price))/天"
        nonMemberPriceLabel.text = "非会员价:¥\(Int(product.price * 2))/天"
        
        // 更新规格信息
        productSpecLabel.text = "选择：尺码 S"  // 这里可以根据实际选择的规格来设置
        
        // 更新押金显示
        depositAmountLabel.text = "¥\(Int(product.deposit))"
    }
} 