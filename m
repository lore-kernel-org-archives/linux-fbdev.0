Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823624;
	b=lvujRun87zvsXduri6lTVKlpMPepHgBtauITgL1m8ODmSie1R5K7sxToq2PuL+f4oBmG
	 FL3Ay3JO7hf5nEhd9h2hsn6gwpULMh5XXobuRWtFumgMoRr4DioVKyG1sz1YU3ovRL6yJ
	 eLJp4NFsajnki5Rw623vgMWD4bSkLQsng6z78TUEgF/DDJx/HRJ15Yz0s/6F4BzDRI+yG
	 I4CbIIX4PXY/sDozrKdSELoW2XiTNqyD5bhxDeU92EyQqUOBWDC6p4CWyVHIDWBGem0cU
	 yqQ98LjzYX6I5LuElmhbJFTmtNyCplR4yLUNOFHRpEdMVJGzfKxdIk8/yqjcu/5JQgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
	b=y2dQemHYSbOWBsnHupl/1EuiBODp+2XqDt8ly8uvqgffcIqOHZJjVBZUkB2yRfIiYH/j
	 0dEO/ZxzOU0RQMDcwSJm7wg3JSMSAgpYhIqMAmhsOUtJBLhau0JIOyk9Avgu/PD2PfjCR
	 NmVTRhBhGfGDZsGXiLc6T71fhLc0V6w3o+PJHQssMUMVJSx2wVYgTS1lqkb02EaCkIjXA
	 GFMqrRfq5Bd/oRbJEirHXRhMd5yaqPrEBokVwEjexHODkRTPwFOsCvild/lXXOXzr8+OG
	 r73iUHsKZayo+HJ0MdCBxUCkx3HOlsm7AbqBoJl7h4cypD7sN2HK/a/PpeaIa/6qItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8FD606A684
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 17:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8FD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952c36154ceso851669585a.0
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 09:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823623; x=1799428423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=kCFdn39JqZA5HDTjf9Q2CM0pek6dbCaxxtoQv0Lb6ZZcsAi3s7iCYhwRbyQF2TaE6G
         iB6ZQL8Yd3KOxS0xlX6c6WJSNr3kCFl8Ip4gJwDT9iG8ef8igoPXMj8UWO6Dek2zqmFs
         9JPXZAapzeMU/YdWpGotIDzkH7/jt8QE3K4HTl7SZ4DPMyfD5fGM1hHSXSxOa3MGyW8T
         RURy58ut0A+WvRqdoADV5/E49F8C+d2B2rcXQP7ef9staUwCHnefTG4TbrbkSZ9WLz4+
         i4WApwS69qwovwuLFmriXyomS9ou4yJIPWRZp0u6XqxaQIs45j/zEH9bjAJuutupvjbS
         jd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823623; x=1799428423;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=wvQhxM3G/NfHP2xKzT5dSw0Lde59bz3h0dDJflbfOp6yIudNRjdxCvSWujrozQf4H6
         9BGohE+FnT+fwBvmeFPiFYgBNjS9ZJhjh7RyRYmFMmkR77w7P/bIa/8xIvhddQLTp+ia
         OhPUHWtQ6Dc3vJczq9N23toD2Dn56aOMGsrwA0zombrrGvEREqEJNcwDFbYIsxJdqZ+M
         f+35anj0vG7r0U63sm88N5bnOKCYX0Ob3Wd6Qw0ryCTII0oEyZX0v7wcFOBhqrHXi2oK
         +rcGVae57PsYYTvflaJNopqJlFVjMXnozOXZh80xU/KxrXW1ZToZIMvW+5qirpQNNHKA
         GkwQ==
X-Forwarded-Encrypted: i=1; AL+hErHQSRxlYrF13ofVHrN5igOZSOFtHIQBVbGXYHulHj6tF6DLKXX7oPiV6lEzHizvimY6gBuAd2tXEgbpsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/Eyy4kyuAdiEyFtDTAgPgQLWnVA1x1b0x6OqreoBSFlSTIMFf
	yolM2qogLP73tycPZj9C/U6oWtOiBoeVd/GnF1PNsEW1gn2hm8KaEUJ8
X-Gm-Gg: AZFdTZfwRZbrcUJtPQQnUFy6+d9XC7Q7BKf0JWTVcLvuyDmP3ySScWddiSHY7PRXssB
	9WJfgKPWTzd0tHo60edq4icicESWoHi7XdlEv8MpngZT4ZHGaJElinCn4UoAxnXcLhWiJqfXcJH
	awrppXwMFYije1EppnaHq9UBEPH5/J8hnEODAiAqij8jl/GYqT/QMcRZtuWWcbFEjCGndwItP5e
	3vm/3wwP7jDnzZ2C2gj4H6O8Q6mbwA2r4PsdDmVJP3Ax8UvK8YpdqWTmu8O/2UiHvCm7E1TpAxC
	2V4As5TmWdffD7t8+fuA512A4h/KCgxiv4WbNuIP6kJV4ZhrtjXl4fF2fWi6Jiq8kiLwDVZpwiR
	DWb+OM2jbvLHy+3wrD9mHX+eHX4MNpnnfMYyw2cWwHLpeI9aU1VSA1e65uPT+1tb4i3x/225C2N
	iXFOGo8nAbQjHjxMNNQO1lzNVVzA05WAo85wWYbseJP1bikKodTBacx+VgzNX6Y0eqmWGvZlN1w
	/WAK67foS9mzSZp+seGOVqVIsy+BjK+1RPzatQ/JC+GG63sEx1/RR9VhW6cMnMLzoyx63LQPror
	aY3T6zsAqPMJwSRgaS1ME2+nceRHhDDAmLaHVeTThZlHrbs/DumsB1o=
X-Received: by 2002:a05:620a:a7dc:10b0:95b:d226:2acc with SMTP id af79cd13be357-95bd2262b99mr2899110585a.13.1798823622622;
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm3015286385a.3.2027.01.01.09.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Message-ID: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:22 +0000
Subject: [PATCH v2 1/2] dt-bindings: backlight: qcom-wled: add PM7325B compatible
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The PM7325B/PM8350B PMIC integrates a WLED backlight controller that
shares the WLED5 programming interface of the PM8150L (same register
layout, 15-bit brightness). Document the new qcom,pm7325b-wled
compatible and group it with qcom,pm8150l-wled in the WLED5 brightness
constraint block so dtbs_check applies the 0..32767 limits.

The compatible is intentionally not made a fallback of qcom,pm8150l-wled
even though the programming interface is shared: the WLED block sits at
a different offset within the PMIC peripheral space (control/sink bases
0xfb00/0xfc00 versus 0xd800/0xd900 for PM8150L) and uses a different
interrupt, so a device node describing the PM7325B block cannot be
correctly matched and operated by the qcom,pm8150l-wled compatible
alone. Per Documentation/devicetree/bindings/writing-bindings.rst, a
fallback compatible should not be added when software cannot use it to
match and bind to a device and still operate correctly.

Used by the Motorola Edge 2021 (berlna) panel backlight.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
index bca00b774bb0..18110766e292 100644
--- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
@@ -25,6 +25,7 @@ properties:
       - qcom,pm660l-wled
       - qcom,pm6150l-wled
       - qcom,pm8150l-wled
+      - qcom,pm7325b-wled
 
   reg:
     minItems: 1
@@ -217,6 +218,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,pm7325b-wled
               - qcom,pm8150l-wled
 
     then:
--
v2: split the DT binding change into a separate patch ahead of the driver
change, per Documentation/devicetree/bindings/submitting-patches.rst.
Commit message now explains why qcom,pm7325b-wled is not a fallback of
qcom,pm8150l-wled (different peripheral offsets and interrupt).
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

