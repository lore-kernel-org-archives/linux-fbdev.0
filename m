Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007967;
	b=BpwpTNrZJuGrsN5sTKbQDnH0yy5UO6q08znkqoGNiFuIw+MgtqeEsfYUmKJOvAocCp9E
	 1gsYT29jMF+beuuXxhDc0+SX74VugdnsVB82QlMaJNE//F8iecNPvQPOnWzn45S1KMQje
	 hoZx9RM0+HShFbZkL17sLG+RdVv0fxksrOTD5MSnROOKCQknDpD6GCT78dvqEDLO+B6mg
	 ZIgdbh3pCZYGNCBXs7QnUcFdOrCl88kAmqrV7e9OplbxJiZ/9/0RJSH2JLEyngxuA8hPu
	 ui86dvYhO056xXI1sS6hQMzkZ+NlDoUJZFq+9UMUKiDupj81APCF79DRIxPjP0A7wVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007967;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pwcbkBlVWHteWj+U8ozcjbdLisktbS9PiuvfMCNYPwE=;
	b=c1aB02k8XGW6EG/hhuWErdYBK6yIBhvi3dH9k+CjdarIq0qIG7idD5zsnqrzPlX+6FHq
	 cdHYMxNKx1epSUmHH73LqTVAnf9E4TDF/atE7RSE3ULZpXP6QITXb48R4S/gYMn8r41qS
	 GLMqa6UNMEVehRK3C7Y6Y2oDqsdgEIxam1ViptBgT+LaIiRzYJm+qamRNaJGYTESfLZqb
	 sj6bGkkQ7HVFnAyPiaBQYZhBv6I0D6zesQ5OfmQf2/cpzx1BY5lE0TRnBJGpczVnPE05r
	 E50TdkHS4xTF1PJNypcmZijh/SWD2vwTzuFD2EWAPsGj97WSKoL71EQqMD5xJiSCyRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MTgQ9Yw5;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AA5606A31D;
	Fri, 11 Dec 2026 16:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MTgQ9Yw5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pw
	cbkBlVWHteWj+U8ozcjbdLisktbS9PiuvfMCNYPwE=; b=MTgQ9Yw5jHYmXYY2w3
	14tvaNzuhNkrxBaO+T5PNIKRVzVFLs6opWkODyZq4HG/OjME5tWWRTHIKOG6EIgb
	8neDxXUNl99tq9D6ABYR9g3oU1D987/02G3Ou9lbbR+UL45NFupNBOdqOZpSBXcL
	A0uNlQ7AQGP1BqbPxO5b85hG4=
Received: from 151-fedora (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD338VBKhxrkZ12PA--.46386S2;
	Sat, 12 Dec 2026 00:52:18 +0800 (CST)
From: Zongqi Liu <13343032355@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zongqi Liu <13343032355@163.com>
Subject: [PATCH v2] staging: fbtft: fix unaligned access in define_fbtft_write_reg
Date: Sat, 12 Dec 2026 00:52:08 +0800
Message-ID: <20261211165208.492117-1-13343032355@163.com>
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
X-CM-TRANSID:_____wD338VBKhxrkZ12PA--.46386S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7Gr4UuF4Dtw4DuF4kZwb_yoW8CF4DpF
	WqkryqgrZ5Ga1jkwsF9F47ZFy3u39rJFyUGrWfJ3s0vr9FgFZ3XrWkKrykKwnYk397ur43
	CF1avr1UW3ykAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_qXHDUUUUU=
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbCzwJ8kWscKkIFigAA3w

When 'startbyte' is enabled, the buffer pointer is advanced by one byte
(buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
an unaligned memory access when dereferencing the pointer.

On architectures with strict alignment requirements (such as ARM),
this causes an alignment fault and a kernel panic.

Use put_unaligned() to safely write the data regardless of the pointer's
alignment. The pointer arithmetic itself is left unchanged.
---
Changes in v1:
  - Use put_unaligned() instead of direct pointer dereference for
    potentially unaligned addresses.

Signed-off-by: Zongqi Liu <13343032355@163.com>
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

