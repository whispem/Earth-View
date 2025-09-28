//
//  EarthTexturedView.swift
//  Earth View
//
//  Created by Emilie on 19/09/2025.
//
import SwiftUI
import SceneKit

struct EarthTexturedView: UIViewRepresentable {
    func makeUIView(context: Context) -> SCNView {
        let sceneView = SCNView()
        let scene = SCNScene()

       
        let earthSphere = SCNSphere(radius: 0.4)
        earthSphere.segmentCount = 96
        earthSphere.firstMaterial?.diffuse.contents = UIImage(named: "earth")
        earthSphere.firstMaterial?.emission.contents = UIImage(named: "earth")
        earthSphere.firstMaterial?.emission.intensity = 0.15
        earthSphere.firstMaterial?.specular.contents = UIColor.white
        earthSphere.firstMaterial?.shininess = 0.2

        let earthNode = SCNNode(geometry: earthSphere)
        scene.rootNode.addChildNode(earthNode)

        
        if let cloudTexture = UIImage(named: "few_clouds_white") {
            let cloudSphere = SCNSphere(radius: 0.405)
            cloudSphere.segmentCount = 48
            cloudSphere.firstMaterial?.diffuse.contents = cloudTexture
            cloudSphere.firstMaterial?.lightingModel = .constant
            cloudSphere.firstMaterial?.transparency = 1.0
            cloudSphere.firstMaterial?.isDoubleSided = true

            let cloudNode = SCNNode(geometry: cloudSphere)
            earthNode.addChildNode(cloudNode)

            
            let cloudRotation = CABasicAnimation(keyPath: "rotation")
            cloudRotation.fromValue = SCNVector4(0, 1, 0, 0)
            cloudRotation.toValue = SCNVector4(0, 1, 0, Float.pi * 2)
            cloudRotation.duration = 18
            cloudRotation.repeatCount = .infinity
            cloudNode.addAnimation(cloudRotation, forKey: "cloudRotation")
        }

       
        let light = SCNLight()
        light.type = .omni
        light.intensity = 1200
        let lightNode = SCNNode()
        lightNode.light = light
        lightNode.position = SCNVector3(x: 2, y: 2, z: 3)
        scene.rootNode.addChildNode(lightNode)

        let ambientLight = SCNLight()
        ambientLight.type = .ambient
        ambientLight.color = UIColor(white: 0.35, alpha: 1.0)
        let ambientNode = SCNNode()
        ambientNode.light = ambientLight
        scene.rootNode.addChildNode(ambientNode)

        let cameraNode = SCNNode()
        cameraNode.camera = SCNCamera()
        cameraNode.position = SCNVector3(x: 0, y: 0, z: 2.2)
        scene.rootNode.addChildNode(cameraNode)

        let rotation = CABasicAnimation(keyPath: "rotation")
        rotation.fromValue = SCNVector4(0, 1, 0, 0)
        rotation.toValue = SCNVector4(0, 1, 0, Float.pi * 2)
        rotation.duration = 20
        rotation.repeatCount = .infinity
        earthNode.addAnimation(rotation, forKey: "earthRotation")

        sceneView.scene = scene
        sceneView.backgroundColor = .black
        sceneView.allowsCameraControl = false

        return sceneView
    }

    func updateUIView(_ uiView: SCNView, context: Context) {}
}
