package com.acme.schoolplatform.architecture;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.acme.schoolplatform.shared.auth.CurrentPlatformAdmin;
import com.acme.schoolplatform.shared.auth.CurrentSchool;
import com.acme.schoolplatform.shared.auth.PlatformAccessGuardResponseFilter;
import com.acme.schoolplatform.shared.auth.SchoolAccessResolver;
import com.acme.schoolplatform.shared.auth.SchoolContextRequestFilter;
import com.acme.schoolplatform.shared.auth.WithoutSchoolContext;
import io.smallrye.common.annotation.Blocking;
import io.smallrye.common.annotation.NonBlocking;
import io.smallrye.common.annotation.RunOnVirtualThread;
import io.smallrye.mutiny.Multi;
import io.smallrye.mutiny.Uni;
import jakarta.ws.rs.ApplicationPath;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.HttpMethod;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.QueryParam;
import java.io.IOException;
import java.io.InputStream;
import java.lang.annotation.Annotation;
import java.lang.reflect.Method;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;
import java.util.Set;
import java.util.SortedSet;
import java.util.StringJoiner;
import java.util.TreeSet;
import java.util.concurrent.CompletionStage;
import java.util.concurrent.Flow;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;

/**
 * ADR-019 architecture rules, checked by reflection over the PRODUCTION classes only
 * (target/classes, never test classes):
 * <ul>
 * <li>every {@link WithoutSchoolContext} method is on a golden allowlist keyed by class, method
 * name, parameter types, HTTP method, full path and the {@code userLevel} flag, so an opt-out from
 * tenant scope (an overload included) always needs a reviewed change here;</li>
 * <li>no sub-resource locators under /api, so the school-context filter always sees the final
 * resource method;</li>
 * <li>no /api resource method returns Uni, Multi, CompletionStage or a Publisher without
 * {@code @Blocking}, and none is {@code @NonBlocking} or {@code @RunOnVirtualThread}, so the blocking
 * tenant check never runs on the event loop or a virtual thread;</li>
 * <li>no {@code @ApplicationPath} and no REST/HTTP root-path setting, which would move resources
 * away from the literal /api prefix the filters match on.</li>
 * </ul>
 */
class SchoolContextExemptionsTest {

    /**
     * GET /me is user-level (ADR-020): the only opt-out that is not a platform operation, and the
     * only production method with {@code userLevel = true} (exempt from the runtime platform guard).
     */
    private static final String ME =
            "com.acme.schoolplatform.identity.api.CurrentUserResource#getCurrentUser() GET /api/v1/me userLevel";

    private static final String PLATFORM_SCHOOLS = "com.acme.schoolplatform.schoolconfig.api.rest.PlatformSchoolResource";
    private static final String SCHOOLS_PATH = "/api/v1/platform/schools";

    /**
     * "fully.qualified.Class#method(parameter types) HTTP_METHOD /full/path", plus " userLevel" when
     * the opt-out is user-level (see {@link #optOutKey}). The platform school operations are ADR-028.
     */
    private static final Set<String> ALLOWED_OPT_OUTS = Set.of(ME,
            PLATFORM_SCHOOLS + "#listPlatformSchools(java.lang.String,java.lang.String,java.lang.String) GET "
                    + SCHOOLS_PATH,
            PLATFORM_SCHOOLS + "#createPlatformSchool(byte[]) POST " + SCHOOLS_PATH,
            PLATFORM_SCHOOLS + "#getPlatformSchool(java.lang.String) GET " + SCHOOLS_PATH + "/{schoolId}",
            PLATFORM_SCHOOLS + "#updatePlatformSchool(java.lang.String,byte[]) PATCH " + SCHOOLS_PATH + "/{schoolId}",
            PLATFORM_SCHOOLS + "#updatePlatformSchoolDefaultCampus(java.lang.String,byte[]) PATCH " + SCHOOLS_PATH
                    + "/{schoolId}/default-campus");

    /**
     * The schoolconfig types a platform class (one that injects {@link CurrentPlatformAdmin}) may
     * depend on: the platform use cases, the school and campus repository ports and the temporary
     * code generator. Any other schoolconfig type (for example a future person-data repository or
     * a persistence entity) is refused until it is reviewed and added here.
     */
    private static final Set<String> PLATFORM_SCHOOLCONFIG_DEPENDENCIES = Set.of(
            "com.acme.schoolplatform.schoolconfig.application.CreateSchool",
            "com.acme.schoolplatform.schoolconfig.application.GetPlatformSchool",
            "com.acme.schoolplatform.schoolconfig.application.ListPlatformSchools",
            "com.acme.schoolplatform.schoolconfig.application.TemporarySchoolCodes",
            "com.acme.schoolplatform.schoolconfig.application.UpdatePlatformDefaultCampus",
            "com.acme.schoolplatform.schoolconfig.application.UpdatePlatformSchool",
            "com.acme.schoolplatform.schoolconfig.domain.CampusRepository",
            "com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository");

    /**
     * Shared infrastructure that injects {@link CurrentPlatformAdmin} without being a platform
     * resource or use case: the runtime guard reads its grant flag only.
     */
    private static final Set<Class<?>> PLATFORM_INFRASTRUCTURE = Set.of(PlatformAccessGuardResponseFilter.class);

    @Test
    void productionOptOutsMatchTheGoldenAllowlist() throws Exception {
        assertEquals(new TreeSet<>(ALLOWED_OPT_OUTS), optOuts(productionClasses()));
    }

    /**
     * ADR-028: every opt-out except /me is a platform operation. Its class injects
     * {@link CurrentPlatformAdmin}, and so does every application-layer bean it injects.
     */
    @Test
    void platformOptOutsAreGuardedByCurrentPlatformAdmin() throws Exception {
        assertEquals(List.of(), unguardedPlatformOptOuts(productionClasses()));
    }

    /**
     * ADR-028: a class that injects {@link CurrentPlatformAdmin} (platform resource or use case)
     * never injects {@link CurrentSchool} or {@link SchoolAccessResolver}, and depends only on the
     * allowlisted schoolconfig types ({@link #PLATFORM_SCHOOLCONFIG_DEPENDENCIES}) and on
     * auditprivacy, shared and JDK types, so it cannot read users, memberships, students or
     * guardians (identity, people, later modules, or a person-data type added to schoolconfig).
     */
    @Test
    void platformClassesNeverUseSchoolContextOrPersonData() throws Exception {
        List<Class<?>> classes = productionClasses();
        assertTrue(classes.stream().filter(SchoolContextExemptionsTest::injectsPlatformAdmin)
                .filter(c -> !PLATFORM_INFRASTRUCTURE.contains(c)).count() >= 6,
                "the platform resource and its five use cases are scanned");
        assertEquals(List.of(), platformDependencyViolations(classes));
    }

    @Test
    void noSubResourceLocatorsUnderApi() throws Exception {
        assertEquals(List.of(), subResourceLocators(productionClasses()));
    }

    @Test
    void noNonBlockingReactiveResourceMethodsUnderApi() throws Exception {
        assertEquals(List.of(), nonBlockingReactiveMethods(productionClasses()));
    }

    /** Settings that change where JAX-RS paths are mounted, in any profile. */
    private static final Set<String> ROOT_PATH_KEYS =
            Set.of("quarkus.rest.path", "quarkus.resteasy-reactive.path", "quarkus.http.root-path");

    @Test
    void noApplicationPathOrRootPathSetting() throws Exception {
        List<String> found = new ArrayList<>();
        for (Class<?> type : productionClasses()) {
            if (type.isAnnotationPresent(ApplicationPath.class)) {
                found.add(type.getName());
            }
        }
        Properties properties = new Properties();
        try (InputStream in = SchoolContextExemptionsTest.class.getResourceAsStream("/application.properties")) {
            properties.load(in);
        }
        assertTrue(properties.containsKey("quarkus.application.name"), "production application.properties loaded");
        found.addAll(rootPathKeys(properties.stringPropertyNames()));
        assertEquals(List.of(), found, "isApiPath() assumes resources are mounted at the literal /api prefix");
    }

    @Test
    void rootPathCheckSeesProfileVariants() {
        assertEquals(List.of("%prod.quarkus.http.root-path", "\"%dev\".quarkus.rest.path", "quarkus.resteasy-reactive.path"),
                rootPathKeys(List.of("%prod.quarkus.http.root-path", "\"%dev\".quarkus.rest.path",
                        "quarkus.resteasy-reactive.path", "quarkus.http.port", "quarkus.rest.path-x")));
    }

    static List<String> rootPathKeys(Iterable<String> keys) {
        List<String> found = new ArrayList<>();
        for (String key : keys) {
            String unprofiled = key.replaceFirst("^\"?%[^.]*\"?\\.", "");
            if (ROOT_PATH_KEYS.contains(unprofiled)) {
                found.add(key);
            }
        }
        return found;
    }

    @Test
    void scannerSeesProductionClassesOnly() throws Exception {
        List<Class<?>> classes = productionClasses();
        assertTrue(classes.contains(SchoolContextRequestFilter.class));
        assertTrue(classes.stream().noneMatch(c -> c.getName().contains("testsupport")
                || c == SchoolContextExemptionsTest.class), "test classes leaked into the scan");
    }

    @Test
    void checksDetectViolations() {
        List<Class<?>> fixtures = List.of(OptOutFixture.class, LocatorFixture.class, ReactiveFixture.class,
                OutsideApiFixture.class, ThreadingFixture.class, NonBlockingClassFixture.class);
        assertEquals(new TreeSet<>(Set.of(OptOutFixture.class.getName() + "#me() GET /api/v1/fixture userLevel",
                OptOutFixture.class.getName() + "#me(java.lang.String) POST /api/v1/fixture",
                OptOutFixture.class.getName() + "#me(java.lang.String,int) GET /api/v1/fixture/{id}")),
                optOuts(fixtures));
        assertEquals(List.of(LocatorFixture.class.getName() + "#children"), subResourceLocators(fixtures));
        assertEquals(List.of(ReactiveFixture.class.getName() + "#publisher", ReactiveFixture.class.getName() + "#stage",
                ReactiveFixture.class.getName() + "#uni", ThreadingFixture.class.getName() + "#nonBlocking",
                ThreadingFixture.class.getName() + "#virtualThread", NonBlockingClassFixture.class.getName() + "#get"),
                nonBlockingReactiveMethods(fixtures));
    }

    @Test
    void platformChecksDetectViolations() {
        List<Class<?>> fixtures = List.of(UnguardedPlatformFixture.class, GuardedPlatformFixture.class,
                LeakyUseCaseFixture.application.class, GuardedUseCaseFixture.application.class);
        assertEquals(List.of(UnguardedPlatformFixture.class.getName() + "#list",
                GuardedPlatformFixture.class.getName() + "#get"), unguardedPlatformOptOuts(fixtures));
        assertEquals(List.of(LeakyUseCaseFixture.application.class.getName() + " -> "
                        + com.acme.schoolplatform.identity.domain.UserRepository.class.getName(),
                LeakyUseCaseFixture.application.class.getName() + " -> "
                        + com.acme.schoolplatform.schoolconfig.infrastructure.persistence.SchoolEntity.class.getName(),
                LeakyUseCaseFixture.application.class.getName() + " -> " + CurrentSchool.class.getName()),
                platformDependencyViolations(List.of(LeakyUseCaseFixture.application.class,
                        GuardedUseCaseFixture.application.class, UnguardedPlatformFixture.class)));
    }

    // --- checks --------------------------------------------------------------------------------

    static List<String> unguardedPlatformOptOuts(List<Class<?>> classes) {
        List<String> found = new ArrayList<>();
        for (Class<?> type : classes) {
            for (Method method : sorted(type)) {
                String name = type.getName() + "#" + method.getName();
                WithoutSchoolContext optOut = method.getAnnotation(WithoutSchoolContext.class);
                // userLevel is pinned to GET /me by the golden allowlist.
                if (optOut == null || optOut.userLevel()) {
                    continue;
                }
                boolean guarded = injectsPlatformAdmin(type);
                for (Class<?> dependency : dependencies(type)) {
                    if (isApplicationLayer(dependency) && !injectsPlatformAdmin(dependency)) {
                        guarded = false;
                    }
                }
                if (!guarded) {
                    found.add(name);
                }
            }
        }
        return found;
    }

    static List<String> platformDependencyViolations(List<Class<?>> classes) {
        List<String> found = new ArrayList<>();
        for (Class<?> type : classes) {
            if (!injectsPlatformAdmin(type) || PLATFORM_INFRASTRUCTURE.contains(type)) {
                continue;
            }
            for (Class<?> dependency : dependencies(type)) {
                String name = dependency.getName();
                boolean allowed = !dependency.equals(CurrentSchool.class)
                        && !dependency.equals(SchoolAccessResolver.class)
                        && (dependency.isPrimitive() || name.startsWith("java.")
                                || PLATFORM_SCHOOLCONFIG_DEPENDENCIES.contains(name)
                                || name.startsWith("com.acme.schoolplatform.auditprivacy.")
                                || name.startsWith("com.acme.schoolplatform.shared."));
                if (!allowed) {
                    found.add(type.getName() + " -> " + name);
                }
            }
        }
        return found;
    }

    static boolean isApplicationLayer(Class<?> type) {
        return type.getName().replace('$', '.').contains(".application.");
    }

    static boolean injectsPlatformAdmin(Class<?> type) {
        return dependencies(type).contains(CurrentPlatformAdmin.class);
    }

    /** Constructor parameter and instance field types, in a stable order. */
    static List<Class<?>> dependencies(Class<?> type) {
        SortedSet<String> seen = new TreeSet<>();
        List<Class<?>> result = new ArrayList<>();
        List<Class<?>> candidates = new ArrayList<>();
        for (java.lang.reflect.Constructor<?> constructor : type.getDeclaredConstructors()) {
            candidates.addAll(List.of(constructor.getParameterTypes()));
        }
        for (java.lang.reflect.Field field : type.getDeclaredFields()) {
            if (!java.lang.reflect.Modifier.isStatic(field.getModifiers()) && !field.isSynthetic()) {
                candidates.add(field.getType());
            }
        }
        candidates.sort((a, b) -> a.getName().compareTo(b.getName()));
        for (Class<?> candidate : candidates) {
            // Inner fixture classes take their enclosing instance as a constructor parameter.
            if (candidate.equals(type.getEnclosingClass())) {
                continue;
            }
            if (seen.add(candidate.getName())) {
                result.add(candidate);
            }
        }
        return result;
    }

    static SortedSet<String> optOuts(List<Class<?>> classes) {
        SortedSet<String> found = new TreeSet<>();
        for (Class<?> type : classes) {
            for (Method method : type.getDeclaredMethods()) {
                if (method.isAnnotationPresent(WithoutSchoolContext.class)) {
                    found.add(optOutKey(type, method));
                }
            }
        }
        return found;
    }

    /**
     * "Class#method(parameter types) HTTP_METHOD /full/path[ userLevel]". An opt-out without an
     * HTTP method annotation is keyed with "NONE", so it can never match an allowlisted entry.
     */
    static String optOutKey(Class<?> type, Method method) {
        StringJoiner parameters = new StringJoiner(",", "(", ")");
        for (Class<?> parameter : method.getParameterTypes()) {
            parameters.add(parameter.getTypeName());
        }
        String httpMethod = "NONE";
        for (Annotation annotation : method.getAnnotations()) {
            HttpMethod meta = annotation.annotationType().getAnnotation(HttpMethod.class);
            if (meta != null) {
                httpMethod = meta.value();
            }
        }
        String path = method.isAnnotationPresent(Path.class)
                ? join(classPath(type), method.getAnnotation(Path.class).value()) : classPath(type);
        boolean userLevel = method.getAnnotation(WithoutSchoolContext.class).userLevel();
        return type.getName() + "#" + method.getName() + parameters + " " + httpMethod + " " + path
                + (userLevel ? " userLevel" : "");
    }

    static List<String> subResourceLocators(List<Class<?>> classes) {
        List<String> found = new ArrayList<>();
        for (Class<?> type : classes) {
            for (Method method : sorted(type)) {
                if (method.isAnnotationPresent(Path.class) && !isResourceMethod(method)
                        && mayBeUnderApi(join(classPath(type), method.getAnnotation(Path.class).value()))) {
                    found.add(type.getName() + "#" + method.getName());
                }
            }
        }
        return found;
    }

    static List<String> nonBlockingReactiveMethods(List<Class<?>> classes) {
        List<String> found = new ArrayList<>();
        for (Class<?> type : classes) {
            for (Method method : sorted(type)) {
                if (!isResourceMethod(method)) {
                    continue;
                }
                String path = method.isAnnotationPresent(Path.class)
                        ? join(classPath(type), method.getAnnotation(Path.class).value()) : classPath(type);
                Class<?> returned = method.getReturnType();
                boolean reactive = Uni.class.isAssignableFrom(returned) || Multi.class.isAssignableFrom(returned)
                        || CompletionStage.class.isAssignableFrom(returned)
                        || Flow.Publisher.class.isAssignableFrom(returned)
                        || org.reactivestreams.Publisher.class.isAssignableFrom(returned);
                boolean blocking = method.isAnnotationPresent(Blocking.class) || type.isAnnotationPresent(Blocking.class);
                boolean offWorker = method.isAnnotationPresent(NonBlocking.class)
                        || type.isAnnotationPresent(NonBlocking.class)
                        || method.isAnnotationPresent(RunOnVirtualThread.class)
                        || type.isAnnotationPresent(RunOnVirtualThread.class);
                if (((reactive && !blocking) || offWorker) && mayBeUnderApi(path)) {
                    found.add(type.getName() + "#" + method.getName());
                }
            }
        }
        return found;
    }

    private static List<Method> sorted(Class<?> type) {
        List<Method> methods = new ArrayList<>(List.of(type.getDeclaredMethods()));
        methods.sort((a, b) -> a.getName().compareTo(b.getName()));
        return methods;
    }

    private static boolean isResourceMethod(Method method) {
        for (Annotation annotation : method.getAnnotations()) {
            if (annotation.annotationType().isAnnotationPresent(HttpMethod.class)) {
                return true;
            }
        }
        return false;
    }

    private static String classPath(Class<?> type) {
        Path path = type.getAnnotation(Path.class);
        return path == null ? "/" : join("/", path.value());
    }

    private static String join(String base, String path) {
        String joined = (base.endsWith("/") ? base : base + "/") + (path.startsWith("/") ? path.substring(1) : path);
        return joined.replaceAll("/+", "/");
    }

    /** Fail closed: a root or template-led path could reach /api too. */
    private static boolean mayBeUnderApi(String path) {
        return path.equals("/") || path.startsWith("/{") || path.equals("/api") || path.startsWith("/api/")
                || path.startsWith("/api{");
    }

    // --- production class discovery ------------------------------------------------------------

    static List<Class<?>> productionClasses() throws IOException, URISyntaxException, ClassNotFoundException {
        java.nio.file.Path root = java.nio.file.Path.of(
                SchoolContextRequestFilter.class.getProtectionDomain().getCodeSource().getLocation().toURI());
        assertTrue(Files.isDirectory(root) && !root.toString().contains("test-classes"), root.toString());
        List<Class<?>> classes = new ArrayList<>();
        try (Stream<java.nio.file.Path> files = Files.walk(root)) {
            for (java.nio.file.Path file : files.filter(f -> f.toString().endsWith(".class")).sorted().toList()) {
                String relative = root.relativize(file).toString();
                String name = relative.substring(0, relative.length() - ".class".length())
                        .replace(java.io.File.separatorChar, '.');
                if (name.endsWith("package-info") || name.endsWith("module-info")) {
                    continue;
                }
                classes.add(Class.forName(name, false, SchoolContextExemptionsTest.class.getClassLoader()));
            }
        }
        return classes;
    }

    // --- fixtures for the self-check (test classes: never part of the production scan) ---------

    /** Three overloads of one name: each is a separate allowlist key. */
    @Path("/api/v1/fixture")
    static class OptOutFixture {
        @GET
        @WithoutSchoolContext(userLevel = true)
        public String me() {
            return "";
        }

        @POST
        @WithoutSchoolContext
        public String me(String body) {
            return "";
        }

        @GET
        @Path("{id}")
        @WithoutSchoolContext
        public String me(@PathParam("id") String id, @QueryParam("n") int n) {
            return "";
        }

        @GET
        @Path("scoped")
        public String scoped() {
            return "";
        }
    }

    @Path("/api/v1/locator")
    static class LocatorFixture {
        @Path("children")
        public Object children() {
            return null;
        }
    }

    @Path("/api/v1/reactive")
    static class ReactiveFixture {
        @GET
        @Path("uni")
        public Uni<String> uni() {
            return null;
        }

        @GET
        @Path("stage")
        public CompletionStage<String> stage() {
            return null;
        }

        @GET
        @Path("publisher")
        public Flow.Publisher<String> publisher() {
            return null;
        }

        @GET
        @Path("blocking")
        @Blocking
        public Uni<String> blocking() {
            return null;
        }

        @GET
        @Path("plain")
        public String plain() {
            return "";
        }
    }

    @Path("/api/v1/threading")
    static class ThreadingFixture {
        @GET
        @Path("non-blocking")
        @NonBlocking
        public String nonBlocking() {
            return "";
        }

        @GET
        @Path("virtual")
        @RunOnVirtualThread
        public String virtualThread() {
            return "";
        }

        @GET
        @Path("worker")
        public String worker() {
            return "";
        }
    }

    @Path("/api/v1/non-blocking-class")
    @NonBlocking
    static class NonBlockingClassFixture {
        @GET
        public String get() {
            return "";
        }
    }

    /** Opts out without any platform check. */
    @Path("/api/v1/unguarded")
    static class UnguardedPlatformFixture {
        @GET
        @WithoutSchoolContext
        public String list() {
            return "";
        }
    }

    /** Checks the platform admin itself but delegates to a use case that does not. */
    @Path("/api/v1/half-guarded")
    static class GuardedPlatformFixture {
        // Plain fields, not a constructor: Quarkus indexes test classes and would try to inject one.
        CurrentPlatformAdmin admin;
        LeakyUseCaseFixture.application.Unchecked useCase;

        @GET
        @WithoutSchoolContext
        public String get() {
            return "";
        }
    }

    /** Package-like nesting so the fixture's name contains ".application.". */
    static class LeakyUseCaseFixture {
        static class application {
            CurrentPlatformAdmin admin;
            CurrentSchool school;
            com.acme.schoolplatform.identity.domain.UserRepository users;
            com.acme.schoolplatform.schoolconfig.infrastructure.persistence.SchoolEntity entity;

            static class Unchecked {
            }
        }
    }

    static class GuardedUseCaseFixture {
        static class application {
            CurrentPlatformAdmin admin;
            com.acme.schoolplatform.schoolconfig.domain.SchoolProfileRepository profiles;
        }
    }

    @Path("/public")
    static class OutsideApiFixture {
        @Path("children")
        public Object children() {
            return null;
        }

        @GET
        public Uni<String> uni() {
            return null;
        }
    }
}
