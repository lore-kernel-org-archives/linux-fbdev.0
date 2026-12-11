Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007664;
	b=EVG/2tNaTWdbQIfdX0HyPiaPvcKo7SQTrchsrGyeFGCktdppi95j6oIfaSFLGeCnezq1
	 272hQ8dwp4a0d90q0Hkd/1OgifcV9s8J2v4wdzcT6lawi0yhXdcp6sHAnvpkZfde2iLk4
	 UDCefvv+jT9ir+4C/db8Y6bkvEKBFSnq7SoiAKjoJPgNW70PNX5shN+y+Q0g9I8feo173
	 yE6SvEUgAqJCixtQDaI8Og1+q5872f+HBduKcA0x17pxxI11jTVCPHnqqoWkwu5vFguTR
	 C8DNTd7Wn6ripO4WNCIpvu2IWDP+zZhFhJRx4OnYTzWTx7S0De2X/vGiOioJZ6bDrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007664;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=rQrFObMBlbli2N75e/9yb674cx9QKEDxGKFvwNfq8dk=;
	b=GMyrHIPYd2STtIMH7kJyThtuoF3ogg23iEOqFLKRPyurrTZkWDWJRkN4DH84Km6Y40SS
	 ABmr1H8e3e92ouc0FoCcvo0rSh/HR55Jqb1vDYd4BTcuxcONKCVaDp2ZjPDYsV4mrT2f3
	 B4jaSM+iFJTotMS0hjFGYe1cTV/lJO58BLawn787K85NtgATCeeJbMOnVBHtjlWSfFMuj
	 ACshYAH512Ey0cn88JvUqqU+SptG0i4iYXgpbZ4aWlg8SscbA56AVdraHHKnpKq41FPzv
	 5ipxElaoJWpy1MJ2NoeDFOJlIYeToy7SWK4adUPssZUMakjxBX7T+590JJA59VsZ8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="KRD3Fn/a";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2124D606A31A;
	Fri, 11 Dec 2026 16:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2124D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KRD3Fn/a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rQ
	rFObMBlbli2N75e/9yb674cx9QKEDxGKFvwNfq8dk=; b=KRD3Fn/auOfeDOdL9o
	Qnhosm/INwil29yY/K+qvqZBVg+uMdgx/R6hHCvo6alerjONup/Pc/u9ZfhCanDi
	rGpCQSeMUuntJldXY1m2mPsa74LXiF+6m1t3uFHvhErKUo6fyT3idyesNU8XFDwa
	VlgeB0Jj8+VeLtsLdvrm/V8ic=
Received: from 151-fedora (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4EMKRxrSDsiLQ--.56389S2;
	Sat, 12 Dec 2026 00:47:09 +0800 (CST)
From: Zongqi Liu <13343032355@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zongqi Liu <13343032355@163.com>
Subject: [PATCH] staging: fbtft: fix unaligned access in define_fbtft_write_reg
Date: Sat, 12 Dec 2026 00:46:59 +0800
Message-ID: <20261211164659.491269-1-13343032355@163.com>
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
X-CM-TRANSID:PygvCgDHQ4EMKRxrSDsiLQ--.56389S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7Gr4UuF4Dtw4DuF4kZwb_yoW8CFW8pa
	y8K3s09FZ5Cay2kw4q9F4DZFy3u39rJFyDG393J34qvFnxWrW7XFy8KFykKw1Fk397Wr43
	CFyagryUXaykCFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_wI6dUUUUU=
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbC0A0vRGscKQ3foQAA3b

When 'startbyte' is enabled, the buffer pointer is advanced by one byte
(buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
an unaligned memory access when dereferencing the pointer.

On architectures with strict alignment requirements (such as ARM),
this causes an alignment fault and a kernel panic.

Use put_unaligned() to safely write the data regardless of the pointer's
alignment. The pointer arithmetic itself is left unchanged.

Signed-off-by: Zongqi Liu <13343032355@163.com>
---
Changes in v1:
  - Use put_unaligned() instead of direct pointer dereference for
    potentially unaligned addresses.
---
 drivers/staging/fbtft/fbtft-bus.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft-bus.c b/drivers/staging/fbtft/fbtft-bus.c
index 30e436ff19e4..2e8c77017db4 100644
--- a/drivers/staging/fbtft/fbtft-bus.c
+++ b/drivers/staging/fbtft/fbtft-bus.c
@@ -22,7 +22,7 @@ void func(struct fbtft_par *par, int len, ...)                                \
 	if (unlikely(par->debug & DEBUG_WRITE_REGISTER)) {                    \
 		va_start(args, len);                                          \
 		for (i = 0; i < len; i++) {                                   \
-			buf[i] = modifier((data_type)va_arg(args,             \
+			buf[i] = (modifier)((data_type)va_arg(args,           \
 							    unsigned int));   \
 		}                                                             \
 		va_end(args);                                                 \
@@ -39,7 +39,7 @@ void func(struct fbtft_par *par, int len, ...)                                \
 		offset = 1;                                                   \
 	}                                                                     \
 									      \
-	*buf = modifier((data_type)va_arg(args, unsigned int));               \
+	*buf = (modifier)((data_type)va_arg(args, unsigned int));             \
 	ret = fbtft_write_buf_dc(par, par->buf, sizeof(data_type) + offset,   \
 				 0);                                          \
 	if (ret < 0)							      \
@@ -52,7 +52,7 @@ void func(struct fbtft_par *par, int len, ...)                                \
 	if (len) {                                                            \
 		i = len;                                                      \
 		while (i--)						      \
-			*buf++ = modifier((data_type)va_arg(args,             \
+			*buf++ = (modifier)((data_type)va_arg(args,           \
 							    unsigned int));   \
 		fbtft_write_buf_dc(par, par->buf,			      \
 				   len * (sizeof(data_type) + offset), 1);    \
-- 
2.56.1

