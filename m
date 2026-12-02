Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252366;
	b=vEAj7B3XvJuSnr2YpA5bftBYaJ+l5DZS5VlomitmLWpNkU5YWroVtNHJM6S1FX8EokQE
	 rt7PguNbzGXESH+xuEi7AJLBEjcHC8yfif4H3rsZfpc+k9Mib7T+fh5/3sD6v/N2N/a4G
	 Z9PgiplnUUwY39iiJZJkCsdNHyiYmO3SfTukMUIZvu0wDbJ3Gm4XEeEbzB9DzeICWQ3zR
	 +wfro3bo+Iw2SAPWjLnK2XVr/6p3/43ZENi3tsOtiqTWsEc15EvpPAgygqgxt/8847H/a
	 YVyF5JTdwHuMpsrMIjp/qjk3MKR3yoRqnzecfH2Y7Po9BdyHEI/3o14aIWZlOXiyMAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252366;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=I8ERtj1cQVd2PtqvH3ubBXgUjeuHb8imH1o8gM3Koag=;
	b=fYsQUKbw9K44K0ZmcH56uglwR6eO4TKWJ8uajRLbm/Z+AyefoRIob0m976fXp3xJ0vs1
	 KSID4qBGTgLAtLOgr40YU3L27FWBWwZjcfn4C8S2WbO/iaoholdZzYSqD4gF6WnNt6RF/
	 Rq5dHSl9QxVkV9pckxT+ioVFXKsfhGew2a2U43RXVL23XZ0yfhdFKI/3+V6ZgpjZOjrRH
	 3oN+A13TUG04mWRqm5EgDedoeZZ0vj6OlwAx9J9Qs+X0o6U9rD49VryrIRF3esL/ipkxt
	 IT2qN+tGGEffJdkXnuyTLT4xpX4Lp9GhllrHzrWeDLpxu3u9EPP9raUt3f6+jaAaugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BSRS94eH;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400E8606A685;
	Wed,  2 Dec 2026 22:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400E8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BSRS94eH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=I8ERtj1cQVd2PtqvH3ubBXgUjeuHb8imH1o8gM3Koag=; t=1796252366; x=1797461966; 
	b=BSRS94eHw5yn18WBzat+1cx9+R/gWG8oDuhbS/kK3be0okBz1WudCZVethxnEn9jS1bxo7qvB1I
	geCHkteBo8ylDjGAci0Kv0gFvfFVp6GeWyOSqbV6f1htOl7sSrYexbO3AXbGzT68zUc+fzZWtBRMs
	XUXzVG/HTOwihEfI+L1br7rX9h+7ha9mROSpIscrXg990uWCzBfBQSG0ina/8V2/661fsfi4hqyaV
	Cemslu2Dw+AM2WjJDdrMrYAZLGJAtIYEIRA6H9htkZQ1V75DVCm7inLN/BdsfHIcltewMuMNpCHMu
	rH7bCCKnkKputt7VonfXbNZxHuEDm+hmRUeg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:36 +0100
Subject: [PATCH v2 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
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
Message-Id: <20261202-bl-aw99703-upstr-v2-1-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2951; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=trYHONCjn2yg5l03mvGRbYlA2VMHYdAnk4cLev8bQ7c=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKJ/AHI/tiZh06fYeKvuSdKXWDYwoNRuj9hPm
 fqowsXrwy+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCifwAKCRCEYUX6QCjc
 8VCvD/0bzK42tZSSS4Y1G7D1eKNLE+GejAz1zN139RY4zUTUdjR6qBvYahulTMXp8okSEkRdAUF
 SeC2bGDv6z+ab+geVzK2rzB5CgQ+bfgrdrIhWnMfG+DFIh3hVCDzcXC8eOFmTYFFk8aWo9e8VUs
 8v3r621l5q/gwEDyv9mHVqZwmmcxyo0nPDqtsPfrJgHcniFRmJX8k+x3f60CyzTtf103M7OaRXA
 xEsxrgHAt3vOYCrx6gChFj/PYwb7Q/jnt8+pKDr5EWcLP3TFm0h6o6r8qurf0Ao2puHG6WBqm+D
 XBF8IWwyqRcOen3PczW+kwlJ3DumZP52UhtrOpwwf8Sp25CIaCzt8p1TJxQa6pOHd8Htw0a3itN
 5WoX4rzUxwRo5GoWkH+J83Zo8CCFOlPHBEt1pP7IG3nLxqEy2Ctoe7i036GOWWF/kMEWiCG7ECa
 SNS0zv4YxWafjNBP4ee4hz/8qTO2vhVF5l/QFglViPOlZ8mS9pYvOIZLnTaPFhF+XXHPYyDEZwg
 L6ORN383YFQu5ksBxbEVRYbUEt+uDRBOGosU0Z3V1sEZqQmj9IZ+LE4asuh9spq85VSYfMsXFXS
 TJzm/bt75atcX6QHU1L7GPKF4k6xEWvBZ2lawh3JiGhXUDo/dZoKAH4ZzkzwJYKwTAPItt/o5ug
 pzKkQlpma8jvutQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add Awinic AW99703 backlight binding documentation.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/leds/backlight/awinic,aw99703.yaml    | 98 ++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 0000000000000..07a0149c6fbc4
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,98 @@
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
+    description: Overvoltage protection
+    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Overcurrent protection
+    enum: [ 900000, 1800000, 2700000, 3400000 ]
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

