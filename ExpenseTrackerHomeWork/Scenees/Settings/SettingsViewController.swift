//
//  Untitled.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class SettingsViewController: UIViewController {
    
    var onLogoutTapped: (() -> Void)?
    private let keychain = Keychainwrapper()
    
    private let avatarImage: UIImageView = {
        let image = UIImageView()
        image.image = UIImage(systemName: "circle.fill")
        image.contentMode = .scaleAspectFit
        image.tintColor = .systemBlue
        image.layer.cornerRadius = 24
        return image
    }()
    
    private let userNamelabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 18)
        return lbl
    }()
    
    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.spacing = 8
        sv.alignment = .center
        return sv
    }()
    
    private let avatarLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 32,weight: .semibold)
        lbl.textColor = .white
        return lbl
    }()
    
    
    private let themelabel: UILabel = {
        let lbl = UILabel()
        lbl.text = "Dark Mode"
        lbl.font = .systemFont(ofSize: 18)
        return lbl
    }()
    
    private lazy var themeSwitch: UISwitch = {
        let sw = UISwitch()
        sw.addTarget(self, action: #selector(onThemeChanged), for: .valueChanged)
        return sw
    }()
    
    private lazy var logoutButton: UIButton = {
        let button = UIButton()
        button.setTitle("Logout", for: .normal)
        button.tintColor = .white
        button.backgroundColor = .systemRed
        button.layer.cornerRadius = 12
        button.addTarget(
            self,
            action: #selector(onTappedLogoutButton),
            for: .touchUpInside
        )
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Settings"
        view.backgroundColor = .systemBackground
        setupUI()
    }
    
    private func setupUI() {
        addSubviews()
        addConstraints()
        loadSetting()
        configure()
    }
    
    private func addSubviews() {
        view.addSubview(stackView)
        
        stackView.addArrangedSubview(avatarImage)
        stackView.addArrangedSubview(userNamelabel)

        avatarImage.addSubview(avatarLabel)
        view.addSubview(themelabel)
        view.addSubview(themeSwitch)
        view.addSubview(logoutButton)
    }
    private func configure() {
        do {
            let username = try keychain.readUserInfo()
            userNamelabel.text = username?.username
            avatarLabel.text = username?.username.prefix(1).uppercased()
        } catch {
            userNamelabel.text = "Adim"
            avatarLabel.text = "A"
        }
       
    }
    private func addConstraints() {
        stackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(32)
            make.centerX.equalToSuperview()
        }
        avatarLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        avatarImage.snp.makeConstraints { make in
            make.size.equalTo(48)
        }
        
        themelabel.snp.makeConstraints { make in
            make.top.equalTo(avatarImage.snp.bottom).offset(24)
            make.leading.equalToSuperview().offset(16)
            
        }
        themeSwitch.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalTo(themelabel)
            
        }
        
        logoutButton.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.height.equalTo(50)
            
        }
    }
    private func loadSetting() {
        themeSwitch.isOn = PreferencesMenager.shared.isDarkModeEnabled
    }
    
    @objc private func onThemeChanged() {
        PreferencesMenager.shared.isDarkModeEnabled = themeSwitch.isOn
        view.window?.overrideUserInterfaceStyle  = themeSwitch.isOn ? .dark : .light
        
    }
    
    @objc private func onTappedLogoutButton() {
        onLogoutTapped?()
    }
}


