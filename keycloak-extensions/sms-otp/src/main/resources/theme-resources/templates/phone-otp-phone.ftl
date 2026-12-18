<#-- Phone step of the phone-otp authenticator (ADR-025). The same page for every number. -->
<#import "template.ftl" as layout>
<#import "field.ftl" as field>
<#import "buttons.ftl" as buttons>
<#import "phone-otp-pow.ftl" as pow>
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('phone'); section>
<!-- template: phone-otp-phone.ftl -->
    <#if section="header">
        ${msg("phoneOtpTitle")}
    <#elseif section="form">
        <form id="kc-phone-form" class="${properties.kcFormClass!}" action="${url.loginAction}" method="post"
              onsubmit="document.getElementById('kc-send-code').disabled = true; return true;">
            <@field.group name="phone" label=msg("phoneOtpPhoneLabel") error=messagesPerField.get('phone') required=true>
                <span class="${properties.kcInputClass} <#if messagesPerField.existsError('phone')>${properties.kcError}</#if>">
                    <input id="phone" name="phone" type="tel" value="${phoneValue!''}" autocomplete="tel-national"
                           inputmode="tel" maxlength="20" autofocus required
                           aria-describedby="phone-help"
                           aria-invalid="<#if messagesPerField.existsError('phone')>true</#if>"/>
                </span>
            </@field.group>
            <p id="phone-help" class="${properties.kcFormHelperTextClass!}">${msg("phoneOtpPhoneHelp")}</p>
            <@pow.challenge formId="kc-phone-form" action="send"/>
            <@buttons.actionGroup>
                <@buttons.button id="kc-send-code" name="send" label="phoneOtpSendCode" />
            </@buttons.actionGroup>
        </form>
    </#if>
</@layout.registrationLayout>
