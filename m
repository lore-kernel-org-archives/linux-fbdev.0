Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252365;
	b=RtPCPVwZaEf+dk7SowqK9/B4PPiobF73fXumCdrqrV9ADZvTPMrJeJ/zXf8usjtf7HUL
	 vSKvMu9BJew0VC6KbbFSThDxTcZjJaSBKYpP49bF1XyejSpaMi3yNl5PlierQsHw3N5Dn
	 k8PdTUH0Vj6TKC3u1RkyAb+IdVDOtFQUgxHi4sDNXQvD9Unvmn+Ck3qMqSdVHApkjBsmX
	 YLBEMIykQj1kPzAxK+QEms6g+l3C6boKAUXAHgrxRwUmLr/2va7FiFLhU2B0Mha0XY24p
	 7WcYx/I7OnPwptnltnJVhlzTs/+OoUSkks6MkYChdYy8G+RpPKXarCNluHuUMqKpeKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252365;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=;
	b=foSOnJ47dXZUi4AU7pLqz5YwJA48phrhMvvPPJR3Id+aaneqqssJAdoS5eGItIgYEV7h
	 lVWDK1a+Nxx6Tpzzzqgfvz4BEfkRBTSJ9pX6bTVtDAU3hP9rjoVe18aPja4o3B20EjvZS
	 xfRBPJNlkg2wZjj1B6nNkccA3KnQfZtalhUOGJR2zDd12ZWzfO1dyzeUqyG0xm7kNvcB0
	 nFea/0TBrBdtOGvrc89vR629edqR5JSAaAYllFmXmtLidrOTi+ZC8klfNBRocnol/lBb/
	 uDGGUbx9VBgcvtX+HHPMnLxTN1CbVQ0+zl+88gQtBo9SFlKLTVGMatc0bPC6x9q2WFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=LYNHAnqa;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B4F606A32C;
	Wed,  2 Dec 2026 22:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=LYNHAnqa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796252365; x=1797461965; 
	b=LYNHAnqadbOqNYb9nu28PfQLsrAkiai1gUuC01WGlkW4BENOQZBPRvAhsIpWPAZEzOXBmMPQx+N
	8KAUwxith+sdbWwJQU8r/eGagleu+kVMfEWJ7TWxYZoeeYoZnxbQUzniskZLOxUxNxT/wbbzwdOCQ
	rsWVu7AbMLkI/Tu6GqwvtjZmFTRbwRXL1rDlIEsj3ZkLl4dpGoXWMezFkna5viz7ds55LsVkWF5hl
	LVL0ai3nqf6KOl+xPzNe6Jse5VEWoSDObz+35Yb8hX+B3DZOAV9m1UiytsABrVzcyYj0UPXxlQ3J2
	eIe+F12/hk3fhUWxHhThO5hj2gG0qnai5Wyg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:38 +0100
Subject: [PATCH v2 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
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
Message-Id: <20261202-bl-aw99703-upstr-v2-3-cc41570c0404@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1979; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=J2eTPek+XZSVt5xH6C0Fpkf2b7GTYSl6MLt4R1eLb4U=;
 b=owEBbAKT/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKKGZqxY3k5At79J7hGaHAqrY7SKVQ7Id68Tv
 jU9shG+uEeJAjIEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCihgAKCRCEYUX6QCjc
 8TusD/dvyQwgAme5CblzAhICVvOXDcjLXD9TspY4fk/90FuJB3W8H3wDD3hinGQP/ThhRGA8h5O
 6dZEwessvKcvmr+IIfgmjAmfbFeprHkCyj2bjWRei/JvwcDFg0TF34mikafsFJ7kvdxsDFmjdnp
 PrD2smAwi47W7BMOOoYycQKb99dWIKxtQ19XVEZLHFiOYcbHOrh7xyJJBgeeaWAXQ51YDpTjpgY
 /osFkrb7RoojjWuaJM++AJu19lv+Sgn4NNfb51vMQIk/WSB8kCKqSAHdcBXPonNN5a4qelT4Qyr
 FcLM43XHj2QYdRgPxImirDDIkmBuxJp1dxwJSWBeY/pXkylNWi2ILd6B1dYvPMwykTmKwPEjmmz
 88eFyh1tB/H9U7iZUJN6lFfLcYU99NMiE6tLTqlgFDC79U3R+BOngIyuZ0+dD5WGDgWc5aLI/S3
 f5Bnm/Z8k2oH8VTc+RkxkfggyXjCusFnijebG07Alqnqp4tYtvVGM+MK/AEEwtxugaNW/GgGrbF
 v80n46QRyVkEE6mD+KdRQBaonxqgdhMobDSD1SIh2z237vdjp8hJUY88HFM7N8kUg4+wdPpFTtq
 5WnPTBty7wciznVKXjTP/F0rK8XSoUKgSXYlSQ5PjTcYe8Dmzzv2pTRwSPLIfPNdeIAhL9ZE9C4
 k0bc+atJyknGk
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Describe the backlights for Kobo Clara 2e. The device has two backlights
with different color temperature.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   | 34 ++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
index 6f2deb366e029..6b60c94e21579 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
@@ -53,6 +53,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	reg_bl: regulator-backlight {
+		compatible = "regulator-fixed";
+		regulator-name = "bl_power";
+		gpio = <&gpio5 13 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <20000>;
+		enable-active-high;
+	};
+
 	reg_wifi: regulator-wifi {
 		compatible = "regulator-fixed";
 		regulator-name = "SD3_SPWR";
@@ -80,7 +88,18 @@ &i2c1 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "cold";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 };
 
 &i2c2 {
@@ -90,7 +109,18 @@ &i2c2 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "warm";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 
 	touchscreen@38 {
 		compatible = "focaltech,ft5426";

-- 
2.47.3

