<#-- Code step of the phone-otp authenticator (ADR-025). -->
<#import "template.ftl" as layout>
<#import "field.ftl" as field>
<#import "buttons.ftl" as buttons>
<#import "phone-otp-pow.ftl" as pow>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('otp'); section>
<!-- template: phone-otp-code.ftl -->
    <#if section="header">
        ${msg("phoneOtpCodeTitle")}
    <#elseif section="form">
        <p id="kc-otp-phone" class="${properties.kcFormHelperTextClass!}">${msg("phoneOtpCodeFor", maskedPhone)}</p>
        <form id="kc-otp-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post"
              onsubmit="document.getElementById('kc-verify').disabled = true; return true;">
            <@field.group name="otp" label=msg("phoneOtpCodeLabel") error=messagesPerField.get('otp') required=true>
                <span class="${properties.kcInputClass} <#if messagesPerField.existsError('otp')>${properties.kcError}</#if>">
                    <input id="otp" name="otp" type="text" value="" inputmode="numeric" pattern="[0-9]{6}"
                           maxlength="6" autocomplete="one-time-code" autofocus required
                           aria-invalid="<#if messagesPerField.existsError('otp')>true</#if>"/>
                </span>
            </@field.group>
            <@buttons.actionGroup>
                <@buttons.button id="kc-verify" name="verify" label="phoneOtpVerify" />
            </@buttons.actionGroup>
        </form>
        <form id="kc-resend-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post">
            <@pow.challenge formId="kc-resend-form" action="resend"/>
            <@buttons.actionGroup>
                <button id="kc-resend" name="resend" value="1" type="submit"
                        class="${properties.kcButtonSecondaryClass!} ${properties.kcButtonBlockClass!}"
                        data-wait="${resendWaitSeconds?c}" <#if resendWaitSeconds gt 0>disabled</#if>>
                    <span id="kc-resend-label">${msg("phoneOtpResend")}</span><span id="kc-resend-countdown"><#if resendWaitSeconds gt 0> (${resendWaitSeconds?c} s)</#if></span>
                </button>
                <button id="kc-change-number" name="change" value="1" type="submit"
                        class="${properties.kcButtonLinkClass!}">${msg("phoneOtpChangeNumber")}</button>
            </@buttons.actionGroup>
        </form>
        <script>
            <#outputformat "JavaScript">
            (function () {
                var button = document.getElementById("kc-resend");
                var countdown = document.getElementById("kc-resend-countdown");
                var left = parseInt(button.getAttribute("data-wait"), 10) || 0;
                function tick() {
                    if (left <= 0) {
                        button.disabled = false;
                        countdown.textContent = "";
                        return;
                    }
                    button.disabled = true;
                    countdown.textContent = " (" + left + " s)";
                    left -= 1;
                    setTimeout(tick, 1000);
                }
                tick();
            })();
            </#outputformat>
        </script>
    </#if>
</@layout.registrationLayout>
