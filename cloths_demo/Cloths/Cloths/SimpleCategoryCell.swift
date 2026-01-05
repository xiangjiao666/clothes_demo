import UIKit

public class SimpleCategoryCell: UICollectionViewCell {
    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.backgroundColor = .systemGray6
        return iv
    }()
    
    private let circleContainer: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.backgroundColor = .white
        return view
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textAlignment = .center
        label.textColor = .black
        return label
    }()
    
    public override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.addSubview(circleContainer)
        circleContainer.addSubview(imageView)
        contentView.addSubview(titleLabel)
        
        circleContainer.translatesAutoresizingMaskIntoConstraints = false
        imageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            circleContainer.topAnchor.constraint(equalTo: contentView.topAnchor),
            circleContainer.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            circleContainer.widthAnchor.constraint(equalToConstant: 60),
            circleContainer.heightAnchor.constraint(equalToConstant: 60),
            
            imageView.topAnchor.constraint(equalTo: circleContainer.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: circleContainer.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: circleContainer.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: circleContainer.bottomAnchor),
            
            titleLabel.topAnchor.constraint(equalTo: circleContainer.bottomAnchor, constant: 8),
            titleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
    }
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        circleContainer.layer.cornerRadius = 30
        imageView.layer.cornerRadius = 30
    }
    
    public func configure(title: String, imageName: String) {
        titleLabel.text = title
        imageView.image = UIImage(named: imageName)
    }
} 