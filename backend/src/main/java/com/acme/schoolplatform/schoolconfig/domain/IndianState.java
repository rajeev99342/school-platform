package com.acme.schoolplatform.schoolconfig.domain;

import java.util.Set;

/**
 * Indian states and union territories as current ISO 3166-2:IN subdivision codes without the
 * {@code IN-} prefix: 28 states and 8 union territories, using the 2023 codes (CG, OD, TS, UK and
 * the merged DH). Withdrawn codes such as CT, OR, TG, UT, DD and DN are not valid. This list must
 * match {@code indianStates} in {@code frontend/lib/features/school_profile/domain/reference_data.dart}.
 */
public final class IndianState {

    public static final Set<String> CODES = Set.of(
            // States
            "AP", "AR", "AS", "BR", "CG", "GA", "GJ", "HR", "HP", "JH", "KA", "KL", "MP", "MH", "MN", "ML",
            "MZ", "NL", "OD", "PB", "RJ", "SK", "TN", "TS", "TR", "UP", "UK", "WB",
            // Union territories
            "AN", "CH", "DH", "DL", "JK", "LA", "LD", "PY");

    private IndianState() {
    }

    /** True only for an exact (upper-case) current code. */
    public static boolean isValid(String code) {
        return code != null && CODES.contains(code);
    }
}
