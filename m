Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797044275;
	b=msKeVXJSQCIEO1SWnJisuzI6ksPH68IINNs+UnByJ3aWTs+kSUrfzKkaQYT0gKEbtoEU
	 PtBsTTK98CSleC/qMzot4/Mr30owgOIIw9OkdQ5hRVA6wNbAWstXkoSwM0lQ5RtRXqmGQ
	 nlQ9L1KbIltFmxyWnoahUFh5iP3zl5QhMhdLO6797KtxE3yxy7qabLmR64E2BrjGTheTM
	 L9wujac8ZHJlIxP9mVx8UCuGmBF3ajzLAvTqGTyatWVblToEGrHBRjThqm/3VQzeWnbd/
	 xyrx4IPPwlRH+eCvHyehDfDf6jQgqHXpuWgCyotD/NMACJKVvIenGKj8l+dud1PrV7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044275;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=EeHPCDm0eJnvdOC8N2VG2iVCqGkZlWXxsSonn4R3r00=;
	b=H6GjorYXWpas1smPe7BKWufdiQaoMv3KGySuTCriawq+3bkpkKjlNMBP8p/de7LccRlN
	 3lsE0JlTKjdJnikIEQ7kAPQCkHTzbzkeuNUDqmBJhCJC56JyjaK3StenQYLalbzTnPZE+
	 83033eYlfn96wkMNknrSKjAXKkMtNeRNSCSlnyMJYaTpd/VChl+t1YCL2pXpnD12wptEX
	 pjeuzqbyAQ7TDhrfaNoKZqvakui56BGan8TEpetgi3SbgkBZniHpscQQ8LoN3YMKg4dU0
	 f7O3GlH0HemC4GYZRO/Javkam3Y8ZOI9jy734OJL92+jN5p7+a1gzvIm9Ad7O8cmGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MfBN1jsl;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A45D606A31D;
	Sat, 12 Dec 2026 02:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A45D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MfBN1jsl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ee
	HPCDm0eJnvdOC8N2VG2iVCqGkZlWXxsSonn4R3r00=; b=MfBN1jsld+bnrwozUN
	HjTtfQF7aXZgur4djsHwtWfCUUX9YXGmPO972HYIcV9YKjv0jhrsdTWc3PCFFHbg
	NtW2HnnFh2gSAwrXN0Feht/Sq/yfDis0au1yzvrabS6X2+foB/hwD9kLZmeNqvNi
	hCPressS4Yf+iSYFMzLN5Lq/c=
Received: from 151-fedora (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3t0wPuBxrE1LbPA--.59700S2;
	Sat, 12 Dec 2026 10:57:20 +0800 (CST)
From: Zongqi Liu <13343032355@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zongqi Liu <13343032355@163.com>
Subject: [PATCH v3] staging: fbtft: fix unaligned access in define_fbtft_write_reg
Date: Sat, 12 Dec 2026 10:57:00 +0800
Message-ID: <20261212025700.229039-1-13343032355@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3t0wPuBxrE1LbPA--.59700S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7Gr4UuF4Dtw4DuF4kZwb_yoW8CFW7pF
	WqkryqgrZ5Ga1jkw4j9F47ZFy3u39rJFyUGrWft34Yvr9FgFs5XrWkKFykKw1Fk397ur43
	CF1aqr1UG3ykAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_zVbUUUUUU=
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbC8RAUKWscuBCPHwAA3T

When 'startbyte' is enabled, the buffer pointer is advanced by one byte
(buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
an unaligned memory access when dereferencing the pointer.

On architectures with strict alignment requirements (such as ARM),
this causes an alignment fault and a kernel panic.

Use put_unaligned() to safely write the data regardless of the pointer's
alignment. The pointer arithmetic itself is left unchanged.

Signed-off-by: Zongqi Liu <13343032355@163.com>
---
Changes in v3:
  - Fix the commit message to match the actual fbtft code changes.
  - Fix duplicate Signed-off-by and changelog placement.
---
 drivers/staging/fbtft/fbtft-bus.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft-bus.c b/drivers/staging/fbtft/fbtft-bus.c
index 30e436ff19e4..4e1d7ba58d01 100644
--- a/drivers/staging/fbtft/fbtft-bus.c
+++ b/drivers/staging/fbtft/fbtft-bus.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/export.h>
 #include <linux/errno.h>
+#include <linux/unaligned.h>
 #include <linux/gpio/consumer.h>
 #include <linux/spi/spi.h>
 #include "fbtft.h"
@@ -39,7 +40,7 @@ void func(struct fbtft_par *par, int len, ...)                                \
 		offset = 1;                                                   \
 	}                                                                     \
 									      \
-	*buf = modifier((data_type)va_arg(args, unsigned int));               \
+	put_unaligned(modifier((data_type)va_arg(args, unsigned int)), buf);  \
 	ret = fbtft_write_buf_dc(par, par->buf, sizeof(data_type) + offset,   \
 				 0);                                          \
 	if (ret < 0)							      \
@@ -52,8 +53,9 @@ void func(struct fbtft_par *par, int len, ...)                                \
 	if (len) {                                                            \
 		i = len;                                                      \
 		while (i--)						      \
-			*buf++ = modifier((data_type)va_arg(args,             \
-							    unsigned int));   \
+			put_unaligned(modifier((data_type)va_arg(args,        \
+						unsigned int)), buf);         \
+			buf++;						      \
 		fbtft_write_buf_dc(par, par->buf,			      \
 				   len * (sizeof(data_type) + offset), 1);    \
 	}                                                                     \
-- 
2.56.1

