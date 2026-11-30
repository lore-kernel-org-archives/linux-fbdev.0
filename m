Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065754;
	b=ZwAboVtG/T0TciXvAMwnBJ2Koc2VxNJS0CJzMitsmTVWHB61EyHYR86HZ4lQS57CZOLR
	 6BUbkvitVB5DZ7d9NAuKTgulmse9q6vLKsoaOK1NbpgM1C/h7USrclCVvLQ2QGxa/uta/
	 i54jkTzCu9zJPKtsko3Wmuu32A5DNDxB39quprLDcIkI55iehUnj2bn5ZZk8G3nXcHr8C
	 UrYySeGRzV9GZ4NaGuzuM2XY4AbPrcb8IwYN5+FsoInvRi+JBexIp7R7Z5GM7akup7m0P
	 sZ3YVC3rNUpNsktmqIGvFx07UcpofB2W3fua/VeDcDpiMS7YuoFRbuOOaA4+PF7kdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065754;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=;
	b=aANoJKv77RLNsZj62ZA52T9DOcyncTrpGAeU6tlNtKawCu9O5HpxhQjrJognlTKRTnIQ
	 bM8SRCBeiQhqtMlfy+TS7DQQZWCcwsWgoQ2TcY/q3hUQ80qsZwRYbVPXIjcU89XgeO9u+
	 oclMs/BRW46+p/wBR0LSMFx7cfOB/RKCc2sq2aJc20HG51Kv7wgzoPq41kbAkMwFkJdnf
	 W5EMrsGAgPQQH7F9hmTRy/i51OMJHRBKHJ/DRtU98HUKms64MEr+Y8SKq2+0MyeXV71cH
	 TBbVQxdfojNrjekp48l1eKN9htx/TJrtcwza0mjXADo6nDpsvkHQ2Th7R3AZKTPdOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=oHSDuDbl;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDDC606A696;
	Mon, 30 Nov 2026 19:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDDC606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=oHSDuDbl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796065754; x=1797275354; 
	b=oHSDuDbldTE5gdEAtzBcb/J3GsBxKH4HvSBkDwFM57Lc8Z6cEXGn25olSRYeulR1PS3nle+DJWN
	mk9z3LXRsskQxksHIa7tgVR1eVBW0D/k3sVi+A3IEyQlEdv4/jIPYpr/AF+f9g17q6Z3hnxsTYtJ1
	sw6NPSRupz2hFOwdans8CkgMiKv4VSH295qO1DgTiWCpp0CBqEFT9knFdPa3iUA2UjfQ4IWzDgJO6
	eaASbl0gr8cPKS9nMcy2P8O4Et1WTOlKxvciKBfkCSSl40HUGT0Ef88Hgf4RQ56dfUWzsI5ic0Gig
	YUCB8QjkYSC6pXHEjdSeiCjO2gNiSTKgWl0g==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 30 Nov 2026 20:08:09 +0100
Subject: [PATCH 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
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
Message-Id: <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1979; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=J2eTPek+XZSVt5xH6C0Fpkf2b7GTYSl6MLt4R1eLb4U=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcm0SYbwfRIwgm/1QjKkE8yEg7MV02QqGyVUC
 5dIw8Vha6eJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JtAAKCRCEYUX6QCjc
 8SkYD/4vC14FnBJl4DdNs+Lq1HvwTfiEKcbPuUYFDhcxQvCIT2I8ogYB7FS2qPZjKfeQ5MEZJHc
 9/c1Ur4VhttEgzREFEDMlo+J/jFbN6TyvsdUGH7Y7o1p9LAG/qMnE9pdlo/QId+oK2aMKgMsN4R
 L8yGboTvkkAuw9YIfERWjcbFrO5kwhOxNdXi9dAdoAIeO1B49VU0nrMJVOAMfm0Trc0bCh3HFYP
 A9U8z76YaXp53k2ZFVz4EJZekmBSJEdDgu149jjPpb+N99RMH2X9LCNDZGV4Cd6MK6J01oe6olc
 SJgCtwKUdYBa+GyN2EIs68IJk+EfPASzMWNOa4Kek+NiZde6xlVJw7iwqGqAt51g2P/Cmi4lehg
 EYiyvzmX2emsjuW62XyqSwPZJRXn74AnCdirJmqJxRSpXPM1DYb4rVg4jeNmJvahd+cQJNKxBxX
 kIVSikbp1ZdRFo8gHukJEwR7VkR1VnRm3M5TqcWe0bRZioR6RCA2Fa7mJs7SKdwEX0QkjBWpIGf
 mAPV9fZP23xTq8i9UUGtRFClTkmWnyGLuhdqQOVm0Q/e4q7JStjKEuKQatf37AxGCJs0cID/2Sp
 GrUUpAIM4HFxg7F0MtvaGzwFxFcMqki5a9fZ0r6aweChSKaftonKPWptxpUu6boppSzRX+3/P1t
 IQRwVr3EHw2/D8Q==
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

