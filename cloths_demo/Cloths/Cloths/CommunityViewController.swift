import UIKit

// 定义帖子数据结构
struct Post {
    let userAvatar: String  // 用户头像图片名
    let userName: String    // 用户名
    let postDate: String    // 发布日期
    let content: String     // 帖子内容
    let image: String       // 修改为单张图片
    let likes: Int         // 点赞数
    let comments: Int      // 评论数
    let product: Models.Product   // 关联商品
}

class CommunityViewController: UIViewController {
    
    // 添加帖子数据数组
    private let posts: [Post] = [
        Post(
            userAvatar: "avatar1",
            userName: "李喵娘",
            postDate: "2024.11.14",
            content: "暮暮春三月 江南草长 杂花生树 群莺乱飞\n\n公园的樱花和郁金香都开了，整体色调很搭。面料是亮晶晶的，自带反光板效果，显白，身材友好；图里有精细刺绣花纹的，白狐狸各种形态；赶紧入！是花都可以搭配！1-5月了不同滤镜，图6是本色",
            image: "post_image1",
            likes: 999,
            comments: 66,
            product: Models.Product(
                id: "1",
                title: "Crying圣诞红mini波士顿包·圣诞红",
                price: 58,
                imageUrl: "bag1"
            )
        ),
        Post(
            userAvatar: "avatar2",
            userName: "奶茶妹",
            postDate: "2024.11.13",
            content: "这件抹胸裙真的太适合约会了！面料垂坠感一级棒，穿上特别显瘦。配上高跟鞋出门回头率百分百，男朋友说我穿这个美爆了！强推这件～",
            image: "post_image4",
            likes: 788,
            comments: 45,
            product: Models.Product(
                id: "2",
                title: "「LA」珍妮の圣诞夜宴·原创大蝴蝶结抹胸",
                price: 88,
                imageUrl: "dress1"
            )
        ),
        Post(
            userAvatar: "avatar3",
            userName: "时尚达人Lucy",
            postDate: "2024.11.12",
            content: "这件大衣真的太有质感了！粉色围巾领设计温柔又优雅，搭配复古剪裁，像是从温莎古堡走出的公主，特别适合秋冬凹造型～",
            image: "post_image6",
            likes: 656,
            comments: 42,
            product: Models.Product(
                id: "3",
                title: "梁子「温莎古堡」粉色围巾领复古大衣",
                price: 98,
                imageUrl: "coat1"
            )
        ),
        Post(
            userAvatar: "avatar4",
            userName: "甜圈",
            postDate: "2024.11.11",
            content: "这条包臀裙简直是圣诞氛围感拉满！红色热情又亮眼，剪裁贴合身材，轻松穿出节日派对的主角气质，搭配高跟鞋就是满分出街look！",
            image: "post_image9",
            likes: 544,
            comments: 38,
            product: Models.Product(
                id: "4",
                title: "麋鹿小姐｜圣诞红色包臀裙",
                price: 148,
                imageUrl: "dress2"
            )
        ),
        Post(
            userAvatar: "avatar5",
            userName: "橘子酱",
            postDate: "2024.11.10",
            content: "周末去逛街，这个包包太好搭了！容量刚刚好，手机钱包化妆包都能装下。肩带可以调节长短，背着特别舒服，关键是百搭！",
            image: "post_image11",
            likes: 433,
            comments: 29,
            product: Models.Product(
                id: "5",
                title: "YSL SOLFERINO 中号包",
                price: 88,
                imageUrl: "bag2"
            )
        ),
        Post(
            userAvatar: "avatar6",
            userName: "蓝莓派",
            postDate: "2024.11.09",
            content: "分享一条仙女裙！参加闺蜜婚礼穿这个当伴娘，新娘都说要抢镜了哈哈～面料是纺的，飘飘欲仙，而且这个裸粉色显白又温柔。",
            image: "post_image14",
            likes: 322,
            comments: 25,
            product: Models.Product(
                id: "6",
                title: "Zimmermann 蕾丝雪纺连衣裙",
                price: 158,
                imageUrl: "dress3"
            )
        ),
        Post(
            userAvatar: "avatar7",
            userName: "抹茶拿铁",
            postDate: "2024.11.08",
            content: "今天去看展，这身搭配超适合！阔腿裤的版型特别好，显腿长，配上这件真丝衬衫，气质满分。拍照超上镜，收到好多赞～",
            image: "post_image16",
            likes: 266,
            comments: 22,
            product: Models.Product(
                id: "7",
                title: "Toteme 羊毛阔腿裤",
                price: 78,
                imageUrl: "pants1"
            )
        ),
        Post(
            userAvatar: "avatar8",
            userName: "薄荷糖",
            postDate: "2024.11.07",
            content: "这件大衣真的是今年最满意的一次租衣体验！羊绒面料超级柔软，穿上特别温暖。版型很挺括，不会显臃肿，搭配什么都很好看。",
            image: "post_image19",
            likes: 211,
            comments: 18,
            product: Models.Product(
                id: "8",
                title: "Max Mara 羊绒大衣",
                price: 198,
                imageUrl: "coat2"
            )
        ),
        Post(
            userAvatar: "avatar9",
            userName: "棉花糖",
            postDate: "2024.11.06",
            content: "重要场合必备！这套西装太显气场了，肩线完美，面料有质感，穿上特别有自信。参加重要会议穿这个，效果特别好！",
            image: "post_image21",
            likes: 188,
            comments: 15,
            product: Models.Product(
                id: "9",
                title: "Theory 职业西装套装",
                price: 168,
                imageUrl: "suit1"
            )
        ),
        Post(
            userAvatar: "avatar10",
            userName: "柠檬茶",
            postDate: "2024.11.05",
            content: "周末约会穿搭分享！这条百褶裙太适合约会了，版型显瘦，长度也很合适。配上这件针织衫，甜美又不失气质，男朋友超喜欢～",
            image: "post_image24",
            likes: 144,
            comments: 12,
            product: Models.Product(
                id: "10",
                title: "Self-Portrait 百褶裙",
                price: 88,
                imageUrl: "skirt1"
            )
        )
    ]
    
    // 添加 CollectionView
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 16
        layout.minimumInteritemSpacing = 0
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .systemGray6
        cv.contentInset = UIEdgeInsets(top: 16, left: 0, bottom: 16, right: 0)
        cv.register(PostCell.self, forCellWithReuseIdentifier: "PostCell")
        return cv
    }()
    
    // 添加显示评论表单的方法
    private func showCommentSheet() {
        let commentVC = CommentViewController()
        if let sheet = commentVC.sheetPresentationController {
            sheet.detents = [.medium()]
            sheet.prefersGrabberVisible = true
        }
        present(commentVC, animated: true)
    }
    
    // 添加显示商品详情的方法
    private func showProductDetail(product: Models.Product) {
        let detailVC = ProductDetailViewController()
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.product = product
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "UIC Community"
        
        // 添加 collectionView
        view.addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        // 设置代理和数据源
        collectionView.delegate = self
        collectionView.dataSource = self
        
        // 设置约束
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

// 帖子单元格
class PostCell: UICollectionViewCell {
    // 用户头像
    private let userAvatarImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 20
        iv.backgroundColor = .systemGray5
        return iv
    }()
    
    // 用户名
    private let userNameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        return label
    }()
    
    // 发布日期
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // 帖子内容
    private let contentLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.numberOfLines = 0
        return label
    }()
    
    // 商品信息容器
    private let productContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 8
        return view
    }()
    
    // 商品图片
    private let productImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 4
        iv.backgroundColor = .systemGray5
        return iv
    }()
    
    // 商品标题
    private let productTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.numberOfLines = 2
        return label
    }()
    
    // 商品价格
    private let productPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemRed
        return label
    }()
    
    // 点赞按钮
    private let likeButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 22, weight: .regular)  // 增大图标尺寸
        button.setImage(UIImage(systemName: "heart", withConfiguration: config), for: .normal)
        button.tintColor = .systemGray
        button.contentMode = .center  // 确保图标居中
        button.widthAnchor.constraint(equalToConstant: 44).isActive = true  // 设置固定宽度
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true  // 设置固定高度
        return button
    }()
    
    // 点赞数
    private let likeCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // 评论按钮
    private let commentButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 22, weight: .regular)  // 增大图标尺寸
        button.setImage(UIImage(systemName: "bubble.right", withConfiguration: config), for: .normal)
        button.tintColor = .systemGray
        button.contentMode = .center  // 确保图标居中
        button.widthAnchor.constraint(equalToConstant: 44).isActive = true  // 设置固定宽度
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true  // 设置固定高度
        return button
    }()
    
    // 评论数
    private let commentCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .systemGray
        return label
    }()
    
    // 回调闭包
    var onLikeTapped: (() -> Void)?
    var onCommentTapped: (() -> Void)?
    var onProductTapped: (() -> Void)?
    
    // 添加图片集合视图
    private let imagesCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.showsHorizontalScrollIndicator = false
        cv.register(PostImageCell.self, forCellWithReuseIdentifier: "PostImageCell")
        return cv
    }()
    
    // 图片数组
    private var images: [String] = []
    
    private let postImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 4
        iv.backgroundColor = .systemGray6
        return iv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupActions()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 8
        
        // 添加子视图到 contentView
        contentView.addSubview(userAvatarImageView)
        contentView.addSubview(userNameLabel)
        contentView.addSubview(dateLabel)
        contentView.addSubview(contentLabel)
        contentView.addSubview(postImageView)  // 添加图片视图
        contentView.addSubview(productContainer)
        contentView.addSubview(likeButton)
        contentView.addSubview(likeCountLabel)
        contentView.addSubview(commentButton)
        contentView.addSubview(commentCountLabel)
        
        // 添加商品容器的子视图
        productContainer.addSubview(productImageView)
        productContainer.addSubview(productTitleLabel)
        productContainer.addSubview(productPriceLabel)
        
        // 设置约束
        [userAvatarImageView, userNameLabel, dateLabel, contentLabel, postImageView,
         productContainer, productImageView, productTitleLabel, productPriceLabel,
         likeButton, likeCountLabel, commentButton, commentCountLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            // 用户头像约束
            userAvatarImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            userAvatarImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            userAvatarImageView.widthAnchor.constraint(equalToConstant: 40),
            userAvatarImageView.heightAnchor.constraint(equalToConstant: 40),
            
            // 用户名约束
            userNameLabel.topAnchor.constraint(equalTo: userAvatarImageView.topAnchor),
            userNameLabel.leadingAnchor.constraint(equalTo: userAvatarImageView.trailingAnchor, constant: 12),
            
            // 日期约束
            dateLabel.bottomAnchor.constraint(equalTo: userAvatarImageView.bottomAnchor),
            dateLabel.leadingAnchor.constraint(equalTo: userAvatarImageView.trailingAnchor, constant: 12),
            
            // 内容约束
            contentLabel.topAnchor.constraint(equalTo: userAvatarImageView.bottomAnchor, constant: 12),
            contentLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            contentLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            // 图片约束
            postImageView.topAnchor.constraint(equalTo: contentLabel.bottomAnchor, constant: 12),
            postImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            postImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            postImageView.heightAnchor.constraint(equalTo: postImageView.widthAnchor, multiplier: 0.75),
            
            // 商品容器约束
            productContainer.topAnchor.constraint(equalTo: postImageView.bottomAnchor, constant: 12),
            productContainer.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            productContainer.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            productContainer.heightAnchor.constraint(equalToConstant: 80),
            
            // 商品图片约束
            productImageView.leadingAnchor.constraint(equalTo: productContainer.leadingAnchor, constant: 8),
            productImageView.centerYAnchor.constraint(equalTo: productContainer.centerYAnchor),
            productImageView.widthAnchor.constraint(equalToConstant: 64),
            productImageView.heightAnchor.constraint(equalToConstant: 64),
            
            // 商品标题约束
            productTitleLabel.topAnchor.constraint(equalTo: productImageView.topAnchor, constant: 4),
            productTitleLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            productTitleLabel.trailingAnchor.constraint(equalTo: productContainer.trailingAnchor, constant: -8),
            
            // 商品价格约束
            productPriceLabel.bottomAnchor.constraint(equalTo: productImageView.bottomAnchor, constant: -4),
            productPriceLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            
            // 底部操作栏约束
            likeButton.topAnchor.constraint(equalTo: productContainer.bottomAnchor, constant: 12),
            likeButton.trailingAnchor.constraint(equalTo: likeCountLabel.leadingAnchor, constant: -4),
            likeButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            // 点赞数约束
            likeCountLabel.centerYAnchor.constraint(equalTo: likeButton.centerYAnchor),
            likeCountLabel.trailingAnchor.constraint(equalTo: commentButton.leadingAnchor, constant: -16),
            
            // 评论按钮约束
            commentButton.centerYAnchor.constraint(equalTo: likeButton.centerYAnchor),
            commentButton.trailingAnchor.constraint(equalTo: commentCountLabel.leadingAnchor, constant: -4),
            
            // 评论数约束
            commentCountLabel.centerYAnchor.constraint(equalTo: likeButton.centerYAnchor),
            commentCountLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupActions() {
        likeButton.addTarget(self, action: #selector(likeTapped), for: .touchUpInside)
        commentButton.addTarget(self, action: #selector(commentTapped), for: .touchUpInside)
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(productTapped))
        productContainer.addGestureRecognizer(tapGesture)
        productContainer.isUserInteractionEnabled = true
    }
    
    @objc private func likeTapped() {
        onLikeTapped?()
    }
    
    @objc private func commentTapped() {
        onCommentTapped?()
    }
    
    @objc private func productTapped() {
        onProductTapped?()
    }
    
    func configure(with post: Post) {
        userNameLabel.text = post.userName
        dateLabel.text = post.postDate
        contentLabel.text = post.content
        productTitleLabel.text = post.product.title
        productPriceLabel.text = "¥\(Int(post.product.price))/天"
        likeCountLabel.text = "\(post.likes)"
        commentCountLabel.text = "\(post.comments)"
        
        // 设置用户头像
        userAvatarImageView.image = UIImage(named: post.userAvatar)
        
        // 设置评论图片
        postImageView.image = UIImage(named: post.image)
        
        // 设置商品图片
        productImageView.image = UIImage(named: post.product.imageUrl)
        
        // 设置商品容器的背景色和圆角
        productContainer.backgroundColor = .systemGray6
        productContainer.layer.cornerRadius = 8
    }
}

// 评论视图控制器
class CommentViewController: UIViewController {
    private let commentField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "说点什么..."
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .systemGray6
        return textField
    }()
    
    private let sendButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("发送", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(red: 92/255, green: 173/255, blue: 255/255, alpha: 1.0)
        button.layer.cornerRadius = 4
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubview(commentField)
        view.addSubview(sendButton)
        
        commentField.translatesAutoresizingMaskIntoConstraints = false
        sendButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            commentField.topAnchor.constraint(equalTo: view.topAnchor, constant: 16),
            commentField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            commentField.trailingAnchor.constraint(equalTo: sendButton.leadingAnchor, constant: -8),
            commentField.heightAnchor.constraint(equalToConstant: 40),
            
            sendButton.centerYAnchor.constraint(equalTo: commentField.centerYAnchor),
            sendButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            sendButton.widthAnchor.constraint(equalToConstant: 60),
            sendButton.heightAnchor.constraint(equalToConstant: 36)
        ])
        
        sendButton.addTarget(self, action: #selector(sendButtonTapped), for: .touchUpInside)
    }
    
    @objc private func sendButtonTapped() {
        // 处理发送评论
        dismiss(animated: true)
    }
}

// MARK: - UICollectionViewDataSource
extension CommunityViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return posts.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PostCell", for: indexPath) as? PostCell else {
            return UICollectionViewCell()
        }
        
        let post = posts[indexPath.item]
        cell.configure(with: post)
        
        // 设置点赞回调
        cell.onLikeTapped = { [weak self] in
            print("点赞了帖子: \(post.userName)的内容")
        }
        
        // 设置评论回调
        cell.onCommentTapped = { [weak self] in
            self?.showCommentSheet()
        }
        
        // 设置商品点击回调
        cell.onProductTapped = { [weak self] in
            self?.showProductDetail(product: post.product)
        }
        
        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension CommunityViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.bounds.width - 32
        let post = posts[indexPath.item]
        
        // 计算内容文本高度
        let contentWidth = width - 32
        let contentHeight = post.content.height(withConstrainedWidth: contentWidth, font: .systemFont(ofSize: 14))
        
        // 计算图片高度
        let imageHeight = (width - 32) * 0.75  // 4:3 比例
        
        // 固定高度部分 - 增加底部操作栏高度
        let fixedHeight: CGFloat = 16 + // 顶部边距
                                  40 + // 头像高度
                                  12 + // 头像到内容间距
                                  contentHeight + // 内容高度
                                  12 + // 内容到图片间距
                                  imageHeight + // 图片高度
                                  12 + // 图片到商品容器间距
                                  80 + // 商品容器高度
                                  16 + // 底部操作栏到商品容器间距
                                  60 + // 底部操作栏高度（增加）
                                  20   // 底部距（增加）
        
        return CGSize(width: width, height: fixedHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
    }
}

// MARK: - UICollectionViewDelegate
extension CommunityViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // 处理帖子点击事件
    }
}

// 添加 String 扩展来计算文本高度
extension String {
    func height(withConstrainedWidth width: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = self.boundingRect(with: constraintRect,
                                          options: .usesLineFragmentOrigin,
                                          attributes: [.font: font],
                                          context: nil)
        return ceil(boundingBox.height)
    }
}

// 添加图片单元格
class PostImageCell: UICollectionViewCell {
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.backgroundColor = .systemGray6
        iv.layer.cornerRadius = 0
        return iv
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.addSubview(imageView)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    func configure(with imageName: String) {
        // 设置占位图片
        imageView.backgroundColor = .systemGray6
        let config = UIImage.SymbolConfiguration(pointSize: 60, weight: .light)  // 增大图标尺寸
        imageView.image = UIImage(systemName: "photo", withConfiguration: config)
        imageView.tintColor = .systemGray4
        imageView.contentMode = .center
    }
}

// 修改 PostCell 中的图片集合视图代理方法
extension PostCell: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // 限制最多显示4张图片
        return min(images.count, 4)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PostImageCell", for: indexPath) as! PostImageCell
        cell.configure(with: images[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        // 使用整个宽度作为图片宽度
        let width = collectionView.bounds.width
        // 保持 4:3 的宽高比
        let height = width * 0.75
        return CGSize(width: width, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0  // 移除行间距
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0  // 移除列间距
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .zero  // 移除内边距
    }
} 