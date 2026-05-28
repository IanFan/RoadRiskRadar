import UIKit
import GoogleMaps
import RoadRiskCore

final class RoadRiskCheckViewController: UIViewController {

    private let viewModel: RoadRiskCheckViewModel

    private let titleLabel = UILabel()
    private let checkButton = UIButton(type: .system)
    private let riskLevelLabel = UILabel()
    private let nearbyCountLabel = UILabel()
    private let messageLabel = UILabel()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)

    private var mapView: GMSMapView!

    private var accidentMarkers: [GMSMarker] = []
    private var userMarker: GMSMarker?

    init(viewModel: RoadRiskCheckViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        self.viewModel = RoadRiskModuleFactory.makeRoadRiskCheckViewModel()
        super.init(coder: coder)
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        setupUI()
        bindViewModel()

        Task {
            await viewModel.checkNearbyRisk()
        }
    }

    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "道路風險檢查"

        titleLabel.text = "RoadRiskRadar"
        titleLabel.font = .boldSystemFont(ofSize: 24)
        titleLabel.textAlignment = .center

        checkButton.setTitle("檢查附近事故風險", for: .normal)
        checkButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        checkButton.addTarget(
            self,
            action: #selector(checkButtonTapped),
            for: .touchUpInside
        )

        riskLevelLabel.text = "風險等級：-"
        nearbyCountLabel.text = "附近事故數：-"
        messageLabel.text = "尚未檢查"
        messageLabel.numberOfLines = 0

        loadingIndicator.hidesWhenStopped = true

        let infoStack = UIStackView(arrangedSubviews: [
            riskLevelLabel,
            nearbyCountLabel,
            messageLabel
        ])
        infoStack.axis = .vertical
        infoStack.spacing = 8
        infoStack.alignment = .fill

        let topStack = UIStackView(arrangedSubviews: [
            titleLabel,
            checkButton,
            loadingIndicator,
            infoStack
        ])
        topStack.axis = .vertical
        topStack.spacing = 12
        topStack.translatesAutoresizingMaskIntoConstraints = false

        let defaultCamera = GMSCameraPosition.camera(
            withLatitude: 25.0330,
            longitude: 121.5654,
            zoom: 16
        )

        mapView = GMSMapView(frame: .zero, camera: defaultCamera)
        mapView.translatesAutoresizingMaskIntoConstraints = false
        mapView.isMyLocationEnabled = true
        mapView.settings.myLocationButton = true
        mapView.layer.cornerRadius = 16
        mapView.clipsToBounds = true

        view.addSubview(topStack)
        view.addSubview(mapView)

        NSLayoutConstraint.activate([
            topStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            topStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            topStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),

            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            mapView.topAnchor.constraint(equalTo: topStack.bottomAnchor, constant: 16),
            mapView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
    }

    private func bindViewModel() {
        viewModel.onStateChanged = { [weak self] in
            guard let self else { return }

            self.riskLevelLabel.text = "風險等級：\(self.viewModel.riskLevelText)"
            self.nearbyCountLabel.text = "附近事故數：\(self.viewModel.nearbyCountText)"
            self.messageLabel.text = self.viewModel.displayMessage

            self.checkButton.isEnabled = !self.viewModel.isLoading

            if self.viewModel.isLoading {
                self.loadingIndicator.startAnimating()
            } else {
                self.loadingIndicator.stopAnimating()
            }

            self.reloadMapIfPossible()
        }
    }

    private func reloadMapIfPossible() {
        guard let userLocation = viewModel.userLocation else {
            return
        }

        let userCoordinate = CLLocationCoordinate2D(
            latitude: userLocation.coordinate.latitude,
            longitude: userLocation.coordinate.longitude
        )

        moveCamera(to: userCoordinate)
        updateUserMarker(userCoordinate)
        updateAccidentMarkers(viewModel.nearbyAccidents)
    }

    private func moveCamera(to coordinate: CLLocationCoordinate2D) {
        let camera = GMSCameraPosition.camera(
            withTarget: coordinate,
            zoom: 16
        )

        mapView.animate(to: camera)
    }

    private func updateUserMarker(_ coordinate: CLLocationCoordinate2D) {
        if userMarker == nil {
            let marker = GMSMarker()
            marker.title = "我的位置"
            marker.icon = GMSMarker.markerImage(with: .systemBlue)
            marker.map = mapView
            userMarker = marker
        }

        userMarker?.position = coordinate
    }

    private func updateAccidentMarkers(_ accidents: [TrafficAccidentModel]) {
        accidentMarkers.forEach { $0.map = nil }
        accidentMarkers.removeAll()

        for accident in accidents {
            let marker = GMSMarker()
            marker.position = CLLocationCoordinate2D(
                latitude: accident.coordinate.latitude,
                longitude: accident.coordinate.longitude
            )
            marker.title = AccidentSeverityMapStyleFormatter.title(
                for: accident.severity
            )
            marker.snippet = accident.title
            marker.icon = AccidentSeverityMapStyleFormatter.markerIcon(
                for: accident.severity
            )
            marker.map = mapView

            accidentMarkers.append(marker)
        }
    }

    @objc private func checkButtonTapped() {
        Task {
            await viewModel.checkNearbyRisk()
        }
    }
}
