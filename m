Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509324;
	b=A1mMF6xCGhucwjYhJki9nQbkLgwjT/HjOTNw8X299Q4roA5R2XKESyTtOxaPsio1bQ2M
	 Vi5XKfuFLIyRtfHMA+R6PX2yV/tteROmxlC8t+xxurmaH+GcNMJyW9cEV/3F4DpRXQ8d+
	 O6egT6KWy3iQ7LqzuBiEQSQKACxNXrA5kc6KVCFJcDXQo76o8b3A4QUnMp8zJH7M9eBVk
	 P3GEV3fa2+Row/2MXIpHuoJYnWVaS0+MCUAmFn61lcH4+ojlN6D8QBjJuESVzQ2ocsIGW
	 66un6spVbyoRkWSD4t6vp3q8gBlZISMJrEO4XaWRSkiEX4tzmLROQrDI2XIxhSjjgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509324;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=6cH6FV84YqmN/T3tEPeNUqKYwM8iCfGXw7WW4h1kEgY=;
	b=KR8lOS+mzBPuygyRqVNHJmxRTpN/HdnKlexY6ua5A8zzZhfGcVnVxzH6FUWHwPqLFRiE
	 wUWkqXsDCcBbtv8OoQZf2tW1I8ugiFsolyFO25dsab3+5Rcl1cIhsNVMT5QmmxxCeVL8j
	 apUl33KrvKZ1VHQnOi2xMLx9PzfX/jgOA6oh9GsEFL7FLHaUYtTk8kKCADGGcHSHSw0Oy
	 swBec79eVgrh/LSCJg3OlHg0Y3tFFXEIPDv6Lt06IfgVlIE8uywwDrq+ZVcPYjVbzFNf3
	 p5OZduwxUAvrbbe6BMU2xOAEC/8vEtW9PJ9sXUh5nhDHwDkgtK4n/ekyn9PBb1CLu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=xOGGApyh;
	arc=none smtp.remote-ip=80.75.33.8
Received: from smtpout00.a1.net (smtpout08.a1.net [80.75.33.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A27606A31F;
	Sat,  5 Dec 2026 22:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=xOGGApyh
Received: from [192.168.0.2] (unknown [100.64.120.221])
	by smtpout00.a1.net (Postfix) with ESMTPA id 4jhjX14Z94zGrqyf;
	Sat,  5 Dec 2026 23:21:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796509313;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=6cH6FV84YqmN/T3tEPeNUqKYwM8iCfGXw7WW4h1kEgY=;
	b=xOGGApyhZA9WIlNh0l4utdqfcBYNYVcxLFu9YGWxmSRZjthT5mVA2VOLdJB81sQU1ztyzs
	UZPWlsjSXTDVZdWavMcfeBrm0MZHzwoRjlULksuHXTGgVmOWGThAgUz/0Jj8uJmWaEwyrq
	xvI75yDbxq+7WqgwPZQVfd6O65xdxXSp7a2UJiilHLcmhpG5MTp22Dm8qje/3Jb6JHSHsN
	DVTgDW+YP9TPfFYnvNMqM860O8WChsexg9EhSjU1+3aCP5Y1IRkOBWPKmyboYfBkRnXAcp
	Ek8ZQkatppxDsbfS5K6hhkJURV/oWMi0hZMSRcxKx1e11mbYeWYISBQnWBHj751VGDC7vP
	edy1R1utQEwkDrVJWoELaaCAE8VQsyw5KU5UxyCjiKlhABQdofZd9y2Y33dWhspKo7qTQm
	PCGCSGGUxDHnSAuIMmMeOYi7kTVbpCRgmHfSvuC52MuR1QFPhnJC6qSdu65Z8ZFrDQX9d0
	sv7Umoz1pMAaGtSCbuVjhj49fpzBou2vCLTxGiRdjNWdqxukEeDM87Ib7YV+Emns9XPFOP
	GD0n12YL8DOxwZ3xokUh99QLJef1dB/GNaMYz7OJa80zGuRYLlVN+VeuuQ+T8+zEHaUbyg
	nitX3bQBm3lBgal/UuEScDIjjRkh/jh0gXVPxhNmkp1/1NytNHyP8=
Message-ID: <0e730509-d57d-4991-afd7-d6c1db709b2d@a1.net>
Date: Sat, 5 Dec 2026 23:21:37 +0100
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Johann Klammer <klammerj@a1.net>
Subject: [PATCH 03/08] viafb: fix a off by one
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: ***

Motivation: snow on the 1024x600-60 mode
GPT-6 thinks this was wrong.

From: [GPT-6]
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c	2026-12-05 21:06:25.704339068 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c	2026-12-05 21:16:47.056355992 +0100
@@ -21,7 +21,7 @@ void via_set_primary_timing(const struct
 
 	raw.hor_total = timing->hor_total / 8 - 5;
 	raw.hor_addr = timing->hor_addr / 8 - 1;
-	raw.hor_blank_start = timing->hor_blank_start / 8 - 1;
+	raw.hor_blank_start = timing->hor_blank_start / 8;
 	raw.hor_blank_end = timing->hor_blank_end / 8 - 1;
 	raw.hor_sync_start = timing->hor_sync_start / 8;
 	raw.hor_sync_end = timing->hor_sync_end / 8;
