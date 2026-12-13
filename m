Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797132903;
	b=tg3sGCpYDK8ezBIkNP08XArX8W0dpXrDsHT42asvbjNBrOwdBLzqm2Da0haqWkO7PmhU
	 QEd5MpAw8dKU49mNFHADlMiZFWGBcJE+ehFJOp0nfrW+sSMPVX9zOtZyd0EEtZOHrgjWj
	 wAsE9Kh3Y3Ve5bzuu7dRDixUQGPJPcYbD+iZS5a5GfBcaGMTURteZjtc0yG25Pvam3AEw
	 DiLEW+PrDVjmOxVY0ayr3UWXgKuzg6QOw51BIXhoPVvtWYhFcjssvNxkPquS9WA/WfGll
	 0Z9AuW/GFGp0+w0FdVO5JJijupNE1aKrfSqIoFv4gC07Ipg1FRggg2SvWNXLjGFYcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132903;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=mRovn0Q4f2P9tepTA//z0Is4dXCByqzYDABfiAcQNN4=;
	b=VjhLTXqsnJI+Axr3Sj2OoXD6ejkvlUAUEM3dZVSoWjR+RBjXYQphQhvnr+b8eqMXwMx/
	 FAXlr/99GdAJV09/M+BUTEypbsYxeTAXM4qVD9Iu1vwJX8em+A5XCn8jrAPrzCp5RT3wE
	 8+FsyPeXgQxu2304h4Y9E+dXvxLqNR39JMLluG6RvVWwSoObnCIo2Jlea245SgmGn2wzq
	 mQO4hEsxwNVH2bdzC2l4TknwdXiT9ozdqz18zmj3tpbf3kWoyFgMCO12vb4Fsphg7C6Mw
	 SxVHP0FFH9aqJbQ8T603QVSe+9zfQo2WjhYtpkIVzmGoO1ga2osvdIpO6H7F9ocCS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="FoKtI/03";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678C7606A31D;
	Sun, 13 Dec 2026 03:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FoKtI/03
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mR
	ovn0Q4f2P9tepTA//z0Is4dXCByqzYDABfiAcQNN4=; b=FoKtI/030+TZf/KiMt
	wctZPzMcJ3FTkgYH44uHCF0UiZ30MboqbfQ+QWweegUfH4rtUwi0YgMKf4QutM1G
	8Bs+TqOSJ4KfIFZU7hBHjS6fF+Ld5rt9PeZiwSCiWJiDksJizQJTFcP6PxXIpWxg
	kYHUEW6L7EnQBBhn5HsjCYzL0=
Received: from 151-pc (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3965LEh5r0sstLg--.22446S2;
	Sun, 13 Dec 2026 11:34:36 +0800 (CST)
From: Zongqi Liu <13343032355@163.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zongqi Liu <13343032355@163.com>
Subject: [PATCH v4] staging: fbtft: fix unaligned access in define_fbtft_write_reg
Date: Sun, 13 Dec 2026 11:34:33 +0800
Message-ID: <20261213033433.62324-1-13343032355@163.com>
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
X-CM-TRANSID:PygvCgD3965LEh5r0sstLg--.22446S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7Gr4UuF4Dtw4DuF4kZwb_yoW8AryxpF
	WqkryqgrZ5Ca12kw4q9F47ZFy3u39rJFyDG3yfJ34qvr9rWFs5XrWkKFykKw1Fk397Wr43
	CF1avr1UW3ykAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_DGYrUUUUU=
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbCzwz5D2seEky6RQAA3h

When 'startbyte' is enabled, the buffer pointer is advanced by one byte
(buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
an unaligned memory access when dereferencing the pointer.

On architectures with strict alignment requirements (such as ARM),
this causes an alignment fault and a kernel panic.

Use put_unaligned() to safely write the data regardless of the pointer's
alignment. The pointer arithmetic itself is left unchanged.

Signed-off-by: Zongqi Liu <13343032355@163.com>
---
 drivers/staging/fbtft/fbtft-bus.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft-bus.c b/drivers/staging/fbtft/fbtft-bus.c
index 30e436ff19e4..fa4bfcae5433 100644
--- a/drivers/staging/fbtft/fbtft-bus.c
+++ b/drivers/staging/fbtft/fbtft-bus.c
@@ -2,6 +2,7 @@
 #include <linux/export.h>
 #include <linux/errno.h>
 #include <linux/gpio/consumer.h>
+#include <linux/unaligned.h>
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

