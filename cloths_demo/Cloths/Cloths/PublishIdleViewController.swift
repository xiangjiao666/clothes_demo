import UIKit

class PublishIdleViewController: UIViewController {
    
    // 出售/出租选择视图
    private let saleTypeView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        return view
    }()
    
    private let saleTypeLabel: UILabel = {
        let label = UILabel()
        label.text = "请选择出让方式*"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .black
        return label
    }()
    
    // 出售选择按钮
    private let saleButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(systemName: "circle"), for: .normal)
        button.setImage(UIImage(systemName: "circle.fill"), for: .selected)
        button.setTitle(" 出售", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.tintColor = .systemGray3
        return button
    }()
    
    // 出租选择按钮
    private let rentButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(UIImage(systemName: "circle"), for: .normal)
        button.setImage(UIImage(systemName: "circle.fill"), for: .selected)
        button.setTitle(" 出租", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.tintColor = .systemGray3
        return button
    }()
    
    // 标题输入框
    private let titleTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "物品标题,50字以内"
        textField.font = .systemFont(ofSize: 14)
        textField.backgroundColor = .white
        textField.layer.cornerRadius = 8
        return textField
    }()
    
    // 描述输入框
    private let descriptionTextView: UITextView = {
        let textView = UITextView()
        textView.text = "描述物品的细节信息,如商标/物品成色/适用身材等信息"
        textView.font = .systemFont(ofSize: 14)
        textView.textColor = .systemGray
        textView.backgroundColor = .white
        textView.layer.cornerRadius = 8
        return textView
    }()
    
    // 添加图片按钮
    private let addImageButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .white
        button.layer.cornerRadius = 8
        button.setTitle("+添加首图", for: .normal)
        button.setTitleColor(.systemGray, for: .normal)
        return button
    }()
    
    // 价格输入框
    private let priceTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "输入出售价格"
        textField.font = .systemFont(ofSize: 14)
        textField.backgroundColor = .white
        textField.layer.cornerRadius = 8
        return textField
    }()
    
    // 原价输入框
    private let originalPriceTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "输入原价(选填)"
        textField.font = .systemFont(ofSize: 14)
        textField.backgroundColor = .white
        textField.layer.cornerRadius = 8
        return textField
    }()
    
    // 分类选择按钮
    private let categoryButton: UIButton = {
        let button = UIButton(configuration: .plain())
        var config = UIButton.Configuration.plain()
        config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 0)
        config.title = "选择主分类"
        config.baseForegroundColor = .black
        button.configuration = config
        button.backgroundColor = .white
        button.layer.cornerRadius = 8
        return button
    }()
    
    private let subCategoryButton: UIButton = {
        let button = UIButton(configuration: .plain())
        var config = UIButton.Configuration.plain()
        config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 0)
        config.title = "选择二级分类"
        config.baseForegroundColor = .black
        button.configuration = config
        button.backgroundColor = .white
        button.layer.cornerRadius = 8
        return button
    }()
    
    // 商品状态按钮
    private let conditionButton: UIButton = {
        let button = UIButton(configuration: .plain())
        var config = UIButton.Configuration.plain()
        config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 0)
        config.title = "全新"
        config.baseForegroundColor = .black
        button.configuration = config
        button.backgroundColor = .white
        button.layer.cornerRadius = 8
        return button
    }()
    
    // 尺码选择按钮
    private let sizeButton: UIButton = {
        let button = UIButton(configuration: .plain())
        var config = UIButton.Configuration.plain()
        config.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 0)
        config.title = "选择尺码/规格"
        config.baseForegroundColor = .black
        button.configuration = config
        button.backgroundColor = .white
        button.layer.cornerRadius = 8
        return button
    }()
    
    // 底部按钮容器
    private let bottomButtonsContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    // 发布按钮
    private let publishButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("发布", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 浅蓝色
        button.layer.cornerRadius = 22
        return button
    }()
    
    // 保存草稿按钮
    private let draftButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("保存草稿", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)  // 浅蓝色
        button.layer.cornerRadius = 22
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupActions()
        descriptionTextView.delegate = self
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGray6
        title = "发布闲置"
        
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
        [saleTypeView, titleTextField, descriptionTextView, addImageButton,
         priceTextField, originalPriceTextField, categoryButton, subCategoryButton,
         conditionButton, sizeButton, bottomButtonsContainer].forEach { view.addSubview($0) }
        
        saleTypeView.addSubview(saleTypeLabel)
        saleTypeView.addSubview(saleButton)
        saleTypeView.addSubview(rentButton)
        
        bottomButtonsContainer.addSubview(publishButton)
        bottomButtonsContainer.addSubview(draftButton)
    }
    
    private func setupConstraints() {
        // 设置所有视图的自动布局约束
        [saleTypeView, saleTypeLabel, saleButton, rentButton, titleTextField,
         descriptionTextView, addImageButton, priceTextField, originalPriceTextField,
         categoryButton, subCategoryButton, conditionButton, sizeButton,
         bottomButtonsContainer, publishButton, draftButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 出售类型视图约束
            saleTypeView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            saleTypeView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            saleTypeView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            saleTypeView.heightAnchor.constraint(equalToConstant: 80),
            
            saleTypeLabel.topAnchor.constraint(equalTo: saleTypeView.topAnchor, constant: 16),
            saleTypeLabel.leadingAnchor.constraint(equalTo: saleTypeView.leadingAnchor, constant: 16),
            
            saleButton.topAnchor.constraint(equalTo: saleTypeLabel.bottomAnchor, constant: 12),
            saleButton.leadingAnchor.constraint(equalTo: saleTypeView.leadingAnchor, constant: 16),
            
            rentButton.centerYAnchor.constraint(equalTo: saleButton.centerYAnchor),
            rentButton.leadingAnchor.constraint(equalTo: saleButton.trailingAnchor, constant: 40),
            
            // 标题输入框约束
            titleTextField.topAnchor.constraint(equalTo: saleTypeView.bottomAnchor, constant: 16),
            titleTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            titleTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // 描述输入框约束
            descriptionTextView.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: 16),
            descriptionTextView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            descriptionTextView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            descriptionTextView.heightAnchor.constraint(equalToConstant: 120),
            
            // 添加图片按钮约束
            addImageButton.topAnchor.constraint(equalTo: descriptionTextView.bottomAnchor, constant: 16),
            addImageButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            addImageButton.widthAnchor.constraint(equalToConstant: 100),
            addImageButton.heightAnchor.constraint(equalToConstant: 100),
            
            // 价格输入框约束
            priceTextField.topAnchor.constraint(equalTo: addImageButton.bottomAnchor, constant: 16),
            priceTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            priceTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            priceTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // 原价输入框约束
            originalPriceTextField.topAnchor.constraint(equalTo: priceTextField.bottomAnchor, constant: 16),
            originalPriceTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            originalPriceTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            originalPriceTextField.heightAnchor.constraint(equalToConstant: 44),
            
            // 分类选择按钮约束
            categoryButton.topAnchor.constraint(equalTo: originalPriceTextField.bottomAnchor, constant: 16),
            categoryButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            categoryButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            categoryButton.heightAnchor.constraint(equalToConstant: 44),
            
            subCategoryButton.topAnchor.constraint(equalTo: categoryButton.bottomAnchor, constant: 16),
            subCategoryButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            subCategoryButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            subCategoryButton.heightAnchor.constraint(equalToConstant: 44),
            
            // 商品状态按钮约束
            conditionButton.topAnchor.constraint(equalTo: subCategoryButton.bottomAnchor, constant: 16),
            conditionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            conditionButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            conditionButton.heightAnchor.constraint(equalToConstant: 44),
            
            // 尺码选择按钮约束
            sizeButton.topAnchor.constraint(equalTo: conditionButton.bottomAnchor, constant: 16),
            sizeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            sizeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            sizeButton.heightAnchor.constraint(equalToConstant: 44),
            
            // 底部按钮容器约束
            bottomButtonsContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomButtonsContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomButtonsContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bottomButtonsContainer.heightAnchor.constraint(equalToConstant: 80),
            
            // 发布按钮约束
            publishButton.centerYAnchor.constraint(equalTo: bottomButtonsContainer.centerYAnchor),
            publishButton.trailingAnchor.constraint(equalTo: bottomButtonsContainer.centerXAnchor, constant: -8),
            publishButton.widthAnchor.constraint(equalToConstant: 120),
            publishButton.heightAnchor.constraint(equalToConstant: 44),
            
            // 保存草稿按钮约束
            draftButton.centerYAnchor.constraint(equalTo: bottomButtonsContainer.centerYAnchor),
            draftButton.leadingAnchor.constraint(equalTo: bottomButtonsContainer.centerXAnchor, constant: 8),
            draftButton.widthAnchor.constraint(equalToConstant: 120),
            draftButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    private func setupActions() {
        saleButton.addTarget(self, action: #selector(saleTypeButtonTapped(_:)), for: .touchUpInside)
        rentButton.addTarget(self, action: #selector(saleTypeButtonTapped(_:)), for: .touchUpInside)
    }
    
    @objc private func backButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func saleTypeButtonTapped(_ sender: UIButton) {
        saleButton.isSelected = (sender == saleButton)
        rentButton.isSelected = (sender == rentButton)
        
        if sender.isSelected {
            sender.tintColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)
        } else {
            sender.tintColor = .systemGray3
        }
    }
}

extension PublishIdleViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == .systemGray {
            textView.text = nil
            textView.textColor = .black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "描述物品的细节信息,如商标/物品成色/适用身材等信息"
            textView.textColor = .systemGray
        }
    }
} 