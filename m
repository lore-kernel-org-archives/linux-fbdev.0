Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431895;
	b=B51uuHqO7vYXPJYfIqJp3nPdkfGFt9wcs0V6LrTDujulyv+js4qXDDEL+Zo0vaIcd+7M
	 gOtkOoEFlTJkuml6pb0TlDKdEmb6II3QIBrZuiv4Yk11wFNvbOhUffNzid82Om2tzEnOu
	 8bPN2zAZEJ6LFRgJrtq7Zn5RzsqbfP0tWB8Mz/Oypw6LdPXBConWjVePcn87XnFQjmyLp
	 yAoAtTFb0igdXSB3EGIg/oY03J8FARsa0XWkCmALf0ijsHOW8Jwlurt28RbxGbgHgZfIS
	 V6CoKjhj8j9vCRlFM2/EaQiS1B6uldVo1U4dChMqI9tW0CO3Xv+ECozyh8ivBIteepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
	b=K6eik+sGggSmM7ovp2mFiulajTEPPta0DHrE4bAykyl207LA0gnEdmFErBsyXCvlpIGe
	 QfuXySqX48JCPIMCY3LfbUiP0RlQMfuBpOPpURqA+J/3HseaiRbVxWtx3qsXKCTHthNkh
	 gz3LUJCVfx38vFu24WJQPeUqPX3degSSnTFC6RxpOSEP7dO7H1JaAGi/nppryAbCYE7oU
	 fpvPpTlgqRW0TRLxw9cxeqDO4tvES6AimXaBZ4kszGQTXOhQk27VmyB6mFt2QEQmPsm8f
	 8jv8PAd56ezbswKpPHtpgbkJTK47tMrLfRHEb2zi5EfPP6h7mReMTeUCKmpsNlIrESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDeiGldx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F3C606A334
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 00:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F3C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDeiGldx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so795510f8f.0
        for <linux-fbdev@vger.kernel.org>; Fri, 04 Dec 2026 16:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431893; x=1797036693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
        b=DDeiGldxpJWFbGHuYVI8a8XcRUMd2mhpYc3vCIuc0cOf7MG1nOi4DRqrHG5iAcbe35
         wsB69bA/DFGfUEr09fyhiHp4yWhjFxO/bdv5wr046fo/TcLmuEKprMM2p6FiWA0dJCgY
         fxbcwBD/TgL9ocYcqDN8eUa7ete1ejVK1+A2eRmmTmoFVb9B2/IGEPsNdjwehBooxY/V
         Gx0S5FCnCIDK7QkqkWyMbbaGqUPISpEPhVhhUrHUvp1gpj6R3jbkUQ6VbLk1TFgTLiil
         KgxfwZC+P/70OZPj/+M9HEWdejLv+uVIJhU+CPscUa3wwKGDXuaZ98xJxeXP1svx5ZD8
         xX8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431893; x=1797036693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
        b=nXLU2cIun90dsal8eW0mBq+vWgw/DFyoEP9wvdyFagxgMcKQnL0v7bW/n2W59xISRS
         4cgq3ETAo9+yKbMYfXOFwgTG5ZdCTTfJ9uZd66JHQooM8uIP4otA2VQ10gGiGuFjTRGz
         jak7CPZQ5TtKBwA2fp71IJEfn09185H+MfuMKvu0mDFArIRuWAFm4a8lAg6uphUQIB5s
         zG3R5wHMhlSvlVekK3Vq1pZLOY3CCib2rQtnKMn25MtBWWWbQ+OM12aCb7GOC+kgc7e5
         AO3Gf0tMMRZSZvqkJHkFovP94GySa3aj/fY1QsvDaRL5hAmDKifUmqYC6S3H04kHZ2eU
         YFzQ==
X-Forwarded-Encrypted: i=1; AL+hErE37ONixTCmFx545t7dKXQC6Ul9lmJzWJYIOpR5K04PFsYqw8luTg9sZsgMHkVNiohheVWxZ3k5Hp6Qsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0JsYwQX7Ai5ALd7WX3iBr5nEo1tJ9FqMK+VXEwpXmsfgQfFAS
	DbKxJn2WUCsXN8XCsIk8KzaTV5bQAV2Z2tAOa1Tb0SJ1WbFuwgIETX94
X-Gm-Gg: AZFdTZfiEYTKiMDltU9f4+7xzF8W6la2mdZo9ZjsRuYWFIO241XJ5RiGo1pidYRtNKT
	6LTxSQaszBNb7wOitMBxmDGbvCPbLrQvPD1sd8CUfvu3sY0EdJW/rL3i4/Fz3YVyMJ96NFXcg5F
	ctY9bEPenCBu5W4DTlloa9avLF4LQZR+Xk1pV3cNkzUjpIc/kfxgid4413I3ayJFG4yAX6MeOXR
	NMMLE56KhRtALNyUv6fPVfI3fPEyr5fBJQY+kP4aM1W5cm/37MZya9uKxsP3OwSh8I5NCa8Kudl
	E+8/TjtY3Molh0ee7JfkmxqSgtQpln/VyNbt+qKnVbTjE6fAYM+L8G8Vv9jHEkhXlMMKcSvQIn0
	nkQmt8rbQjpoGnGjg572iWkm4S+BwdjUj9xD6d6LJT5l+eOSTHMLSQV7gJ5DiXE8VusE8z1r2uw
	34EMDyG0HnKYkPhdSKGeKBySNR8O0lVPiAlM8PAQ536s2XEnMPU/gdYI0ZaKyuu7J7qBgZOLo0P
	bXLyZMR23qK18jjvBFird79cdZ61mJ3Pe/rRnQ/md1tJqbn+F6WQTfQqD7MHT/zsXmChM1SBvNm
	jtLrgcphJ9fMRRR+t8s1F5b3wLMRLJiHGqG9A8KlSsawLQeCjAnrn/WirfAC1glYLt67MCyVU6Q
	1H2wZ/ZWwjlzbIgbAXNUM5ul35wHWaHDNFgP1q9vNHDzkdRHvxxJswDb51dDlwSIodr0TKl+UDC
	Zmozk=
X-Received: by 2002:a05:6000:4009:b0:4a6:d298:8329 with SMTP id ffacd0b85a97d-4d1ebd962dcmr7784821f8f.43.1796431892434;
        Fri, 04 Dec 2026 16:51:32 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:31 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703 backlight
Date: Sat,  5 Dec 2026 01:51:14 +0100
Message-ID: <20261205005118.884885-3-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, optionally combined
with a PWM input.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../leds/backlight/awinic,aw99703.yaml        | 118 ++++++++++++++++++
 MAINTAINERS                                   |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 000000000000..a08da356542c
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Luka Panio <lukapanio@gmail.com>
+
+description:
+  The AW99703 is a 3-channel WLED driver with an integrated boost converter
+  and 11-bit brightness control over I2C, optionally combined with a PWM
+  input.
+
+allOf:
+  - $ref: common.yaml#
+
+properties:
+  compatible:
+    const: awinic,aw99703
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to the HWEN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator supplying the VIN pin.
+
+  label:
+    description:
+      Name of the backlight device, e.g. to tell several AW99703 on one board
+      apart.
+
+  led-sources:
+    description: |
+      LED strings connected to the device:
+        0 - LED1
+        1 - LED2
+        2 - LED3
+    minItems: 1
+    maxItems: 3
+    items:
+      maximum: 2
+    default: [0, 1, 2]
+
+  led-max-microamp:
+    description:
+      Full-scale current of each enabled LED string. All strings share the
+      same setting.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,ovp-microvolt:
+    description: Boost over-voltage protection threshold.
+    enum: [17500000, 24000000, 31000000, 38000000, 41500000]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Boost over-current protection threshold.
+    enum: [900000, 1800000, 2700000, 3400000]
+    default: 2700000
+
+  awinic,sw-freq-hz:
+    description: Boost switching frequency.
+    enum: [500000, 1000000]
+    default: 1000000
+
+  awinic,inductor-nanohenry:
+    description: Value of the boost inductor fitted on the board.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [4700, 10000]
+    default: 4700
+
+  awinic,pwm-input:
+    description:
+      The PWM input pin is connected and its duty cycle is combined with the
+      brightness set over I2C.
+    type: boolean
+
+  default-brightness:
+    maximum: 2047
+
+  max-brightness:
+    maximum: 2047
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@36 {
+            compatible = "awinic,aw99703";
+            reg = <0x36>;
+            enable-gpios = <&gpio 7 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vreg_bl>;
+            label = "lcd-backlight";
+            led-sources = <0 1>;
+            led-max-microamp = <20000>;
+            awinic,ocp-microamp = <3400000>;
+            awinic,inductor-nanohenry = <10000>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..e46fc60bc623 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4605,7 +4605,9 @@ F:	sound/hda/codecs/side-codecs/aw88399*
 
 AWINIC AW99706 WLED BACKLIGHT DRIVER
 M:	Junjie Cao <junjie.cao@linux.dev>
+R:	Luka Panio <lukapanio@gmail.com>
 S:	Maintained
+F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
 F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
 F:	drivers/video/backlight/aw99706.c
 
-- 
2.55.0

