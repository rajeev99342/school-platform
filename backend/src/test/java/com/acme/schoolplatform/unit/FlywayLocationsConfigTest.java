package com.acme.schoolplatform.unit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import io.smallrye.config.PropertiesConfigSource;
import io.smallrye.config.SmallRyeConfig;
import io.smallrye.config.SmallRyeConfigBuilder;
import java.io.IOException;
import java.net.URL;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * ADR-015: synthetic seed data (db/dev-seed) is on the Flyway path only in the dev profile, and the
 * Flyway safety settings hold in every profile. Resolves application.properties per profile.
 */
class FlywayLocationsConfigTest {

    private static SmallRyeConfig configFor(String profile) throws IOException {
        URL properties = FlywayLocationsConfigTest.class.getClassLoader().getResource("application.properties");
        return new SmallRyeConfigBuilder()
                .addDefaultInterceptors()
                .withProfile(profile)
                .withSources(new PropertiesConfigSource(properties, 250))
                .build();
    }

    private static List<String> locations(SmallRyeConfig config) {
        return config.getValues("quarkus.flyway.locations", String.class);
    }

    @ParameterizedTest
    @ValueSource(strings = {"prod", "test", "staging"})
    void devSeedIsNeverOnTheFlywayPathOutsideDev(String profile) throws IOException {
        List<String> locations = locations(configFor(profile));
        assertEquals(List.of("db/migration"), locations, profile + " Flyway locations");
        assertFalse(locations.stream().anyMatch(location -> location.contains("dev-seed")));
    }

    @Test
    void devProfileLoadsMigrationsThenSeed() throws IOException {
        assertEquals(List.of("db/migration", "db/dev-seed"), locations(configFor("dev")));
    }

    @ParameterizedTest
    @ValueSource(strings = {"dev", "test", "prod", "staging"})
    void flywaySafetySettingsHoldInEveryProfile(String profile) throws IOException {
        SmallRyeConfig config = configFor(profile);
        assertTrue(config.getValue("quarkus.flyway.clean-disabled", Boolean.class));
        assertFalse(config.getValue("quarkus.flyway.baseline-on-migrate", Boolean.class));
        assertTrue(config.getValue("quarkus.flyway.validate-on-migrate", Boolean.class));
        assertEquals("UTC", config.getRawValue("quarkus.datasource.jdbc.additional-jdbc-properties.connectionTimeZone"));
        assertEquals("true",
                config.getRawValue("quarkus.datasource.jdbc.additional-jdbc-properties.forceConnectionTimeZoneToSession"));
        assertEquals("UTC", config.getRawValue("quarkus.hibernate-orm.jdbc.timezone"));
    }

    @Test
    void productionDoesNotMigrateOrManageSchemaByDefault() throws IOException {
        SmallRyeConfig prod = configFor("prod");
        assertFalse(prod.getValue("quarkus.flyway.migrate-at-start", Boolean.class));
        assertEquals("none", prod.getRawValue("quarkus.hibernate-orm.schema-management.strategy"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"dev", "test"})
    void devAndTestMigrateAtStartAndValidate(String profile) throws IOException {
        SmallRyeConfig config = configFor(profile);
        assertTrue(config.getValue("quarkus.flyway.migrate-at-start", Boolean.class));
        assertEquals("validate", config.getRawValue("quarkus.hibernate-orm.schema-management.strategy"));
    }
}
