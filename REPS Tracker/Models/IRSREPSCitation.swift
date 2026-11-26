//
//  IRSREPSCitation.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 3/28/26.
//


import Foundation

struct IRSREPSCitation: Identifiable {
    let id = UUID()
    let type: String
    let cite: String
    let note: String?
}

struct IRSREPSCategory: Identifiable {
    let id: String
    let title: String
    let summary: String
    let details: [String]
    let citations: [IRSREPSCitation]
}

struct IRSREPSHelpGuideModel {
    let title: String
    let version: String
    let disclaimer: String
    let lastUpdated: String
    let categories: [IRSREPSCategory]
}

enum IRSREPSHelpGuide {
    static let guide: IRSREPSHelpGuideModel = .init(
        title: "Real Estate Professional Status (U.S.) — Beginner Guide",
        version: "1.0",
        disclaimer: "This guide summarizes IRS authorities for educational purposes only and is not legal or tax advice. Consult a qualified tax professional for your situation.",
        lastUpdated: "2026-03-28",
        categories: [
            IRSREPSCategory(
                id: "what-it-is",
                title: "What is Real Estate Professional Status?",
                summary: "A special rule under the U.S. tax code that can allow certain rental real estate activities to be treated as nonpassive if strict requirements are met.",
                details: [
                    "Normally, rental real estate is passive and losses are limited.",
                    "If you qualify as a real estate professional and materially participate in your rental activity, your rental losses may be nonpassive.",
                    "Qualification is determined each tax year."
                ],
                citations: [
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(c)(2)", note: "Per se passive rule for rental real estate."),
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(c)(7)", note: "Special rule for real estate professionals.")
                ]
            ),
            IRSREPSCategory(
                id: "eligibility-criteria",
                title: "How Do I Qualify? (Two Tests)",
                summary: "You must satisfy BOTH tests in the same tax year, and only your own services count for these tests (not your spouse’s).",
                details: [
                    "Test 1 — More-Than-Half: More than half of all your personal services performed in trades or businesses during the year are in real property trades or businesses in which you materially participate.",
                    "Test 2 — 750 Hours: You perform more than 750 hours of services during the year in real property trades or businesses in which you materially participate.",
                    "Employee services generally do not count unless you are a 5% owner of the employer.",
                    "Spousal services do NOT count toward the two tests (but see material participation rules below)."
                ],
                citations: [
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(c)(7)(B)", note: "More-than-half and 750-hour tests."),
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(c)(7)(D)(ii)", note: "Employee services exclusion, 5% owner exception."),
                    IRSREPSCitation(type: "Reg", cite: "Treas. Reg. § 1.469-9(c)(4)", note: "Only the taxpayer’s services count for the two tests.")
                ]
            ),
            IRSREPSCategory(
                id: "activity-types",
                title: "What Activities Count as Real Property Trades or Businesses?",
                summary: "The tax code lists specific real estate activities that qualify.",
                details: [
                    "Development",
                    "Redevelopment",
                    "Construction",
                    "Reconstruction",
                    "Acquisition",
                    "Conversion",
                    "Rental",
                    "Operation",
                    "Management",
                    "Leasing",
                    "Brokerage trade or business"
                ],
                citations: [
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(c)(7)(C)", note: "Statutory list of qualifying real property trades or businesses.")
                ]
            ),
            IRSREPSCategory(
                id: "material-participation",
                title: "Material Participation (Still Required)",
                summary: "Even if you qualify as a real estate professional, you must materially participate in the rental activity (or aggregated rental activity) for losses to be nonpassive.",
                details: [
                    "Material participation means involvement in the operations on a regular, continuous, and substantial basis.",
                    "Common tests include: 500-hour test; substantially-all participation; more-than-anyone-else; significant participation activities totaling over 500 hours; facts and circumstances, etc.",
                    "For material participation only, you can count your spouse’s participation.",
                    "Keep credible, detailed records of your time (e.g., calendars, logs, summaries)."
                ],
                citations: [
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(h)", note: "General definition of material participation."),
                    IRSREPSCitation(type: "Reg", cite: "Treas. Reg. § 1.469-5T(a)", note: "Seven tests for material participation."),
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(h)(5)", note: "Spousal participation counts for material participation."),
                    IRSREPSCitation(type: "Reg", cite: "Treas. Reg. § 1.469-5T(f)(4)", note: "Recordkeeping: reasonable means of proof.")
                ]
            ),
            IRSREPSCategory(
                id: "aggregation-election",
                title: "Treat All Rentals as One Activity (Optional Election)",
                summary: "You may elect to treat all interests in rental real estate as a single activity to help meet material participation across properties.",
                details: [
                    "This election is made under the real estate professional regulations and affects how material participation is tested.",
                    "If you make the election, it applies to all current and future rental interests unless you revoke it with IRS consent.",
                    "This can be important if your time is spread across multiple rentals."
                ],
                citations: [
                    IRSREPSCitation(type: "Reg", cite: "Treas. Reg. § 1.469-9(g)", note: "Aggregation election for rental real estate."),
                    IRSREPSCitation(type: "Reg", cite: "Treas. Reg. § 1.469-4", note: "General grouping rules (context).")
                ]
            ),
            IRSREPSCategory(
                id: "employee-services",
                title: "Employee Services Limitation",
                summary: "Services performed as an employee generally don’t count toward the two qualification tests unless you are a 5% owner.",
                details: [
                    "If you’re an employee property manager or agent but not a 5% owner, those hours usually won’t help you pass the two tests.",
                    "Self-employed or ownership-based services in qualifying real property trades or businesses can count if you materially participate."
                ],
                citations: [
                    IRSREPSCitation(type: "IRC", cite: "26 U.S.C. § 469(c)(7)(D)(ii)", note: "Employee services excluded unless 5% owner.")
                ]
            ),
            IRSREPSCategory(
                id: "recordkeeping",
                title: "Practical Tips: Tracking Your Time",
                summary: "Maintain contemporaneous, credible records of your qualifying and participation hours.",
                details: [
                    "Use a calendar, time log, or app to track dates, activities, properties, and durations.",
                    "Be specific about what you did (e.g., tenant screening, lease negotiation, supervising repairs).",
                    "Keep supporting documents (emails, invoices, work orders) to corroborate your logs."
                ],
                citations: [
                    IRSREPSCitation(type: "Reg", cite: "Treas. Reg. § 1.469-5T(f)(4)", note: "Reasonable means of proof guidance.")
                ]
            ),
            IRSREPSCategory(
                id: "sources",
                title: "Primary Sources (Law & Regulations)",
                summary: "Official authorities that govern these rules.",
                details: [
                    "26 U.S.C. § 469 (Passive Activity Loss rules)",
                    "26 U.S.C. § 469(c)(7) (Real estate professional special rule)",
                    "26 U.S.C. § 469(h), (h)(5) (Material participation; spousal participation)",
                    "Treas. Reg. § 1.469-5T(a), (f)(4) (Material participation tests; recordkeeping)",
                    "Treas. Reg. § 1.469-9 (Real estate professional rules; aggregation election)",
                    "Treas. Reg. § 1.469-4 (Grouping rules)"
                ],
                citations: []
            )
        ]
    )
}
