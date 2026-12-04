Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420859;
	b=ukB9orTt5pFloyVVO77hVAIVR/HNTk0k7JzWJ2FqeRB/MXThCU7MtIpGKxXj4p7pQ+mJ
	 U4PsUheuvxLNyVQAqrF1yoMAumBMHc7dnEipNMa9zrd7L9+aXHudRIGgUaRxz+MQdG2bU
	 gmWTwqfQmyWdcA9pLzj0exZhO4zHmWPzw+OL9T/A02BuKCkU/fOAybM58x4cXkO+D9NOW
	 juQjcDrphmu37tKl0kMPEWQeIawzsoeoWCh6H+DHvWgkXzeJIdv2c2t8BON5n9rqTa2cT
	 ZVr990VOzzNPBanD2ThixkJmlL5M+ASVUCYYtF1XkaDJsa86/uqwzzvQZo+IxzlDcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420859;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=;
	b=u/eq7a7ICIHdJjRtJXG3sE6O2U3WLStrarzqxDXrAbHDUpgCpCAp71Sm0Kb4yH2gA6SY
	 blLnjXXiUDiKctTqNXCIiN/Fnhj86YoWYeEUfNmPuLkAvb3I5seAvnD+rRUqMIiyqtuto
	 KFYVR2vxu+CfRvzjgwxuLvtZ+7Wt2EUa5YcgrkKhCyHOC0WbFen68YsOQ+rh6bldjqKIG
	 0fVA283RxhhllF2V267V1T6Ve6W3YbLR5yXY08rMwAmzRzQxON4qjBELFlbmrqqNgwxJX
	 sPDp7vMTBtikRtauKtDBrL8NCBWRUyWwM2FBfpaKU7zx9f9/kWbuEK9YMhFzq0Ayf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=vxLYsodg;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ED9606A69C;
	Fri,  4 Dec 2026 21:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ED9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=vxLYsodg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796420859; x=1797630459; 
	b=vxLYsodg1F3NFz7i07EDKFNF30U64ee8clN0Jjssr7XbP0pM/vF5QXaPno3qPk4sLwDyy8hvERT
	vLkl3sjEuxsz3BnFp9z17XqeZ/0wG9DRHD6bscPr/ZvrwAkXtpqe5Lzo+7MyH/6N8DZy1s7uoKZm8
	rGpaTW3hpuzVvfYSBFCTu5lMWh3b7L3PT3l4toZ7aVzPP31hHcSN6rz6PGNLu0qs9iVX4avAQRXar
	lqeKkxnezdLgZt20SQEnQ+a0NyRMYcbtxythG0Qizo0ENndaaIofU7l7Lf9P0xMryDLuKy/8T95xv
	41BbsoTErXG2TRVFxELDG3qmWNUnYN4vHScg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:09 +0100
Subject: [PATCH v3 4/4] arm: mach-imx: enable shared gpios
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
Message-Id: <20261204-bl-aw99703-upstr-v3-4-b98b78720ac2@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=576; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=SZDDq+kT9+NwzxJD5Yfr3A1GtjR6B3ouiNUf4z6+W1o=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEzSXViKLV//l9aJOUltJrutALmr43dO6St1ei
 yKPEsj2WKiJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxM0lwAKCRCEYUX6QCjc
 8UxmD/9SAglAOD793kHp4h6ryWLHPOq5DYEbCt1hqMn6Ut4KjY7Kijxbh2I7OJbKvwtHet4vLuu
 GW5v/pZhTcDPTzgB03+m03O9dpYQRaiRyHnzeBtatyd1VtXDsyiI7cGl7gkR4KcYuBjWTVmX4Xw
 aU+n7xye9O0FYnDeIp6tVlvZAKb4EDQ90AgwId/j5dwxh3YXH5LKLeZxQqECsaEiVx1QtWX2Xnp
 pN0+J4dbg2YyehyBZ5Nspevs+OpAcXDHLDm3WmopFQNEbbf5IVq6S3AdhHJFn71xNYogygLgSbA
 lzElTS4kRHZCStHudMSH2ohnjvey7zQDp4gvaPlpuVahGg6PlWH07Q3jdEAKnP7eHviwKWUpTFv
 ziCnYrrppM4vKVXvy8kzMNlSOiea7Iy9jaNFIfvadSZyHSM39L8NlUERz+ZOdXvXK8KytAM1P0c
 A4JINY1gziZRqdVHjuBXv0G/B3PY70ktxo3M0GZEpvkQZp8JhIR7viQ3L15tghDsXMtzUwVpnkG
 mXIV9/nz5YJ+x2j+54W6raB9epNkjC34NWQXy7bQi7LImcdig1udf9OOyu+OJHbNH1R3TB5CdBo
 t5eNK/41kLmCeLEAnLsQWK9J50VDjJ8PeRRhjQzAz+oHNkNIgZNfNu1u+8xPldnODBbFOTT8Zbi
 6Za2buDnJmgwR7A==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Backlights of Kobo Clara 2e use a shared enable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-imx/Kconfig b/arch/arm/mach-imx/Kconfig
index 3f0521c652cb0..67b1e9e4dd743 100644
--- a/arch/arm/mach-imx/Kconfig
+++ b/arch/arm/mach-imx/Kconfig
@@ -10,6 +10,7 @@ menuconfig ARCH_MXC
 	select PM_OPP if PM
 	select SOC_BUS
 	select SRAM
+        select HAVE_SHARED_GPIOS
 	help
 	  Support for Freescale MXC/iMX-based family of processors
 

-- 
2.47.3

