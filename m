Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065755;
	b=W7I9CxhgIPXv+mnOiWbYVVrtt2dNyc1nVUtBDpYOM0V3gwd5V/8V+XUM46NER2eyDgi6
	 fm60cpoYZBYZDCvTb/hPQWACDd3ub7Sh7lz/89Koeg+PShs6ETS8Qn4CtItuVK/XpgxnH
	 1ardKedf1XC3O0L1U1VY0OX7Ws7ov0FYpDCpb3x43mKi97wHWIJVz6Pb/uC2jAQSq5M+D
	 eRlExYb6pwIbaDxjRSlXw6jFgJ486bH6K0tHJn5ypPo9RmXSDnONdT2VKVymVSZ5CEgqZ
	 Phi6OW/lQ6Awb9Gxx/oAGP/Z0PQ6zuuPH2WtRO7HPyX0Nm44T55cQe1yyMpQzg9q5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065755;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=65rk2NsJQadEqSbkGi8IFl6/a8XXQS8OLPOoPxqekWk=;
	b=QXjdt3N4Cw6ly3Eykr3eiWYa88/LNERJmCpkTKUs/FqbVDjJ+dKUMIFTVcQgM/MOzNNz
	 iEP8yq3Kc8W/6PK6P0iUXg1mb7e2b6dtXKXKG14E3BcvgBCecj1+fUjUMMFlv17enG1Bk
	 QjGFXhcHeBtWYEpUkleEDIqzSVjJNc72ka/iEErkJH9/EsptBnoDTWN1YNKd+2MIVxKEF
	 nUUvMzniUOlqk19comNxPYgXpyaHcqy0Csq03+jIxUKo0XcQrbrO9Znk6dAHjecpNyQJK
	 yCzUumBT9Z54dfztr+dKjdrXLMPjN5IHT0Ld13XP+igP06U8xkT1lE9l86R/oKBWHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=XKKxNRnv;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDC1606A695;
	Mon, 30 Nov 2026 19:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDC1606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=XKKxNRnv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=65rk2NsJQadEqSbkGi8IFl6/a8XXQS8OLPOoPxqekWk=; t=1796065754; x=1797275354; 
	b=XKKxNRnvdNXj4eXvgs68xwym4A6TPaCbxV4qn2Y3L0Rz3ezMN9/uDidXOe4gaJQKGgdZTgzlqr/
	CKlj1+8ivpiBvdmPo3eskam1AGWKSDXlgtwsPGyGZy48kNnwd8FgB04byIUlPZMSmz95tsCtG0t64
	GlEV3MSw3VOEL9Gq4dt4oJuESeJJabgwAXmeCiRY0WpHkVAwVd2NjE51rHyKLmGoSCnvXShFE7zB4
	WIgOYoiRuA/LhaCSruR/mXUOi5gOLmHcOq36Pw83EUKHvCslN6E1/6LwGI95/iQhK6Y2rQCyTSFgz
	t7xxjrvm11SDiIvKM8jdk8B/yXOj5judOcag==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 30 Nov 2026 20:08:07 +0100
Subject: [PATCH 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-bl-aw99703-upstr-v1-1-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
In-Reply-To: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2865; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=Sq3yp8RtGhW/yaOciqJAtR84/nAu5GSPhwBpVrdSJNs=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcmt4Wz5BjwYJjV/tFBqTJwFdXJ0MimlZyvQw
 LT5Z8uFcQWJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JrQAKCRCEYUX6QCjc
 8XjFD/9kN8xGYKqLn3V/0lOBQiUgTKoJbv2VDaZiTJm+zXzuJlu0v+XWyzZ8YCZDEqX5Pes0gG7
 y9By9xFu/GlzfAV7XMxPgYsKiFPofiJkvx1GawopaGICIXZR9sU0clUoybaitz+sCSONDA28CUA
 XEp/hRUaaeuPAzqNmJOlZzbmPcihTN0P2f7sTNIqOa3gyzFj7ec6cmP+noO7L/pShZCNUR6GT0O
 k/g1A/4IepZ7wNG0aPpMwUfkNZZVIYTQgb4PemQFr9g2rtbSVeSpQXiOGZ9uVYM3jroa35Mxo1K
 6tKyyBRwfJYvCLFb1HHHytiswAtSP3YoHLCdoHhk/pyFwerkjD9fsHU3g7mu0qaP7TvCmGsbHu2
 +bh6XeWf6L4z/54GJtaLD3wJr8wb5tOIJeLEFl4SktFuFXWG/pYO3XotdHdiiL8Zvhq0TaNatA9
 PVqoFY7CO4j+/mEG7G3iF/o4Kt10GqsrjvoaP4VAF0rKPBP2ziDpEm+2Ga8Y90iCzNiP/HhATTB
 3VqejtpTP7jL6MnacoiHtFC/ee/uxQaKEnba61pFruBI5GcUw1ETZceyQT6rh31idLPIhI4UV0e
 ylbJXHdCGrTbencdNtBZGWUC8HQBokRNup1RE1PVy2zRPrdz6UB68KaCDje7EfMlTcIJQKgOV7N
 ovtM28CRUCOsqQw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add Awinic AW99703 backlight binding documentation.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/leds/backlight/awinic,aw99703.yaml    | 96 ++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 0000000000000..74214a1760622
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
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
+  label:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO to use to enable/disable the backlight (HWEN pin).
+    maxItems: 1
+
+  vin-supply: true
+
+  awinic,ovp-microvolt:
+    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
+    default: 38000
+
+  awinic,ocp-microamp:
+    enum: [ 900000, 1800000, 2700000, 34000000 ]
+    default: 2700000
+
+  awinic,inductor-nanohenry:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Inductor used in nH
+    enum: [ 4700, 10000 ]
+    default: 4700
+
+  awinic,iled-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,channel-mask:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Mask of channels to use
+    minimum: 0
+    maximum: 7
+    default: 7
+
+  awinic,map-type:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Map type 0 = exponential, 1 = linear
+    enum: [ 0, 1 ]
+    default: 0
+
+required:
+  - compatible
+  - reg
+  - vin-supply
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
+            enable-gpios = <&gpio1 15 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vin>;
+            default-brightness = <100>;
+            label = "backlight_cold";
+            awinic,map-type = <1>;
+            awinic,ocp-microamp = <1800000>;
+            awinic,ovp-microvolt = <31000000>;
+
+            awinic,iled-max-microamp = <20000>;
+            awinic,channel-mask = <5>;
+        };
+    };
+
+...

-- 
2.47.3

