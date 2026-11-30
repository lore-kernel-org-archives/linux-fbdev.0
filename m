Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063388;
	b=BHcw3atxHqh809RRYFs7netL7Af6C2Y9UGOhDYBTyVgDC32Xq9RUFob3usqYH0nw62dx
	 hapzielLbZk68fzVgrBKDc3bXUuDUIA7TdH6qyAk8zuXju+n89r7i9u8FxcKk/ATt4puj
	 hHw4QS4uyEQVbV3V9VnTd8XS50w+QNW1q9F324yPZpHPgJFI/zFgCP+h1ws/mAtxjCSwi
	 iP0j7z1Ef794mCh+ezBwm+mXI4iJyIBP5CtKp5JzakUwDIzdqukzOH11jrIj4jzJHECPo
	 /OlZH9OBUHp/2igJ3O3s9fpYNEXC2LOKH79l5QAyJDSsKPiOG+lzZ0/jBv+dQfGYmUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
	b=2DYNHzTAbnOdcei9ECNw6io1FLASrLNfDbimNKF1M2+fAcyGH/AT4hP/x7NWfZAzGUsG
	 jX666/xW9MzBWvO6WrVTzxECzKzv5a8lRODbYKzTlT/KH2jC2I6aHhUwJAlzX/0Ou1Myt
	 IzoOOG/W1MTpWxYMDxPtBOUL6u0sg999aCx0C6hXHczV9eM+P3KpeXuY6AZZYbvOKO3zJ
	 1upn7sEyYKcawsgrNB/tAtKEp5j7mPuae3OudpwWGMfKs42peYzsdd9zc8qZc7n4FvxlO
	 dqM5vEcj7a6qvVsUF3VbQsNHa6cIhxJ5wMo5cMVvL3P+R6K34IfEzBqEjjkNUi5zWQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0f5mxZ9R;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55342606A32E
	for <linux-fbdev@vger.kernel.org>; Mon, 30 Nov 2026 18:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55342606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0f5mxZ9R
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so14660071eec.1
        for <linux-fbdev@vger.kernel.org>; Mon, 30 Nov 2026 10:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063387; x=1796668187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
        b=0f5mxZ9RvD+TcWn3840kp9RRc/tglrgPjyaCFK9igwtooBRiGgY2Oc6dJRbk4WU7DK
         CSapYiE34EGU4FClX27VFb5Nf1K6a/QRXB2GBhYH4jsutiYiG7NgXT1aXESJEhuDhRo2
         QEcUNWxygVlUCDvCyHolJk7qa/G3cKWbQ+o0G4ns0ze7+9M46pqCd0JjlF65D48XC42T
         XOY5fg6rulD6wrs+59zfVomvewLSEnU5vJz51qY1JhPKh4CGue+d1/a0aNRHs2Oq22vk
         4NmgVEhcC/sGMo1GU/t0pY4LcsPQn0jnS69kSNwRbQxhYIrsavnZGJXLpz82HyLuoVK6
         RgDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063387; x=1796668187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
        b=BDmmMhGUQGQ1UKRcUYvi6U2HHkuTBiuIQE/lh3c84OGpeEDj6p5YerEJnzzuXpunje
         U+2UySRDxPyoyPR/LI4s/5f6uf/Traa9856Is4OIFbH5i0T9L/HlbmxDf6qMjVgLBvQ1
         9ny8gOHglR66k2sm/VcMD/t0kDKoUTxV7fllTcpjPYi+VbMayh47hUoXb3LE+g/NYrUf
         A+1TeZ9bbtZJUZIo7U+OIKhvFoExJBSQ2vH01PLrtUt5yQcjJEo6pRT4bCLRXoW3bKfo
         Nh0Z2ytp1WP0+RgefNLbDuxPLTKKnpa/QgARtIHE9rRulaKDmg07rN+E4mhW6rNLrYWh
         GP8g==
X-Forwarded-Encrypted: i=1; AL+hErH5T5LYszntEwVLqhoXI/nm2fM4o/LdtB+5dr5bN75Rmb1FAblD9ACkgC/R5hoaeIN/qcSdvedfDHj9nw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OaUzjM2ustyRHYAH5X1oTez11GOdhFr/unMPEgBHUYdhuusOW
	reB1a1wSqi/Ci5ahxIZ2HpygoLotleu/5W7xHrAscZOsnn5nR86gkCX3
X-Gm-Gg: AZFdTZdWHeoMNdekOHCc4MBxqjeWRBa3SCISqCx+RqZdC28clMqVo+DBjJ2n3nujmhZ
	h1fTndl999U84tVswvpBqJs1hgON9n3WrKsDHSlw8zmw8RRuiX/bnw0OQhH3vKnEguA6OqMKJrV
	c4ZwpA6odsXu0Tw1ciE3IPVtf5hbQrSrY67/RQtBabDUNADpPucTPSYbMIhg8eQ+pNCibpZXVAL
	cgPdPYFvWoMcY2+KQjuBnlFlbUOPs/1HsWEhSCCtEdKH12JbB2xDoZFoMmM8nFxuzG4OFNt0Fak
	zaXA/2ItLSI7orlWpXJe2Lkqyrv6QRJAu7dmKmKZE0I1PNuD7/bi3ZWbWpb5BN0VtejyKYpBtVf
	6F10eO+RITdCdOnAn5TC+j+gYsLE/QyiX8kyeBP2nMM1+eBFFGGzTQqnbMDO4HX3IN1WVXruXZ1
	iv2F4qfh7ySGMgNO5hPUoy896fjC5eODga9fhdgL+P9yhIE54IrYtT2pc6ZbvmMYpYF2nUvve9O
	tF2IWXiYxrQ2KabGSSsSZoBFQWXlKxJwhUJMGz4002AQHeYZjoDld2Akol2F3DyK6UnOJLQX9nO
	NUjqJwgcSvOOlfER2RfB0fPgC108hZyxnHi55Szs
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id 5a478bee46e88-386aaac73a6mr25462222eec.26.1796063387363;
        Mon, 30 Nov 2026 10:29:47 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm127684682eec.11.2026.11.30.10.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:29:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mark Brown <broonie@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: replace udelay with usleep_range
Date: Mon, 30 Nov 2026 18:29:13 +0000
Message-ID: <20261130182913.247536-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Replace busy-waiting udelay(100) calls with usleep_range(100, 150) in
write_reg8_bus8() since SPI transfers execute in sleepable process context.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..edd467c6b 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -210,7 +210,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	}
 	len--;
 
-	udelay(100);
+	usleep_range(100, 150);
 
 	if (len) {
 		buf = (u8 *)par->buf;
@@ -231,7 +231,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 
 	/* restore user spi-speed */
 	par->fbtftops.write = fbtft_write_spi;
-	udelay(100);
+	usleep_range(100, 150);
 }
 
 static int write_vmem16_bus8(struct fbtft_par *par, size_t offset, size_t len)
-- 
2.43.0

