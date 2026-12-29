Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539519;
	b=gV4dBO/ozd/rQtCGLGSbT7XqjTe/ZCgN+V7PM4Pt60YD9uMcLC5OMbJSi6+eO1bWsqDu
	 2wMN3lOXUVsnzTNYgE3W+eRnLha+GHy8BX6fkyabt4NjE2pzSJ7s77se7beJstsLNnNPD
	 PrfvrJKak9ndCms3gD1HTEpfke0oSrh8QBJ7Pw79fMrSowWcKOomvZQGVF7seknrQS9Zd
	 34EWykE+7P96SsiyYhS2hFrGeEqNPFBe1T5He+ns3BsXPIeo+6dVc7Vs7Sp1z0NxQaeja
	 dZKPdpAcy2vDu7ZunDX/eGsFu6Wh+UzpcQOxlzJLAxhHrvOtQVMgclBQWf5+F3LkStQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539519;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DHnxpEyVehtLTvpYjpwpWuH4JwhUnqfV+GHSNyJW1Wk=;
	b=fhdQGpljDjZAtOkdX0t5PzWsD1BLzI1htPe1/0mk/vLDxHxKe4ySmDeVbkmrjUBrG7E3
	 xxjyTSFc0L6GJAh8M5ZLp2DOL6dgEXXWI2aNH0R45i5garlWrj7cze2nLpFNb+Jy8xW5J
	 UxjLG/w6vzG4rv/qzWUwzMH3IW/aQPj2VD2+n9NJuE+QMNf2uBnSTDSEQXwMKGtW1QSJD
	 vwIzXDXC18MR9NihTKOsliKbcBTdAMPSphz/S2J2q0407cAhLFCYL0tHv/bnTb6RzoKjt
	 TIqT33U3zKtR8L5E2urx65DRLZQ0zBMwFb6IfYWJc0ktDCKEGUQHdfJS+3Bvrw+PRPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/EkP6Kw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1109B606A31F;
	Tue, 29 Dec 2026 10:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/EkP6Kw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798539518;
	b=HXrOQ2SN9Zv5WAJAPOX2bCBu1y6EU+6aSvZJ/kiw6TvNxpVVvzOlenZa29Jkrop6sU+4
	 1ASzaUNOOQPAvNKxU9JonG4mlOlQPwFtEE31eXVJDB/2w49+pv4Z54rJ2kxcImdsAGuef
	 oTHKQ+Wkvjm5Ep9sKA4tNK/KUvBZvE6YuP+hwXIH7UX4tJR8X85YKFJwp4wcdAVW6z/I1
	 Is5OsXHlotxxqY/tjjAg7YG6Ne9PUoWyZLL2Y91EPjnz141H+tqKJn27Kl+Rl5/qK7T6E
	 Hm0N7+tVzIbe54jPpwu31AYYgXAm643mZeFCbwmvmwNAyeVIC6AMdr3nVu6p8yhb+1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798539518;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DHnxpEyVehtLTvpYjpwpWuH4JwhUnqfV+GHSNyJW1Wk=;
	b=G8oTQUkWNYEctlFkehosngb1cj7Yr1Hh/vrsMEvXQpX1IvPIXjMJSYaEc9662Nx6IhE9
	 Y4SwzZFcuWdBoWRVXExF90KDDwM46l7psA0UU84mK8UnO6PFSV0LURCFpuZAHxX5dnWjd
	 QzO5vC/Jqaz6UgfN7jPshTLoM7WSYvyzlg0m9T0EUxt6hlavE1ReSCXw8NMOYU+QF1+10
	 drecqt4gTAfKoeiav2D30Vqdj5aBMYWctRBL5Ydk8yfyoqBqGqL//Yg1LkFTKfXgfge0z
	 jUE+LOsnqOsOQYRZgq+9oaSUW1qL/+rNdHDpRhDyFnB3d5iu+KsleIuyt1BYEWW2FOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 284D61F000D9;
	Tue, 29 Dec 2026 10:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798539518;
	bh=DHnxpEyVehtLTvpYjpwpWuH4JwhUnqfV+GHSNyJW1Wk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a/EkP6KwfaMw5NBYKTauO8+tusyJWEbXIM3RC3wD7xDtzD0/M7yCMAwGG2dFgn/FI
	 VroLjkmVmYwxy/1K69jf1iMO0giAI8K56MzTeiUGI71mt7r63uTO7tLLpbEb/RP5P5
	 eoTEV+36e2z+yFi134MqcY++VBrITOajOW65DLEaFviUCq7yz1d5x1N82KPJmwOYk+
	 Mqz0iGWox45JyheALYUV7W2o9F232ig9wGrhC4q1bVVgvoPwOcBTVo/CASHsIc0b1+
	 OzjTeDYUyHh6nqKCzxSUWORIP3WbBC8G/ai6EB8vGfgGipvKApQrObL2MfmJzHDtsr
	 9CxBjpthxBRAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C19F585F6;
	Tue, 29 Dec 2026 10:18:37 +0000 (UTC)
From: Yash Dodia via B4 Relay <devnull+yashdodia.work.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 15:48:30 +0530
Subject: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPaIM2sC/yXMsQoCMQyA4Vc5MhuwFZRz9lYHHcWhvaY1IlGaK
 MJx727V8f+HbwKlyqSw7Sao9GLlu7Rwiw7GS5BCyKk1+KVfO+97VAuFpWCOlg1Z2FBJjIVu6Fx
 OIaxy7DcJmvColPn9009wGI7Dfgfn/9dnvNJoXxrm+QNKTEI2hwAAAA==
X-Change-ID: 20261229-staging-fbtft-init-sentinel-11fdaa3fb97d
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, Yash Dodia <yashdodia.work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539516; l=1800;
 i=yashdodia.work@gmail.com; s=20261229; h=from:subject:message-id;
 bh=jQ2UazSh5o+xxVaUX/vgYJFyvter1cXJN5o9zg7+C/0=;
 b=/6v1WyJGoZLzCFSXj/dpqSHTKwM33cLhhbKIcUVQFz/a39GjpGAmQwlGJeRK7HAovyXTp5pkI
 TgHer9OH2GaAO8VJEcflO+GcBK0DKxs/QIYkkNkrv60iozD6GzDQPfd
X-Developer-Key: i=yashdodia.work@gmail.com; a=ed25519;
 pk=vnRHepKlVkbf85YE5Ezl7sOt3v1G+La7pLheK41pop8=
X-Endpoint-Received: by B4 Relay for yashdodia.work@gmail.com/20261229 with
 auth_id=2037
X-Original-From: Yash Dodia <yashdodia.work@gmail.com>
Reply-To: yashdodia.work@gmail.com
Content-Transfer-Encoding: 7bit

From: Yash Dodia <yashdodia.work@gmail.com>

fbtft_init_display_from_property() allocates count + 1 elements so
that the pre-increment reads at the end of the init sequence stay in
bounds. Only count elements are filled from the device property, so
the extra sentinel element is uninitialized when it is read into val
after the last command or delay entry.

Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
zero, which is neither a command nor a delay marker, and the loops
terminate on the index check without consuming uninitialized memory.

Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
Resend with no code change. Previous mail was mangled by Gmail.
Sending via b4 relay as Andy suggested.

To: Andy Shevchenko <andy@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev
Cc: linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
---
 drivers/staging/fbtft/fbtft-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft-core.c b/drivers/staging/fbtft/fbtft-core.c
index c69ba12d4..d0281168f 100644
--- a/drivers/staging/fbtft/fbtft-core.c
+++ b/drivers/staging/fbtft/fbtft-core.c
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct fbtft_par *par)
 	if (count == 0)
 		return -EINVAL;
 
-	values = kmalloc_objs(*values, count + 1);
+	values = kzalloc_objs(*values, count + 1);
 	if (!values)
 		return -ENOMEM;
 

---
base-commit: 56a798102047d888d67c291556c659daff140593
change-id: 20261229-staging-fbtft-init-sentinel-11fdaa3fb97d

Best regards,
--  
Yash Dodia <yashdodia.work@gmail.com>


