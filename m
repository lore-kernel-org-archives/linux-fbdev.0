Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539705;
	b=Erh1FPxx7PIankUEotpKln5+o7gN9bwf3FWSVyNS5Y0Ghe++clMyiR1oH5yea0qThvW0
	 mcnRx2zABhUxCyxm8ElB9ifkpnsyxZfYNgrj8LrmFegKAZaEFXsGkfSJ2iyPHIAZngBf8
	 ih+sCtyxRtoOgQ73/8qm8mhm7KOxxu2nmE7lu2WzWi/+Kbm28OtgCjUzZbkyy5t/iCwDT
	 PwR0qxKu3LsTnaqqTpS307KpWWWdwA0xHR1QKyXnNl45CgUyLDGDFUCXdKliWsxeLzZNz
	 vmN2n8brbHHq+RrPmHrxALHE8mKh32myA6nAOYv4TsP6mGL0ansZEaoQIvxczc8/8Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
	b=Hc7ivdUrtlBDk6qqOIhOcjTYI9UmGYUiZQcFsVK36YIQigcLt5ivs1RfuCgWmLFWMY5O
	 hH4TXRqnqEd9gTQg40R00CvIHBxc0THri2ZmdxKuux36LUhJU0IeugwFvQeZMXZwSzFHt
	 X+TLK/1QozUcj5IIPphXUy1ZqsAzXd2HEaoKOQ8DZM4p5eqlQtifB3kWhIcnAAch+nqBy
	 EMAk9kKU+lGvie7fKpDaYdVkjSWsPlz59MkUXhUdp0b0ddphI96toT+ay8BWwPQN6V9XP
	 4l93I6rt650ooBESB9AlpLNeXAkEgS1mU9/Qj3Yaa2KoV+L0QnK1chwltWXMWXHOjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5jrhLqQ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBF7606A329
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 20:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBF7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h5jrhLqQ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so10516405e9.3
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 12:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539704; x=1798144504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
        b=h5jrhLqQcal96WrJ1hZKRy0B/5b0l/B6mK9/Ql19MgkCBkbjR0hiPo3u7fAnmWru3K
         cFJjCn2T1E7bhWc51KHD6j0asJOhRFBtWhzV7ShOp96e93M3DoqFbwHWUPT1vM/12Ag2
         iWOvQicSyQliwRYh2d4tSZVU8xdAJ5y/8rzstaPMezBXtST/HR6cparzKoJYDdOKCMAs
         2zU6ICbGvsjc/Gi7aqPaAitM7hojXvfkn3Ax9DsYmPjXvMryqdG1wFIAqqz+pYbcnL0T
         jiyFWvcy3GRTJ9k7kVyJeTUsN7lDnDmmvNQ2fjIv0mBVJ3S+69Ys50ic2xevyVcpwaEz
         effg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539704; x=1798144504;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
        b=sGoTlQGE11HHNxdqMvaPRYNuWuzlzI/yriyWUEf3k2OLMCuqoNT+jbn+4Xec8nNXGO
         8X1UCm8/LyROwx4GZcefmr/IVCrzereZU/WdwMEnpBms/ChnaOrSMJnV86TT4uvgpt/S
         +HUL6VrrLXz2QugAzTdFxp+XnvBbb3rhMhOf/7oqP8TM8y7CUvynS0znXExCb9X7KgD0
         tjveUqwipuo1fvvR6rEwgc4EZGmjECCWalZE3bx5zlR81yj+k3VdXV2c+hnhmnCAxc/W
         NGaLqT056+IBDRCs4i6eUuso/134rFcy4vQjt92CKqdPySkyRoNmNmv1vKlZvJ4+XXhI
         kX5g==
X-Forwarded-Encrypted: i=1; AL+hErHxy08MExxi+lszql+bqIQaKwnNanFJObj3dY8KVKyKZooELKBvkHcloc/Aqj4Bqbu1D35HzQoRRwUC3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGY/lbVaLARQ29ytfTmbxHcEG5/uJ3DYZcSeyLp0ypYHtyy+hqP
	W+Eib1XZftPQ2oxYhIyDbFRdRVwQcO07z0WPw8olHT8Fpmu889lV76Xs
X-Gm-Gg: AZFdTZeqOaFQA2tcWJ9VTYhOxU/0X8mCEmDUfPPmpfn6AUl9H4xOqK67XAYQTy3Rypc
	61wiBL8XwgfoDztSFCmLVAmn9lJeBzDtzRqGWggeJtJ7GBlDroh9YgU0xsLuovx+P5YpbqE3/Aa
	eOr8n1yBKxg6dnO8xzyJbtz30UrnaVEGQ75Jxpswh+dRdkRTxtjKoGh9Y8HAtBTYur3Sn6ywaQw
	kOHopDyEGbzgjDRs463MiodhMI+tQdkdyIE8WnTQ7SLa0qW/CSylqpnrJ9v3fhW59DE/ckNqj8l
	7nhRWEl2x00y51EtN5WFNdmMM1nNOjq/HLNgZc95Kuq5v9M3FWaZ89501PzcSdIvXGw1rQzdVap
	aRERmmWe6In9TzgDwTAiTfR9PjAqfiIZVJionLhe5k8mzFm8zIUlF0zBQ4a2HVr5CphXpUihrN7
	ktDFQFozCEg37p+9VhNrnzaD7Ck1SAEQQqeDBuWUgI60EV+ec7DE6nDMP0ERcMm1pWhqKPyZmrp
	FLYh9sBUEHTDVjsAG6fgTbkI3/SRxmQ4h4hmBFpLsrAuPPKh8oapTjvRREBi52/sZQ9Zj//7DRW
	7vS7xYUuVDfA1nJzCE1ar85I2vImNWo2HP5aYUmqJL2/P0cBSZU3Ek9Zp55tMn8zfRA=
X-Received: by 2002:a05:600c:3f07:b0:4bd:9166:4634 with SMTP id 5b1f17b1804b1-4bd9e0bf808mr53672725e9.18.1797539703618;
        Thu, 17 Dec 2026 12:35:03 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm336659785e9.15.2026.12.17.12.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:35:03 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: return -EINVAL instead of -1
Date: Thu, 17 Dec 2026 21:34:38 +0100
Message-ID: <20261217203438.79842-1-matej.pacl@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

write_spi() and init_display() currently return -1 on error, which
corresponds to -EPERM. Return -EINVAL instead to match standard kernel
error-reporting conventions and other fbtft drivers.

Also include <linux/errno.h> explicitly for EINVAL.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..04b3ba620 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -6,6 +6,7 @@
 
 #include <linux/module.h>
 #include <linux/kernel.h>
+#include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/delay.h>
 
@@ -29,7 +30,7 @@ static int write_spi(struct fbtft_par *par, void *buf, size_t len)
 	if (!par->spi) {
 		dev_err(par->info->device,
 			"%s: par->spi is unexpectedly NULL\n", __func__);
-		return -1;
+		return -EINVAL;
 	}
 
 	spi_message_init(&m);
@@ -144,7 +145,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1F, 0x01);
 	} else {
 		dev_err(par->info->device, "display size is not supported!!");
-		return -1;
+		return -EINVAL;
 	}
 
 	/* PWM clock */
-- 
2.56.1

