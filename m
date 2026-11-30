Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065750;
	b=H0Yb458qlh/V30fdJo4Y9wzyHj3qLqj1FGJqKdrisujOtssL9y2eIPnRX5pJX11FNlyS
	 OtERaIAP6l4E+fvc/Pc6Bp+nnlDECp/g7VnznQeOov6UTMQ/Mi0VLmZVJIcn9RJl1GKEC
	 4kQa1VzFqkLV7zFN4aOJ+5La16OnlG02tSl4oypt7FtWgtMp7oOjTQkyn5FV5oLZAwfAh
	 K6+yJ//HJEDDQvk77bi/SrSjAIU/M80oBl9esIUNGcQI2plLyL+rNUH4AA8mXBoejShWu
	 dKQb+781njleosIJf0Bp3hENjuZUFDiRG8BVKaGOauzN4Yd3xBbXYbOZX42172/TcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065750;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=;
	b=4CGp/fB2UVAv0y3rv8gJAyfhnbff3S1THjKKL0JC5ZyWAK5H/L5itLMxhdXYyFrXVBSp
	 hN9Mr5t3+SDYU++qNpdkSsH3CXb/J+alkDh5rdforQjAXQNaFByGbkEbyliLvapMPt7Mk
	 +CL/f7yDLJJxSGWMRwwRbf4nfp/vV5GDnH3le1IkOnPhFgDEvKo+OaYARfTe6lDQm0aCv
	 50rNKpVlmb3/5fqfJde1L4aPCGKsM2o/dzF6yH06WlwcM3Utv4bu6Ulj0BFIDq6GGC/2c
	 TkHLb2mN+0o9eH7TvlYsUOBZU2YfOb9SyAdb3FBN95aV6b6DjFKYXgrhj9ORFsHYAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=SVJm1GMB;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6AF606A31C;
	Mon, 30 Nov 2026 19:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=SVJm1GMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=rEzu8oe67GDzeQshNnfKmVU++PKImndI65yqKH/Xs4g=; t=1796065750; x=1797275350; 
	b=SVJm1GMBqob3LVBIfyoL8Tw+/eJr5gwjcyJMokKkj0r3kzimdBXVOHojWk9d+XjDCeuTW/aczHc
	VRe1ccpsd86Tpz25CB2bW4Gg2uI9b12gRmISX5CucRZLfPG4lhAKJXZ9JwD7tZZ1VzSHtCrtEy93q
	RccBgVqkMmuHSkjLNRzjZipVdktmH3KCu3uKZp0xsdkFzV1Ht9drwzsj8IrXeKk71Tj+vgBeKEIL7
	zIFYhrgIrI6lIcNqgJ5PZMXdXLqKO7DMuBWbFzsyoD708pC6nxE/jNgHiZUoejfArVvT5PDAQyBLX
	JtUFcRTYolsUPPlppqSMjuf0yeW3Vxx9XsPg==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH 0/4] video: backlight: Backlight for Kobo Clara 2e
Date: Mon, 30 Nov 2026 20:08:06 +0100
Message-Id: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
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
X-B4-Tracking: v=1; b=H4sIAJrJDWsC/yXMTQqDMBBA4avIrB1IDFjiVYqLZBzbKcVKxj8Q7
 260y2/x3g7KSVihKXZIvIjKb8iwZQH0DsOLUbpsqExVW+sMxi+G1fuHcTiPOiW0taM+UIieIuR
 sTNzLdi+f7d86xw/TdH3gOE41dpkzdAAAAA==
X-Change-ID: 20261130-bl-aw99703-upstr-163cfacab9cb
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=5TTf4njByvKyNJJvquka86HfmdDV2ANWKtJQwzBgEGE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcmnf5B05DiBjwbUXAK1P5B8NOXqLenVFudcE
 B8YpNJ6gKeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JpwAKCRCEYUX6QCjc
 8TriD/9d5ydfRMPlqHtc+1utpZGMpkBmtlPVPbT+KI7PEDFtZrRbKGZpAzvVcw+hZQsBjEYAQ+A
 NUg3+jP1RKmsyc0FELgY+OuKWnXOFpHVkINI78Nln3kKQDuJ8p+NEJ8LQC+gLQYcq6u0DtWNZOm
 a58kxQ4uv1BttAtiDIIQdYv57NHt/4t9uXRG25eS3PI2/n04bLnFBvEQXkdn3G2GmeVuwNGMoa6
 nvsni261kL3XbEiRXu1wnH4vDri6qb4hwqUqv3iSDPbZ18l4FnoXWaa4OUEwA2g4AlkHC2gMXjW
 va+ns884kCqPQNK1zdViFXWkQwjigeUyS6z30DDkfTQxPDRIJ76pMbuTbouvVz2V8WIJWARFx9n
 D1mT4dq1GYRkvmaL5unFa72wP8K8cmRjSTm7HkiK1uf1EYugQWuOrXagfBvko5rjgEdURHyJcHK
 ah8xOEXJl3VdE81/rdlynr7qL/0lKBy98nLGvHE8CKG3/TP0AX6jY8I0MY/dCw8TtTWPGsZ8FNZ
 KeNWbN0D5tatPRt6U1vh8vXZb9gmchyCLtuk+NCL4uPgFO3W7bPNezHQhwWtUNAI1WVo2EuhXcy
 84W/WqRKVb9XEgipgN/Z470ewfQUteycREheIjulzDOzOgOOChzhj0GWW0Cv4J05iDFlSkpAtyc
 rfkFa+xOJnFJNtw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add Backlight for Kobo Clara 2e. It has two backlights with deferent
color temperature. Label them to give userspace a hint what it is and
avoid referencing it by magic numbers. It requires shared
gpio support to be enabled for both backlights to show up,
so if these patches are independently merged, there will be
commits with only one backlight, but I do not consider that as
a regression harming bisecting.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Andreas Kemnade (4):
      dt-bindings: leds: backlight: Add Awinic AW99703 backlight
      video: backlight: Add Awinic AW99703
      ARM: dts: imx: Add backlight for Kobo Clara 2e
      arm: mach-imx: enable shared gpios

 .../bindings/leds/backlight/awinic,aw99703.yaml    |  96 +++++
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   |  34 +-
 arch/arm/mach-imx/Kconfig                          |   1 +
 drivers/video/backlight/Kconfig                    |  10 +
 drivers/video/backlight/Makefile                   |   1 +
 drivers/video/backlight/aw99703.c                  | 471 +++++++++++++++++++++
 6 files changed, 611 insertions(+), 2 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261130-bl-aw99703-upstr-163cfacab9cb

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

