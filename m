Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065752;
	b=FJHqB3/pKQquvYxmGGkurLKWBLOyIPmornDQcAAPK+ado0bk56vr/r8npWzvr8zUYM7f
	 a6iVUOs7Bc3Pa6Bhn2DuVWppRuuL+snRCT5dekgc6ZCLphWEWgWSYlYJRoq1ZzYNZCwJg
	 faz5GRZlXP5voCPRI27GuEWL+hHpBxqF5vtgYOFc0qZJjypFduLOh5BbJn3aq0MxOdJgs
	 J1RIQ0pO0a/aEMPYyszfx1CX29j/UgAqY7YWZrlZayznmuQsF89eOGsKPjFunc+ABTpsT
	 V5C071JVL/BYsn83TNMEgurkzyBs9Snm3f+gc2DGSQ/d3OgAe/wIenJRiz2QM1+Norw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065752;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=;
	b=fBmZofaWke1IES8dLOBXiwSjP059rT4A1fYLF0FsYfK7d15DYNBHzMv5pHej6TIDF5Pu
	 sdZMlkfVa5chQsu+QZk7kZCTU6gfWHCtiF0QHft6dY5KSrC51bkcpZ8re2ExaO/Ts9vMe
	 JIchIpAGLo5C8N/jCwP0wNmbbHuS5MD/1c3WTZGXz7mX6JQow2YHqsE6wOtPz2n0ZAe9M
	 UCyjUVNkywbunh3iSwDWki+kO5NigmPLtqz88Y1WlelP8FExY/M2A+YSwH2mh5HIE8KeP
	 I2pNcZXBA4+Cj0IBSJNT7ogGcofK306dbC6KU6k741kjgDgASXdydxUyuFPXZoFy8zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Ub2023RE;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2147606A334;
	Mon, 30 Nov 2026 19:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2147606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Ub2023RE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Fsud2Lfv9JtpSZrJB1riSCrWC0Z2cCSZyyj2BZeFMZ4=; t=1796065751; x=1797275351; 
	b=Ub2023REFaRBCsfySb856PsvPR5U/XjTEK7ad4owBdNMFBYpFdN/j2GetFV6mEDKjJPFQgGem0W
	GwsU+T2DOuoqTWC4MfhJqWzOT3exqJpie/ACnL6jkg00C3HaCkTiVlD1Nn9giJiWOoKhhh6hnvO2N
	boq7I8f6PVbNjE1r2uYDU7roo8ztBVNvY6k4sAahffsT6FGNywj/4FLzYO9FGhvQjbz6HIPpQbWAs
	6QOCm2DUhZlOW2RDWPbhqViXnQHbT6vMLdbfeOVJYkuY6pAe/EW4Dna6pn0RhgWDedST1cQ+xKcIJ
	JU5GkPzIvvrKz24MnmHJrcURBKW/jWNDlnsg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 30 Nov 2026 20:08:10 +0100
Subject: [PATCH 4/4] arm: mach-imx: enable shared gpios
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
Message-Id: <20261130-bl-aw99703-upstr-v1-4-986a15505ad7@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=576; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=SZDDq+kT9+NwzxJD5Yfr3A1GtjR6B3ouiNUf4z6+W1o=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcm32vWl55BiblM/uvKPi/p4Vhw4jeSUenJoo
 qLaHn2ZFL6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JtwAKCRCEYUX6QCjc
 8arYD/9fManRCbqjv5v8jAH+Rm0oOtUqhbf4jql6y+82nZuZ6dG9OzfTAECSYrr1xSdnRhmIZHt
 GrSf4lfx9BQXO6Wuj0OOXqy+B3mwSm621X3ceX+oEwvzCGAHXSP2Su7YMP5IKcNxkkk93MxyC62
 YUAliOB1IzM8ao4t0T9Xyqy47zZ6TBa2NcKYflKmuW0EPXNQMRnr5Vhjn9v5I1AL2syT2k6znOj
 ESRj3SDTLY8LyfS05h8Mb6g4O5brNRxsZanjk3qTDaZkxsu/l6ybJlnrdcR+rEZC0j+Yv4dcQle
 qYYjRDUFwEPnL3nH7+HlXLfQiXrSS+b5RjdOK4uLPQohF3cuQ/RJ6H3tW7lH7VtABGdF3ctqABl
 gysP6br3vIsIK3lW3YJOHJfs9OQCbq9YGrRE56PNyyM8H8DJ5rIwyLR7mTBGdoWxxVnhmlgyB54
 PMfUjJsGAD2urPbfH/mt6bVv9welFWTCeEZYyDKhV5OuOxe+/cuxGu3NsJY4ThrFR2AIS12dsQa
 0J7fL4OzyyOJGfuj+0sXMLldUHfSLBdLKtrzsCKZ5+gdKhXPNU/RgeVs5gjhvfbgOAvO2j/KMfq
 4K6Tdf6AUG/MRIrTBpgN1Cs6TmKXjLAdiuSPG7dKws9c3TbAROAn4Ukou+6aPypXqqPpUldLsFA
 Y/l9R6UW0o7sRdA==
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

