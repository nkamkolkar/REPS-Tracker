//
//  REPSCategory.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


enum REPSCategory: String, CaseIterable, Codable {
    case maintenance = "Maintenance"
    case financialModeling = "Financial Modeling"
    case propertyManagement = "Property Management"
    case travel = "Travel"
    case research = "Research"
    case education = "Education"
    case bookkeeping = "Bookkeeping"
    case acquisition = "Acquisition"

    var iconName: String {
        switch self {
        case .maintenance: return "wrench.and.screwdriver"
        case .financialModeling: return "chart.bar.doc.horizontal"
        case .propertyManagement: return "house.fill"
        case .travel: return "car.fill"
        case .research: return "magnifyingglass"
        case .education: return "book.fill"
        case .bookkeeping: return "doc.text.magnifyingglass"
        case .acquisition: return "house.fill"
        }
    }
}
