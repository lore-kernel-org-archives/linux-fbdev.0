Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798179745;
	b=BQPr63A/1moT0Hu8FlcHw07TaLAMlYetdDg8QTCvdt+cTiCyEiJPld0MB8vwnk1hp+ns
	 kCZldX3gtHor7aFXx9yboc1jplgU0WKOsEcCRqynq4OBNmwAuRAr7/ArztNdtNNKLJ+Ga
	 8d+JVZa00DZyEvE8F1tn4lO9wNcWuuC81MeUq11Tn6tPB45waEDioZ3Adnjtt57DjuBjM
	 TPb4G8tj3UjM+9KmqkCM8BD2uyhGJJwR6wTScNL5Dmn+mcEEUVmP52R4R3ltibUb+qZIn
	 wuPqd4N3dbYHgmTYakAZ1zozVSSX7tDEVxe1x9s32aX4ni6NKPjsorldXuzDR4bYk+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798179745;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=cU8ULdl/l+ushZ1W64/f8QSo1otLsCkE3luLWrboGhg=;
	b=HeU9eEnFWOnEMxw0hWGoJPXunPugW+TLN3iA8zJYRS71ZH+p1HoYwDG8f6IYfLSjFMjp
	 vxu7+JGahGH4zE29L+b+SKwZ17CoT2dxi4/F7poFTK7e3g1j2GboPHBhwE0Ol4Y8Y2eBT
	 0y3v/P+dH/P+7oRHPSKwWec/WELLwmV7eK9mtmeYdrulTkgfo+pC9lDldTBbi9EP/42ng
	 UhQt/5FWAywFKMVJaOrDLTaV+wurmw8+N74C7JDylvZIuTipUHv1yHIOHhdIIOuzIJOnl
	 dlE9RwFwiI3QfNRq/JRPCODIqNQOe7xA/XGBucUeQ7LMNjV1d+1sEwzXqKyWexupAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=3ee7E9rB;
	arc=none smtp.remote-ip=80.75.33.6
Received: from smtpout06.a1.net (smtpout06.a1.net [80.75.33.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF839606A31A;
	Fri, 25 Dec 2026 06:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF839606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=3ee7E9rB
Received: from [192.168.0.2] (unknown [100.72.66.103])
	by smtpout06.a1.net (Postfix) with ESMTPA id 4jwbHV6c4JzGrqnn;
	Fri, 25 Dec 2026 07:22:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1798179735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=cU8ULdl/l+ushZ1W64/f8QSo1otLsCkE3luLWrboGhg=;
	b=3ee7E9rBPGvg2BB1ikFRscKZjeJzvy8DBIlAWHqANVEc/3Er1JAddRs4yFkz8yMJfQy40z
	iGoQZDp9NTneuyBTqpNJ+VXhcTHgWNU9YCDSot+PTTsa243DTqV6sPhovTtTYn9MUMDAI3
	/MDB5g40fZ3TS0J2l7DPcK9GT3wVGtPjn4bAxcyp8Fw3BFti1/YTJuvjb/scVLslz57MFM
	On5iP+9Q8SfvFcj8p7ulc27IYbgE0Bs37ug90O+y+ctC+L+JcLP6wqu4tA/xNOffvnd4Te
	1nUdz/rQKIGi2+YJPCNPhclClKlloTiE9yUGj4J223cA3gy9C6pDLNTMFoj0ZtkREz2fpm
	uEIsRC0mtPbHMYu7Gxvr3RopFiZyqeXBOv1NiYgwKydNI7Sczm2X3hBK28HlF2KGLB2lhn
	Q1T7fQmvvxNTS3sDBggKxZfO+jM/I5kC+WbrHzav4FcfAyeYfbDEUSRNJq6bs1TpTTgQER
	a8vDD8GpMg5hgV5rbJMKsoOHNiyILtRvK+l7CKU+9gDHIA2CGwOdM7rmKb7+Z+gLncfxmG
	3kUFx4cwD6IRrnjNIeWaZvCizPcY4sDsLum8jgwuBYYdt5eXqnNkoDv3AURvBytGCXXEkl
	8wcdbZneugG9Bo9cHeW0ATsHufr5Fa3ITB/2UODOcJpfwxtiF4Xlc=
Message-ID: <5c88b825-0f9a-4d7d-aa0e-ad029c72d467@a1.net>
Date: Fri, 25 Dec 2026 07:22:51 +0100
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
Subject: [PATCH] Fix a dangling if clause
To: linux-fbdev@vger.kernel.org
Content-Language: en-US
Cc: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level:

This fixes fallout from the previous patches.

Signed-off-by: Johann Klammer <klammerj@a1.net>
---
 drivers/video/fbdev/via/viafbdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/fbdev/via/viafbdev.c b/drivers/video/fbdev/via/viafbdev.c
index c776b0ee47..91a0461f63 100644
--- a/drivers/video/fbdev/via/viafbdev.c
+++ b/drivers/video/fbdev/via/viafbdev.c
@@ -201,6 +201,7 @@ static int viafb_check_var(struct fb_var_screeninfo *var,
 	/* Sanity check */
 	/* HW does not support interlace */
 	if (var->vmode & FB_VMODE_INTERLACED)
+		return -EINVAL;
 
 	/* the refresh rate is not important here, as we only want to know
 	 * whether the resolution exists
-- 
2.55.0

