Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957934;
	b=LnTnDo88qttyxk1Yklg7NKsWtbItDBbZBdRae1RHx7SQNuuMRRKxjFGBHcXsZwf0azGQ
	 LmqApao4oOxVFGxVUCzKEuxbuk/XFuBvvAkHfoTNrdR5iB7VvGJPL5BrZVB7cxdWMvacu
	 QKeDz4fGrOBmkfaUu7TJsDPe4EgNlSUf2uz0/dhmAufMhpJ0dpDZ8anSe55cW/UlFadDi
	 oAL9ebr4Fe0FJN1y6iVCvRg18fq951Ypal7r6cTlgdTzGgbmQ0T1R5+BvDOeGLcDdOwcD
	 HeWINi+2EofM224TFg7wY2De5BKlZh1IRpT40tSVTx1mI5RA+ROSAi+y2cdYxRn+O6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
	b=XxViUXuu1Jn7edV3O9Q5JjS0D37bwdwGEZ7X2lQoLHLSXzMLIjgVStCsvenH9pdOlQ/r
	 Eojte4hulJt6aWTyjMt5y8+QimkNo5ILT9X2z0nt+GWwiBepZmMprXTriX7GDoQ50lizz
	 YkkJAvGS2RRW3Hbi4WLIGytPe8V18eaq72/W9bIzFcy1FB2zNxwUmT64KaBA7BZ21pKUq
	 BdP1h78FtSS+qxb8/WhASfkzjYnbH27PrhOJpzgc/RsHUkXTmK6MDFM8lbX2w9x46n4q0
	 TLUttY9KIfnc8UY9boyxLcRpVuohQsQzmppo8ihJMsjOv0ZshLvDqBeGxam2C8HpARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOGkNMMp;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0CF606A323
	for <linux-fbdev@vger.kernel.org>; Sun, 29 Nov 2026 13:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0CF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOGkNMMp
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38644aedba1so15797267eec.0
        for <linux-fbdev@vger.kernel.org>; Sun, 29 Nov 2026 05:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957933; x=1796562733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
        b=YOGkNMMpbdTmVLVlO/hVQojVj7ZFHZPbZLOGuUuvYhW96NBpb/dlN6RCygR8/fH6a7
         jIpKNEj5YUlfoG8Fs40uHJCRvI20aCLJfRDboAkhwBPnJtASx/EH8qDcak4AdJRd7lJQ
         8UvD0RNxJR/fgJkT//R3GdZXo3aYCInBanCPWbWHrc90KEw78adGkEid9y2hYbFiibhV
         5Rx6p8AgI9AzZEeKlc7UoCdcqQwx4kYnmXmzuq+uFLIWJeuK2bmF63q51JYN9O6LPMvB
         0tsbflDlJCdAClLZOaMPtKpR0T/wdohdw5XQANn7VL7iSPueQIiMAswSAjOHoBJQ2c91
         74Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957933; x=1796562733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
        b=A3uxvZ9op6isZW8f44Oh/O0qIaBkeuuovrzl8Rzj9wP3JRnBpRvoA4YgXPcOO/k+0J
         r2LSeoiRXdWNMRGNfd9CtIB+Hjlf1SwKaV6Vq3N52+5/+GrBIPKBRR1ZWnz7aaSDJdT9
         jvdEpHgWkmg2lnHilVU6Os0m4ZET9A+0Z9PVuaGITqcempdoAChbpDZHEAcHkZ4eu8Hp
         h9jhtTK0HT/PONhgXJCKu1AebygbSebaAeMOLQE0+1OwMC+YQOgbV4/qLdVHQRUBV0yQ
         NqpMzERiLjtvlxbSP5XDUNK61IqogxWRtaQ78pPGuxVaOvqQUajGesVPpUrq/P/EtWO5
         iLiQ==
X-Forwarded-Encrypted: i=1; AL+hErEEXqY68I+uX2WyR+3VWniwvbkVb4WLML1oAOomgGuR80nN6O8yK/QhibXdlIuKf+aUkIQdSbl1fcjieA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kkfEKPl1gFAa46+wQtXIgbRA0PpHc3mgbj9vhAFNroxx2qR+t
	aII5tUNjwbDyVOZz2y4nFKHXFNdsDd13QptSZF7o3uiibL+e5VDR4BQm
X-Gm-Gg: AZFdTZcHGUM6v+DJq37ukLjLcjNym2xP60vHUUOpG0Oi+jK6xh62rG3mqM19EoY7PyW
	MzOePzwXZ4qwU1jovE3k0kaoYAMmp8vorvaMgojiLxBqbDZHYvOVwTCBnp7wzoDgOshKcQPqqc0
	4qE2u3WAPewIuOxoh1PK5NS4L/AUGlQb8p3srQgzCaGgkNcELe9/zpFVKylOe1V6V8wDvWeHo4H
	xxGDeVPzqTLTpKtgBGCGwZdhVgqkl7g+rxNrm9b1eNm+/hUdZ+rXsXnToNOY+BsblAYY05jqNDL
	jf0Gz2KP3mAy6wuNKzkhlpynjsTd10VFjESjQa85XMi/Ps6ST0e98kzIPaFeAJJ1mzT5Ohfz0yD
	/FNJaQobM4hPRq1IXsKPX0M+6Gnx+aE6uuurv3FlqMeO9yz6iHwMXHu9uZ9t+xINx3UgYBzJBqJ
	kL9+tbSqMqRcR2I8ph6inGaJj6b1pLpdtxbifFRdFqfpiDxVtGANzXWuTZ9u9gL8Np+D1AJtT/1
	L7kL2vxBx9ZVSnPQ3ktJGlVTxMVsUs0CNQM0HAi6M2j/vmNaTYYK0w7/54x9B1STGmGfi4khoLl
	ePB2Y921W8HbZsg+Wru+Y19CXJJZP7x7wa5p0OXCX8+IBCL5ahUQ/w==
X-Received: by 2002:a05:693c:83cf:10b0:386:b526:24d1 with SMTP id 5a478bee46e88-386b52638e1mr21516915eec.9.1795957932888;
        Sun, 29 Nov 2026 05:12:12 -0800 (PST)
Received: from localhost.localdomain ([106.213.83.188])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm155799412eec.3.2026.11.29.05.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:12:12 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: gregkh@linuxfoundation.org,
	andy@kernel.org
Cc: error27@gmail.com,
	dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com,
	himanshu.bakshi478@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5] staging: fbtft: remove unused fbtft_init_dbg()
Date: Sun, 29 Nov 2026 18:41:49 +0530
Message-ID: <20261129131149.37642-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

The fbtft_init_dbg() macro is not being used, so delete it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Dan Carpenter <error27@gmail.com>
Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Changes in v5:
- Rebase on staging-next as requested by Greg KH. 
- Add Reviewed-by tag from Hungyu Lin.

Changes in v4:
- Add Reviewed-by from Andy Shevchenko.

Changes in v3:
- Fix tag formatting as requested by Andy Shevchenko.
- Add revision history and testing details following review feedback.

Testing:
- Built the fbtft driver successfully.
- Verified that fbtft_init_dbg() has no call sites in the kernel tree.
---
 drivers/staging/fbtft/fbtft.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..16459e4e0ba0 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -420,13 +420,6 @@ module_spi_driver(fbtft_driver_spi_driver);
 #define DEBUG_REQUEST_GPIOS_MATCH   BIT(30)
 #define DEBUG_VERIFY_GPIOS          BIT(31)
 
-#define fbtft_init_dbg(dev, format, arg...)                  \
-do {                                                         \
-	if (unlikely((dev)->platform_data &&                 \
-	    (((struct fbtft_platform_data *)(dev)->platform_data)->display.debug & DEBUG_DRIVER_INIT_FUNCTIONS))) \
-		dev_info(dev, format, ##arg);                \
-} while (0)
-
 #define fbtft_par_dbg(level, par, format, arg...)            \
 do {                                                         \
 	if (unlikely((par)->debug & (level)))                    \
-- 
2.56.0

