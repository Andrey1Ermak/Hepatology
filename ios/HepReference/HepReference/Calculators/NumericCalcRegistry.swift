import SwiftUI

/// The single list of Swift-implemented `numeric_calc` calculators. To add
/// one: write `<Name>Calc.swift` (pure function, unit-tested) and
/// `Views/Calculators/<Name>CalcView.swift`, then register its id here —
/// `BlockView`, `NumericCalcSheet` and `ContentIntegrityTests` all read
/// from this list, so there is nothing else to update.
enum NumericCalcRegistry {
    static let ids: Set<String> = ["nac", "c_uln", "c_rratio", "c_apri_gpr", "c_vitamins", "c_conj_bili", "c_kasai_clock"]

    /// Default sheet title when a calculator is opened without a card's
    /// label (a Links row without `link_label`, the DEBUG `-hepOpenCalc`
    /// launch argument). chip_screen calculators take the `title` from
    /// their JSON; the raw id is the last resort.
    static func title(for calcId: String) -> String {
        switch calcId {
        case "nac": "Acetaminophen: 21-h IV NAC"
        case "c_uln": "Liver enzymes × ULN"
        case "c_rratio": "R ratio: injury pattern"
        case "c_apri_gpr": "APRI & GGT-to-platelet ratio"
        case "c_vitamins": "Fat-soluble vitamins in cholestasis"
        case "c_conj_bili": "Conjugated bilirubin: cholestasis?"
        case "c_kasai_clock": "Age in days & Kasai window"
        default: ChipScreen.load(calcId: calcId)?.title ?? calcId
        }
    }

    static func view(for calcId: String) -> AnyView? {
        switch calcId {
        case "nac": AnyView(NACCalcView())
        case "c_uln": AnyView(ULNCalcView())
        case "c_rratio": AnyView(RRatioCalcView())
        case "c_apri_gpr": AnyView(APRIGPRCalcView())
        case "c_vitamins": AnyView(VitaminsCalcView())
        case "c_conj_bili": AnyView(ConjBiliCalcView())
        case "c_kasai_clock": AnyView(KasaiClockCalcView())
        default: nil
        }
    }
}
