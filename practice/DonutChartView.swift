
import UIKit

class DonutChartView: UIView {

    struct Segment {
        let value: CGFloat
        let color: UIColor
    }

    var segments: [Segment] = [] {
        didSet {
            setNeedsDisplay()
        }
    }

    var totalText: String = "₹0" {
        didSet {
            setNeedsDisplay()
        }
    }

    override func draw(_ rect: CGRect) {
        super.draw(rect)

        guard let context = UIGraphicsGetCurrentContext()
        else { return }

        let center = CGPoint(
            x: bounds.midX,
            y: bounds.midY
        )

        let lineWidth: CGFloat = 24

        let radius = min(
            bounds.width,
            bounds.height
        ) / 2 - lineWidth / 2 - 4

        guard radius > 0 else { return }

        let validSegments = segments.filter {
            $0.value > 0
        }

        let total = validSegments.reduce(
            CGFloat.zero
        ) {
            $0 + $1.value
        }

        var startAngle: CGFloat = -.pi / 2

        context.setLineWidth(lineWidth)
        context.setLineCap(.butt)

        if total > 0 {

            for segment in validSegments {

                let angle =
                    (segment.value / total) * 2 * .pi

                let endAngle = startAngle + angle

                context.setStrokeColor(
                    segment.color.cgColor
                )

                context.addArc(
                    center: center,
                    radius: radius,
                    startAngle: startAngle,
                    endAngle: endAngle,
                    clockwise: false
                )

                context.strokePath()

                startAngle = endAngle
            }

        } else {

            context.setStrokeColor(
                UIColor.systemGray5.cgColor
            )

            context.addArc(
                center: center,
                radius: radius,
                startAngle: 0,
                endAngle: 2 * .pi,
                clockwise: false
            )

            context.strokePath()
        }

        drawCenterText()
    }

    private func drawCenterText() {

        let paragraph = NSMutableParagraphStyle()
        paragraph.alignment = .center

        let amountAttributes:
            [NSAttributedString.Key: Any] = [
                .font: UIFont.boldSystemFont(ofSize: 20),
                .foregroundColor: UIColor(
                    red: 8.0 / 255,
                    green: 43.0 / 255,
                    blue: 64.0 / 255,
                    alpha: 1
                ),
                .paragraphStyle: paragraph
            ]

        let subtitleAttributes:
            [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 12),
                .foregroundColor: UIColor.systemGray,
                .paragraphStyle: paragraph
            ]

        (totalText as NSString).draw(
            in: CGRect(
                x: 0,
                y: bounds.midY - 18,
                width: bounds.width,
                height: 26
            ),
            withAttributes: amountAttributes
        )

        ("Total spent" as NSString).draw(
            in: CGRect(
                x: 0,
                y: bounds.midY + 10,
                width: bounds.width,
                height: 18
            ),
            withAttributes: subtitleAttributes
        )
    }
}
