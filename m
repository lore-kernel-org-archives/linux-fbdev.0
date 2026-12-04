Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420858;
	b=eDb0Iv6hKjU0kyDm6eihZwyTpVB80BdK7Vsque923vsKFIZWOLR/m0I/7J/VENy5byEZ
	 SZMnl/gae5qiJxp2IPetJ8JRQfQ6+pYRGQHHiLNpSPXIKuxFWmyOkCTrMr84mQKvfLOS5
	 j43aNNAvqOqCuxr2bjOycCSZ0e6JemXC3bW06uYbAgucJRHleZnsLkDCug+TJAwulLBEI
	 580JllbXNgFdeOUslvbm+Iph19j9/PdTlsLi0up7yQogDl1VJXXi88JhMzvfKQYGezwQH
	 6paegJaD21WyPZ6SQwSbWt+/LMaQGXZSKVMkJTy7juWRzLummyxvDH+JWWHL/qz/JXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420858;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=;
	b=we+jx2a+JumlUga7Q98XuRE5aTkGtUAk0/h/acUYxvXQLg0R7VMQzKro9uuxb0os2hUI
	 pmMX/BssOnmVGWfKuoKaqQOSFYg4wgS+5bgVcXVt+F5TnIsxK7HCarVAwD4T3EDTtEhgH
	 Gmn6KtcIJpdoSNwfz3UnGwy/9zi6DOyKT7LUpar7pWZ5UU2Ai4EHOM9qJyVyoCJ7YbtG9
	 QDcuN4m1NFmtZFSISeZmqQCfZtEN0RJVMnTD3On7fv9YH+7hqLlwjWdSJFYhNOFsFdSJm
	 LvHVwxkOf/Ml44YCIMXt8MM7yxrN94h+8ysK8Zf/SMrTjw7CvpNiQTZNodRxz9KFWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gFQKL2fw;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37CA606A338;
	Fri,  4 Dec 2026 21:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gFQKL2fw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796420857; x=1797630457; 
	b=gFQKL2fwiujRG75xRi0keB+JChRFa45UbC/C9unwYEfmPU7xqbrn+XFSOjQbSL92Fo7cvh9gMh3
	M41+kjtjj3qdLvhCqs9UC4FcUqhrSGbi1bQ2YWkzLZRY0oeW3DuoUAMov2+sqYwT/Gaw1CCQDrkFP
	DBWK3cqB6MRWjz0pgr2dMJbv37CDzuA7Hd6ZP+c1mxIiKzBRPSEExU0KNId8XliMueZI4AArW30kW
	EKRlMUxDobbaRTmpq2/GgwK3BgrdAlGf7f4XD25biTGLxyVLW2m5S+ELirtGeXFusdvU6zDf1mc5z
	dd04yNBnTSTTsu8oC6rhX5uAxZ4b9rmFhw0Q==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:08 +0100
Subject: [PATCH v3 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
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
Message-Id: <20261204-bl-aw99703-upstr-v3-3-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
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
 b=kA0DAAoBhGFF+kAo3PEByyZiAGsTNJOjIL6Mo1zD2ouNXOUMvztxrMdQOUVeUfrKT1gcbsp5l
 okCMwQAAQoAHRYhBNjrEJkvRMQTVcd8WIRhRfpAKNzxBQJrEzSTAAoJEIRhRfpAKNzxrocP/12l
 7oFf9Izktrk6goo5A12BkVhz5qpWVCLz02hcyQztc0FOJ0qigoGEipolawDj7F5bF/XWqYANzlV
 Czld3/rkyDnILL97vN/Zm9DiJ366kdYNRO2vPlfQkr1bzyZhQZDoH/HRjr+Biz7h4uZuEN/eU3z
 SEIG422teUX92ArUiLU8JtwsyviMLyFPP9C3JRhSSaxM1w7dz4v7OziiGieOvLzhkxhk1IjfD94
 L/YxmHGdg33QQcRHL6886SV0FEv64iuS245TRhUV8f1w+VSz4Q1yoxBSeMnrQGSKn6V/GR6FVUf
 hs+SOqTAV1LMf+WX+pv20+X/+UrJIJkA5zaJfv1xtBJQN6Dpk83O/lh00EqmvnjtTjLZ4miJw1L
 lxW8sqat4EbVE6/YDd2u3+9Nezfj/2WGBl85Z6L0Hm9iNJQSOMt0tMlOnVBUQCi8lix6HgRAdsT
 xZG0z/QLhtzVNRcsv6Nkr/IuzKyDkswxRiRcl0pwO0LUBQgLqSACh5P5MsGgOAvWlpvetnhfW1N
 RYQ4jXFwvijP+k8LLyoA2sQQBpk5FU/Qx+Te/bR+t6Ga6jJj9HRujGhCcAA+3Qd5jjOb1ytqNiM
 e8zu4kMkZL/ia+kreQknX7MsW8MAr4kTlE0ClUav9iqasCN3O8M4YnwVWsee8CyxVpcIs9XnH8P
 DZo5g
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

