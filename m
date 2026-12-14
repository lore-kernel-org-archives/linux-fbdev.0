Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236941;
	b=whBA7KjpB5Ye71R7QzRgvQxvjcEjXN1ZY7zRA71qa2RARIn0VBA17Tyk65uUvOGAFa2c
	 KR1X9VXDTFs6z4yekIqfv9IErug5/pqQZHQWKXRgsT4T/dRNM2O74J+gzD0kEcuaNIgZu
	 gtk0Jh1JnlN/27uNgHNnPMBXkUFAkRG9K0znvT2yt5R7N2e2AF9Kfe330KK7rqP3ruPO4
	 cieyCHqWOawOT85K0U6433i+Yo0iDT93yY/QT3OGFoGzj2x3g68gZianQPz4ZeAB+Px9H
	 J6ZO+sxQiaATZM2yOPn85ObhjpASQZkPrzJ49YI+fncOVh7+urdkq3X9e7VTwnG5vQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236941;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=u0dL3RBnxVayc0f5pj7Tvvuvg+4z/FiqMq5RtvaBhkA=;
	b=bFlFFVTcxetFKBRV/UEoSH44WlpTUHOh41M0rXw3AXW2ydLvCh7f7K/AT8LukaL4OU1E
	 X7FVB1XI4IlaFTjdsH602os/tMjggD0831RmAJVoE5lE8YFBMT4RjWf+YjaD2rz9xKGxI
	 pk0pFjXs7kvx96mAD3Z5/gDMAK/xs8snKqzwFS6+HR2wv3kTMJ5oOWTUF2pbgzqjLldea
	 5Bqpxl73Hu1IC6QgD9nczgoQwpFLiMygl0bo77CTAWR4ZXxvGhVMjwJAwT1vy2yWEgKrU
	 ++Lxl9aOySQklifNIOvTCroUHKZ8CbJgsr7s4SB04U156Z7pTOFfUrb+9nAb5UrQEKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VgEBqYWL;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AA8606A32D;
	Mon, 14 Dec 2026 08:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VgEBqYWL
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3818ba;
	Mon, 14 Dec 2026 16:28:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Alexey Charkov <alchark@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Helge Deller <deller@gmx.de>,
	linux-fbdev@vger.kernel.org
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
Date: Mon, 14 Dec 2026 16:28:56 +0800
Message-ID: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273ab50e303a1kunm8d6f18641901f4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGBoeVhhOTU5CGB5OQkMdTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VgEBqYWLpLTulG9jM2X7DaHWUGFHSmBczkvn1dnJIUW3oOjHPIIO5jLAbSPKMSGMONVVKacP6NYqWEa8o3OmyTEb3V+1E4xJMxpWWbN1jO9Hwxxk6rQ+XFxJ9wgnMr9Kp9ZtneowhkE2Lg8rhbcY55GSkAEZ6zEAueX5lUTZ1O0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=u0dL3RBnxVayc0f5pj7Tvvuvg+4z/FiqMq5RtvaBhkA=;
	h=date:mime-version:subject:message-id:from;

vt8500lcd_probe() requests the LCD interrupt with request_irq() before
init_waitqueue_head() initializes fbi->wait, and probe never masks or
clears the LCDC interrupt status, so an interrupt left pending by the
bootloader reaches vt8500lcd_handle_irq() while the wait queue is
still zeroed.  wake_up_interruptible() then treats head.next == NULL
as a list entry and crashes in hard IRQ context even when no task is
waiting.

Initialize the wait queue before the IRQ is requested; it is embedded
and has nothing to release, so the later error paths need no changes.

Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8500 and WM8505")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested with the ARM cross toolchain (gcc 13,
vt8500_v6_v7_defconfig with fbdev enabled) in default and W=1
configurations; the patched object builds without warnings, and the
patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
VT8500 hardware was not possible.  checkpatch --strict is clean.

 drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt8500lcdfb.c
index 85c7a99a7d64..d83f85504ef8 100644
--- a/drivers/video/fbdev/vt8500lcdfb.c
+++ b/drivers/video/fbdev/vt8500lcdfb.c
@@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pdev)
 		goto failed_free_palette;
 	}
 
+	init_waitqueue_head(&fbi->wait);
+
 	ret = request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
 	if (ret) {
 		dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
@@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pdev)
 		goto failed_free_palette;
 	}
 
-	init_waitqueue_head(&fbi->wait);
-
 	if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
 		dev_err(&pdev->dev, "Failed to allocate color map\n");
 		ret = -ENOMEM;
-- 
2.43.0

