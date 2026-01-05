import UIKit

class CustomPageControl: UIView {
    private var lineViews: [UIView] = []
    private var currentPage: Int = 0
    private var numberOfPages: Int = 0
    
    private let lineWidth: CGFloat = 16
    private let lineHeight: CGFloat = 2
    private let spacing: CGFloat = 4
    
    init(numberOfPages: Int) {
        super.init(frame: .zero)
        self.numberOfPages = numberOfPages
        setupLines()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupLines() {
        // 移除现有的线条
        lineViews.forEach { $0.removeFromSuperview() }
        lineViews.removeAll()
        
        // 创建新的线条
        for i in 0..<numberOfPages {
            let lineView = UIView()
            lineView.backgroundColor = .white
            lineView.layer.cornerRadius = lineHeight / 2
            lineView.alpha = i == currentPage ? 1.0 : 0.5
            lineView.translatesAutoresizingMaskIntoConstraints = false
            addSubview(lineView)
            lineViews.append(lineView)
            
            // 设置初始宽度
            let width = i == currentPage ? lineWidth : lineHeight
            
            NSLayoutConstraint.activate([
                lineView.centerYAnchor.constraint(equalTo: centerYAnchor),
                lineView.heightAnchor.constraint(equalToConstant: lineHeight)
            ])
            
            // 存储宽度约束以便后续更新
            let widthConstraint = lineView.widthAnchor.constraint(equalToConstant: width)
            widthConstraint.isActive = true
            lineView.tag = Int(width) // 用tag存储原始宽度
        }
        
        // 设置水平布局
        for i in 0..<lineViews.count {
            if i == 0 {
                lineViews[i].leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
            } else {
                lineViews[i].leadingAnchor.constraint(equalTo: lineViews[i-1].trailingAnchor, constant: spacing).isActive = true
            }
        }
        lineViews.last?.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
    }
    
    func setCurrentPage(_ page: Int) {
        guard page != currentPage && page < numberOfPages else { return }
        
        // 更新前一个选中的线条
        let previousLine = lineViews[currentPage]
        
        // 更新新选中的线条
        let currentLine = lineViews[page]
        
        // 执行动画
        UIView.animate(withDuration: 0.25) {
            // 缩小之前选中的线条
            previousLine.transform = .identity
            previousLine.alpha = 0.5
            previousLine.constraints.forEach { constraint in
                if constraint.firstAttribute == .width {
                    constraint.constant = self.lineHeight
                }
            }
            
            // 放大新选中的线条
            currentLine.alpha = 1.0
            currentLine.constraints.forEach { constraint in
                if constraint.firstAttribute == .width {
                    constraint.constant = self.lineWidth
                }
            }
            
            self.layoutIfNeeded()
        }
        
        currentPage = page
    }
} 