Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798815758;
	b=e5rVYFfjh/NAOq01gW76DTAxofm2W1cKDpUO1zmgQNTTfZ1UIgNsp1zDzawTTtq3JglE
	 D2LpXJqNgZM7ZW1c/k2JI4O6+63iS7/OUs077YLfG83cg3M9lDCdqcS6mOsLM+q4rrQBT
	 COKOXKPcsFffnYDs/wPV+v6zvbDInouw3AyDeYEkiWWw5pS+GRGIodUI9IfWkic7mqW3e
	 3Ih0R2rsxlD5D6vI0ESqt7LEyb/rIxsg8p+vQpPGjZy1ibOTDYIB7shZVuQaXaFMK//2v
	 qi18NzxDNyJPIOAC2JZbLr5/zRWo0WWulM6RwtT57A2zXj7ZasTBJOGdThB4/THIfpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815758;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cvKXYqxbRugqa2V/Zcq1i14dnlTcaSy8/fmYvsrPB0s=;
	b=sc5LVu76HNaxjICO+xGMFh74d1YFDZWrMHIvQOn6jYZc2NO/I26w8k9woV96/hWX6TVL
	 SzowYTDWz3Q3iMZwLPUQNxFNrUUpjJeJSulEpF/mAA+2Z58axkVfWrr5VZyUmId81Japi
	 xnYQqHFbS8AyBGei8XiWbBV8UvA22txxf6QfFrn4S+24WMCRgDT1Tn3WL90rzpOgb81kr
	 jS9Pyh2FIZ8UXDjbWxZDLrsU2HWHhf20btnJP8PNQ/8WrKF787BnZEkilmbV0vHplWgd6
	 V/RA2BWTOcAKjQ0MiWab3wcdQtXOH2brYR3D4rqtlKqDxDLCADJT9iy5QHMHV9/FVeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2l3voXd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E144606A31F;
	Fri,  1 Jan 2027 15:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2l3voXd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798815758;
	b=Q5nZFI62d2MN78Og2ePPOosDXBXKVDkh1/28XxgmawJQJeX5WX54oID5k0GArSq6nIPz
	 SvaqtdVdtSC57st1Hzn5KevJhIRg/RrCyc9dFZZjH4+o0X9v6+UIjTU1tVr+SaVHRBkiq
	 Q3zw/h2GV1271J2FoJQqiU0bbc0ieXx3XJI9iIne68TH1fKcPpJ14iriEnSksf0BWAddt
	 4MzLBhUpIz8HxZkbZBJ30PJacmCyHCL9RwFEXU3Zf3ENKdafGcgvBG4EtZbIWFv6b8BKP
	 iEn8Z9a8mVXtlwwRfMrIwiSeurg2CQMYAYqQm4l2hDJ39/TWk/tD6fkbsz982y6I84g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798815758;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cvKXYqxbRugqa2V/Zcq1i14dnlTcaSy8/fmYvsrPB0s=;
	b=BkaudcwAm+wvY4M9epOn9Ow9LSzgcMOl3gCjFfB4xMUVmlfRtPVlyhDzwzgo+T16iZ1M
	 OehzPfmenA+Oglm8PUjjOEy2vG5nG55PpVdouwC/hbvPE04dtZND2jRRKsRnlZ57EWaUo
	 DnBLtH+Z6BZntMxsCWeIl2EGuvmTVglH+B/gz1Rhp37+8xkYxmc3WnWwuqoXKuuZH5ek6
	 adGNopMNpdlDEXLfjogMyeU/WzgaBgTvNzQ0NtnuiSQanbzzL/RKe7U0dVu2l34IQLJ9p
	 02KVFDB6TLAJPqsOTm9d5aEy//nOS8LATRD7LRPaWjlRsR2/NNkr3Qfkp1OJe/8+2Xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7991F000C4;
	Fri,  1 Jan 2027 15:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815758;
	bh=cvKXYqxbRugqa2V/Zcq1i14dnlTcaSy8/fmYvsrPB0s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k2l3voXdycrLNFRA4FXTLkKumigwwoI5rIR66xzsd7jHoDhpA9UTNhwPUVjbs3WlS
	 B/08zewQPWM2ks9r7XOSwtJ3Co8g5ymMaQV4YVxre/4PbixiIy6qVJrRvPZQ3UU7dP
	 76OZRbLx3GZS73G5uY1Fgk8SB1+jvIxL90/03T2X7/8IOgB+v8YeZhRPxCxxh+F4O2
	 5dQUK2dNfGWuTy0gPKH92ybmMm2IZLS517f2r+xrW1+gbp5p85W7sh1pW0e9t7zt0S
	 HoFP3DjwqpBL2b+cNoceJVys70NQDflwVvA5aOtr2GivNgi+eJc7DJ/jeFs9TXlpOW
	 qyA79LKxh8KFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E013C550C6;
	Fri,  1 Jan 2027 15:02:36 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Fri, 01 Jan 2027 10:02:09 -0500
Subject: [PATCH] staging: fbtft: fix alignment in init_display()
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
Message-Id: <20270101-fbtft-tinylcd-clean-v1-1-359e5e94477d@mailum.com>
X-B4-Tracking: v=1; b=H4sIAPC/N2sC/x3MQQqAIBBA0avErBsYM0i6SrQwG2sgLFSiiO6et
 HyL/x9IHIUT9NUDkU9JsocCVVfgVhsWRpmLoaGmI0UK/ZR9xizh3tyMbmMb0GgyndXGKWqhlEd
 kL9d/Hcb3/QDbpWEpZQAAAA==
X-Change-ID: 20270101-fbtft-tinylcd-clean-83087a38c104
To: Andy Shevchenko <andy@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-staging@lists.linux.dev, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798815756; l=1094;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=Nxs83Ddp6fzNqWNLgnVWibIug9oiSp1yEodfCfb7lgE=;
 b=tCC3lDYJJ4h6UR9nb2RUHtzfW/B77ZoLqKnVgf57f/0L2idFG1643HyYjZjwYp94ZVt1jvUzt
 s9OnJ3zbn08BYC6bSX5MrEu2YKD0Tivaxd0BUPnDAL8qPpxSSSRtzGw
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Align the continuation line in write_reg() with the opening parenthesis,
as flagged by checkpatch.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c568ae675ab1e658c73e75edbf3b8b..d58b1247262bd5459457b55e63388922181ffed1 100644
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

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-fbtft-tinylcd-clean-83087a38c104

Best regards,
-- 
Joseph Morse <still_@mailum.com>


