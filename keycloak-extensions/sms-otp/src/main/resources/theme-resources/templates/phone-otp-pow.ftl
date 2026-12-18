<#-- Send challenge (ADR-026), included inside a form when the page carries powChallenge. The browser finds n
     with SHA-256(challenge ":" n) starting with powBits zero bits, puts it in "pow" and lets the form submit.
     With powAutoSubmit (the server refused a send without it) the form is submitted as soon as it is solved. -->
<#macro challenge formId action>
<#if powChallenge??>
    <input type="hidden" name="pow" id="${formId}-pow" value="" data-form="${formId}"
           data-challenge="${powChallenge}" data-bits="${powBits?c}" data-auto="${powAutoSubmit?c}" data-action="${action}"/>
    <p id="${formId}-pow-status" class="${properties.kcFormHelperTextClass!}" hidden>${msg("phoneOtpChecking")}</p>
    <noscript><p class="${properties.kcFormHelperTextClass!}">${msg("phoneOtpNeedsScript")}</p></noscript>
    <script>
        <#outputformat "JavaScript">
        (function () {
            var input = document.getElementById("${formId}-pow");
            var form = document.getElementById(input.getAttribute("data-form"));
            var status = document.getElementById("${formId}-pow-status");
            var challenge = input.getAttribute("data-challenge");
            var bits = parseInt(input.getAttribute("data-bits"), 10);
            var auto = input.getAttribute("data-auto") === "true";
            var action = input.getAttribute("data-action");
            var solved = false;
            var waiting = false;
            if (!window.crypto || !window.crypto.subtle || !window.TextEncoder) {
                status.textContent = "${msg("phoneOtpNeedsScript")}";
                status.hidden = false;
                return;
            }
            var encoder = new TextEncoder();
            function zeroBits(buffer) {
                var bytes = new Uint8Array(buffer);
                var count = 0;
                for (var i = 0; i < bytes.length; i++) {
                    if (bytes[i] === 0) { count += 8; continue; }
                    return count + Math.clz32(bytes[i]) - 24;
                }
                return count;
            }
            function batch(start) {
                var digests = [];
                for (var n = start; n < start + 512; n++) {
                    digests.push(crypto.subtle.digest("SHA-256", encoder.encode(challenge + ":" + n)));
                }
                return Promise.all(digests).then(function (results) {
                    for (var i = 0; i < results.length; i++) {
                        if (zeroBits(results[i]) >= bits) { return String(start + i); }
                    }
                    return batch(start + 512);
                });
            }
            function submit() {
                var marker = document.createElement("input");
                marker.type = "hidden";
                marker.name = action;
                marker.value = "1";
                form.appendChild(marker);
                form.submit();
            }
            batch(0).then(function (solution) {
                input.value = solution;
                solved = true;
                if (auto || waiting) { submit(); }
            });
            if (auto) { status.hidden = false; }
            form.addEventListener("submit", function (event) {
                // Only the send/resend button needs the solution ("Change number" shares the form).
                var submitter = event.submitter;
                if (submitter && submitter.name && submitter.name !== action) { return; }
                if (!solved) {
                    event.preventDefault();
                    waiting = true;
                    status.hidden = false;
                }
            });
        })();
        </#outputformat>
    </script>
</#if>
</#macro>
