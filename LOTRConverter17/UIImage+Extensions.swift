//
//  UIImage+Extensions.swift
//  LOTRConverter17
//
//  Created by tyaolee on 18/6/2024.
//

import Foundation
import UIKit

extension UIImage {
    /**
        Check if image is PNG
     */
    private func isPng(data: Data) -> Bool {
        let pngHeader: [UInt8] = [0x89, 0x50, 0x4E, 0x47]
        
        var buffer = [UInt8](repeating: 0, count: 4)
        data.copyBytes(to: &buffer, count: 4)
        
        if buffer.starts(with: pngHeader) {
            return true
        } else {
            return false
        }
    }

    /**
        Get UIImage resized by provided size
     */
    func resizeImage(targetSize: CGSize, scale: CGFloat, opaque: Bool = false) -> UIImage? {
        guard let imageData = self.pngData() ?? self.jpegData(compressionQuality: 1.0) else {
            return nil
        }

        let isPng = isPng(data: imageData)

        // Create a UIGraphicsImageRendererFormat with the specified scale and opaque settings
        let rendererFormat = UIGraphicsImageRendererFormat.default()
        rendererFormat.scale = scale
        rendererFormat.opaque = opaque

        // Create a UIGraphicsImageRenderer with the target size and renderer format
        let renderer = UIGraphicsImageRenderer(size: targetSize, format: rendererFormat)

        let newImage = renderer.image { _ in
            draw(in: CGRect(origin: .zero, size: targetSize))
        }

        // Convert the new image to data and return the image
        if isPng {
            // Handle PNG format
            guard let newImageData = newImage.pngData() else {
                return nil
            }
            return UIImage(data: newImageData)
        } else {
            // Handle JPEG format
            guard let newImageData = newImage.jpegData(compressionQuality: scale) else {
                return nil
            }
            return UIImage(data: newImageData)
        }
    }
}
