Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640007;
	b=1+5GpEa5+EvEInu5Cudvu3fVfRmHIrOopDlaRGIx6FmtI/jOV2L1YcuB6qhHeukXJ3/3
	 oVUnZHTuESr+WPu4DnmHCJpJ332dzwGDpaQcUGW7DFRiN4imtpDH2Bf8HUVvqpHrMXQ7a
	 jsuHOT5YL/N7dXXcBxycFGZh5v6MqOrAsgwZTpnzKtrZEA1tWlY3bgEg+iab22m0CrB0p
	 J6+iWM+qzQO9lO+CQ9DiPydbzK9OtJV1upJsReFCAv+K+URgJahbmYcpfY9awB/n/AxJR
	 u/cFrZykWyq+SmsbN4hMswmhMBc04QHY5zIZsXLs8GBF/LrUItAWggsoVb+626RB0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640007;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7w4O+wK6YFTocHkPKY4tFSjc8HzpZWxIoQyhcIgU7DM=;
	b=bDTdKJtX+nybNhMKZAzIJDGEUpagNQkv3m2WPgZ862P6I9iY9zvd4TPw3BCgzddq5Gok
	 Rlsx2JAeDN4q+5urW2nC9dX3PpqLMRwryw+D0Jpt70d1v5qxiZuXbPMUAdRMUhXZ++/o+
	 7mDoaPN4kvdVljcqIIFCjX0lMSyBp4e/G89xzV7efAueWRk4LZQ6beO5+2+oU0YILR8GZ
	 oKSv5PpDDPRHFJplzZi15HyhyO7L2NOkwy6OwJkaPXts7WWABTDWkwDWExJExUAyfLZQh
	 /DzTw8d7UQFWEtq96KbibtiQagmL2pvbGv02HMx+tAIlD3t/AuodJL/ScycCJnkqEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ya.ru;
	spf=pass smtp.mailfrom=ya.ru;
	dkim=pass header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b="Rf4a/+1N";
	arc=none smtp.remote-ip=51.250.124.101
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net [51.250.124.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1451F606A321
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 10:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1451F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ya.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ya.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=Rf4a/+1N
Received: from mail-nwsmtp-smtp-production-main-66 (mail-nwsmtp-smtp-production-main-66.yp-c.yandex.net)
	by forward105a.mail.yandex.net (postfix) with ESMTPS id 85DC1147EFE;
	Mon, 07 Dec 2026 13:40:02 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-66 with ESMTPSA id xdNLcMtf80U0-Kch07GUf;
	Mon, 07 Dec 2026 13:40:01 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1796640001; bh=7w4O+wK6YFTocHkPKY4tFSjc8HzpZWxIoQyhcIgU7DM=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=Rf4a/+1NiNexeXXXiFFtOP1tW3+g6R3YoEJ0n8/oC9FVeC3/Kb1EBGt0JSY7Yqw+m
	 ID8z4nXeWjFfhtiU5WTahMsZrqMMWfrpdCGLf1EIIAZiCGb2ysM3q8eJ3+8xxNMUrw
	 atK+p3HBh7rxxYKSOAJCvQd+GrVyNW8KtyDp1iFY=
Authentication-Results: mail-nwsmtp-smtp-production-main-66; dkim=pass header.i=@ya.ru
From: Alexandr Pogorelov <nert81i@ya.ru>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Alexandr Pogorelov <nert81i@ya.ru>
Subject: [PATCH] staging: fbtft: fix alignment in write_reg() call
Date: Mon,  7 Dec 2026 15:39:34 +0500
Message-ID: <20261207103934.2020368-1-nert81i@ya.ru>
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

Align the second line of arguments with the open parenthesis in the
write_reg() call inside init_display() to fix the following checkpatch
warning:

CHECK: Alignment should match open parenthesis

Signed-off-by: Alexandr Pogorelov <nert81i@ya.ru>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.56.0

