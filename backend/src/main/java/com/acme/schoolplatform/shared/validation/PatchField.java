package com.acme.schoolplatform.shared.validation;

import java.util.Objects;
import java.util.function.Function;

/**
 * One field of a merge patch (ADR-027): not sent ({@link #absent()}), cleared with an empty string
 * ({@link #clear()}), or set to a value ({@link #set(Object)}). JSON {@code null} never reaches a
 * command: the REST layer rejects it with a field error.
 */
public final class PatchField<T> {

    private enum State { ABSENT, CLEAR, SET }

    private static final PatchField<?> ABSENT = new PatchField<>(State.ABSENT, null);
    private static final PatchField<?> CLEAR = new PatchField<>(State.CLEAR, null);

    private final State state;
    private final T value;

    private PatchField(State state, T value) {
        this.state = state;
        this.value = value;
    }

    @SuppressWarnings("unchecked")
    public static <T> PatchField<T> absent() {
        return (PatchField<T>) ABSENT;
    }

    @SuppressWarnings("unchecked")
    public static <T> PatchField<T> clear() {
        return (PatchField<T>) CLEAR;
    }

    public static <T> PatchField<T> set(T value) {
        return new PatchField<>(State.SET, Objects.requireNonNull(value, "value"));
    }

    public boolean isAbsent() {
        return state == State.ABSENT;
    }

    public boolean isClear() {
        return state == State.CLEAR;
    }

    public boolean isSet() {
        return state == State.SET;
    }

    /** The value; only valid when {@link #isSet()}. */
    public T value() {
        if (state != State.SET) {
            throw new IllegalStateException("No value: the field was " + state);
        }
        return value;
    }

    /** The resulting value when applied to {@code current}: unchanged, null or the new value. */
    public T applyTo(T current) {
        return switch (state) {
            case ABSENT -> current;
            case CLEAR -> null;
            case SET -> value;
        };
    }

    public <R> PatchField<R> map(Function<T, R> mapper) {
        return state == State.SET ? set(mapper.apply(value)) : (state == State.CLEAR ? clear() : absent());
    }

    @Override
    public boolean equals(Object o) {
        return o instanceof PatchField<?> other && state == other.state && Objects.equals(value, other.value);
    }

    @Override
    public int hashCode() {
        return Objects.hash(state, value);
    }

    @Override
    public String toString() {
        // Never prints the value: patch fields can hold contact details.
        return "PatchField[" + state + "]";
    }
}
