

// Real Estate Professional Status (U.S.) — Beginner Guide

/*
Disclaimer: This guide summarizes IRS authorities for educational purposes only and is not legal or tax advice. Consult a qualified tax professional for your situation.
 //  Created by Neelesh Kamkolkar on 3/28/26.
Last updated: 2026-03-28
*/

import Foundation

/// Guide to understanding Real Estate Professional Status for U.S. tax purposes.
/// This guide covers key definitions, qualification tests, material participation, and practical tips.
struct RealEstateProfessionalGuide {

    // MARK: - Overview

    /// What is Real Estate Professional Status?
    ///
    /// - A special rule under the U.S. tax code that can allow certain rental real estate activities to be treated as nonpassive if strict requirements are met.
    /// - Normally, rental real estate is passive and losses are limited.
    /// - If you qualify as a real estate professional and materially participate in your rental activity, your rental losses may be nonpassive.
    /// - Qualification is determined each tax year.
    static let overview = """
    - 26 U.S.C. § 469(c)(2) — Per se passive rule for rental real estate.
    - 26 U.S.C. § 469(c)(7) — Special rule for real estate professionals.
    """

    // MARK: - Qualification Tests

    /// The two tests to qualify as a real estate professional:
    ///
    /// You must satisfy BOTH tests in the same tax year, and only your own services count for these tests (not your spouse’s).
    static let qualificationTests = """
    1. Test 1 — More-Than-Half: More than half of all your personal services performed in trades or businesses during the year are in real property trades or businesses in which you materially participate.
    2. Test 2 — 750 Hours: You perform more than 750 hours of services during the year in real property trades or businesses in which you materially participate.

    Additional notes:
    - Employee services generally do not count unless you are a 5% owner of the employer.
    - Spousal services do NOT count toward the two tests (but see material participation rules below).

    Citations:
    - 26 U.S.C. § 469(c)(7)(B) — More-than-half and 750-hour tests.
    - 26 U.S.C. § 469(c)(7)(D)(ii) — Employee services exclusion, 5% owner exception.
    - Treas. Reg. § 1.469-9(c)(4) — Only the taxpayer’s services count for the two tests.
    """

    // MARK: - Real Property Trades or Businesses

    /// Activities counting as real property trades or businesses:
    static let realPropertyActivities = """
    - Development
    - Redevelopment
    - Construction
    - Reconstruction
    - Acquisition
    - Conversion
    - Rental
    - Operation
    - Management
    - Leasing
    - Brokerage trade or business

    Citation:
    - 26 U.S.C. § 469(c)(7)(C) — Statutory list of qualifying real property trades or businesses.
    """

    // MARK: - Material Participation

    /// Material participation must still be met for losses to be nonpassive.
    static let materialParticipation = """
    - Material participation means involvement in the operations on a regular, continuous, and substantial basis.
    - Common tests include: 500-hour test; substantially-all participation; more-than-anyone-else; significant participation activities totaling over 500 hours; facts and circumstances, etc.
    - For material participation only, you can count your spouse’s participation.
    - Keep credible, detailed records of your time (e.g., calendars, logs, summaries).

    Citations:
    - 26 U.S.C. § 469(h) — General definition of material participation.
    - Treas. Reg. § 1.469-5T(a) — Seven tests for material participation.
    - 26 U.S.C. § 469(h)(5) — Spousal participation counts for material participation.
    - Treas. Reg. § 1.469-5T(f)(4) — Recordkeeping: reasonable means of proof.
    """

    // MARK: - Aggregation Election

    /// Optional election to treat all rental interests as one activity for material participation.
    static let aggregationElection = """
    - This election is made under the real estate professional regulations and affects how material participation is tested.
    - If you make the election, it applies to all current and future rental interests unless you revoke it with IRS consent.
    - This can be important if your time is spread across multiple rentals.

    Citations:
    - Treas. Reg. § 1.469-9(g) — Aggregation election for rental real estate.
    - Treas. Reg. § 1.469-4 — General grouping rules (context).
    """

    // MARK: - Employee Services Limitation

    /// Employee services generally do not count toward the two qualification tests unless 5% owner.
    static let employeeServicesLimitation = """
    - If you’re an employee property manager or agent but not a 5% owner, those hours usually won’t help you pass the two tests.
    - Self-employed or ownership-based services in qualifying real property trades or businesses can count if you materially participate.

    Citation:
    - 26 U.S.C. § 469(c)(7)(D)(ii) — Employee services excluded unless 5% owner.
    """

    // MARK: - Practical Tips

    /// Tips on tracking your qualifying hours.
    static let practicalTips = """
    - Maintain contemporaneous, credible records of your qualifying and participation hours.
    - Use a calendar, time log, or app to track dates, activities, properties, and durations.
    - Be specific about what you did (e.g., tenant screening, lease negotiation, supervising repairs).
    - Keep supporting documents (emails, invoices, work orders) to corroborate your logs.

    Citation:
    - Treas. Reg. § 1.469-5T(f)(4) — Reasonable means of proof guidance.
    """

    // MARK: - Primary Sources

    /// Primary sources for law and regulations.
    static let primarySources = """
    - 26 U.S.C. § 469 (Passive Activity Loss rules)
    - 26 U.S.C. § 469(c)(7) (Real estate professional special rule)
    - 26 U.S.C. § 469(h), (h)(5) (Material participation; spousal participation)
    - Treas. Reg. § 1.469-5T(a), (f)(4) (Material participation tests; recordkeeping)
    - Treas. Reg. § 1.469-9 (Real estate professional rules; aggregation election)
    - Treas. Reg. § 1.469-4 (Grouping rules)
    """
}
