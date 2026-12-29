Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548564;
	b=Su3Xka7ulzzot8FgwM0A4sLnH8CezF+cR5Itln29hYCtU8pvXo0dfyzyhF0DDstkcjIQ
	 uCpRhQB3/AQpjuyKfMNczLF6jjDbw3elBAUr4N9w+Fp0QYvECZPGQVDYjh7CLChz2z6o/
	 bhVbtp+R1GrcXwf9wLVBLyHPr4WS+3csT9eRqnGJenP7URW+9PH5SadFfiiwmlKRNBR+u
	 X9rECUtvm+I9s5PhL0nUy7q2nhzYBPk9eaPg9M9uSkyybDnbOBt/G2JX+kPF7nvP8Xlef
	 e23yvu2YP5zRHkTI8H2h2wSGD4Bvf0Gh6NDvMCMV6WkTc5iX3k+gZgQq1z3OrWHVuoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548564;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oMvTH1IKN6jfIN5GF9AWdtRiEKbR1RugHey+4ufS/BI=;
	b=Gl/URpmj/ZFZQJEbwrzRitDYFhG5Gu20dxK86jH0q53nHoGEEZfqVPzn5Js+yrI2V4/Q
	 RXjkBMeclI41grHpZmbPr13sN0qy0wv2TXY0+VUIp6bGtSXG5mmhBdEXj3N/u4MT+RpUU
	 1z9bEU8EYUaR2Izzw+/teRlVrcLR+e1YhEnGiwh9aWFsFoVyDre3F2Qet0HVOMmhAXriP
	 U7kXdmtHHimvYVzuj3GHhlzTkH1F8rMuCtnQaMN72FHcLPiUPYt2NLlJUT3CeYgg27Otj
	 uvK1IX6ieh9zgo4o/nf71ENOfnHGS7LtiH1/c8KNlArwAhxdgeafOSFFM1vHnX6eOtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcGmNCzt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D442606A31F;
	Tue, 29 Dec 2026 12:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcGmNCzt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548564;
	b=BXeTocLEk2qG6a9YZ3vDpUl3GciSlpylSCgVcsuYMCAt6PZ29vtI/prISVonEXJOeU/d
	 FVkHQqlhjJRMb7WYcWjQp7j27i6CY7W/7qpBeK4WDKAp01vGk8ZjW4mV0v3L/Ddzn6+a7
	 SgRsspN83+3HC8d+KY2Y008TlMHXSxy3OYIp0FHk0kpNk5as96fss0OSmyxAVYlDC29Bu
	 f5uUjhHU1VxP+2w3ikCWiVuAcYSinyOb7RmQGe+BWMh4+8zvnaJBZQzLEBMEHo7U+jiUM
	 XVH9KcddhkMqGTcTwKBpOFM+MMw4KtrGsBREez3M2fhY/TrG0J1DRDU0qvH7QZqvihA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548564;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oMvTH1IKN6jfIN5GF9AWdtRiEKbR1RugHey+4ufS/BI=;
	b=Qpixe22Ndi79cYq6XvHgBjSGSMUz9l1IQt3ijEv9FFN7/cZDb4Qagrq2vivpCTH5plfB
	 rnsBL5vNxtseY2telEWOzcS58qW/m5j0/S+8xnlg07Oq8BQW9GlQB9JHsOd3iQuw0nTPG
	 GiBYEOpeZAk7V3l7zuYsUMzF6qI5WAn/3e2Ig3mwj6wWpfp5us9tMyLX9JKKlzUnEbkcK
	 j8zIYQnkBr6nql3Nnk63f5H/kcSlX7Gtr3jtNX3nUaLpRdgSnCxgHmvYVXAjr74ybsp0e
	 y+YylEUbNt8PrlX6Wv3Awz0YS8mtzCjmeFs9yHY3veYFW5kQzFJk7zFslr0974ke+pg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C8F501F000D9;
	Tue, 29 Dec 2026 12:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548564;
	bh=oMvTH1IKN6jfIN5GF9AWdtRiEKbR1RugHey+4ufS/BI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DcGmNCztNTzHlCQ6lrNyoltDShb6SAumTdtG8dbGJpDeSt/fetcm6I/xfuATi/yc6
	 jaESRgCZGoa1r0DVy0YS4KFKxFRfKRxN3+dpiKklX7ij8a2RuO3NuSwq2bG0kOKBEm
	 hmcHbKFNycHm5oP8AcpoqdcxTf1Q3camDkiSdcWB1nPONgJ5xMwD43htpKZmPjSqsI
	 YBmoy4vOgBo259limHRhNb3curK790iK8oQF5veDnFr+RDpgyajRRxaD/BHyz8NLut
	 SSbt2uX4lUToAbJcpgAeHJucdYfBzAJaGFtcX/1KowJZA1y7cGqZuVgVHg7MxcGDAb
	 VmCEqy22CrbZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57AD85863F;
	Tue, 29 Dec 2026 12:49:23 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:49:23 +0200
Subject: [PATCH] fbcon: do not grow the text grid beyond the active video
 mode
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
Message-Id: <20261229-p-25-v1-1-9be547153b10@akamai.com>
X-B4-Tracking: v=1; b=H4sIAFKsM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdI1NdsxRL4yQjU7O0FNM0JaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAAnYcndoAAAA
X-Change-ID: 20261228-p-25-6d93b256fd5f
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548562; l=2154;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=gcti6Lz4KrvnIWJn6nIeBePwv/mKQ8fXSAigoTufPgI=;
 b=iuF/cG8GTuuLqVGoyUE02j2EpVfZeyLUSkItWIHH8GhpyQujOqR+Gl6OAbwXuKV+qfKgA7zq9
 jFPfNxuRFP6D7nPkhN/HaH6GIFaglp6mf2mrilwAHSnTVeseGWAycuw
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

fbcon_resize() accepts a console size if some mode in info->modelist
can hold it, but it only switches to that mode for a visible KD_TEXT
console and ignores the return value of fb_set_var(). Otherwise the
grid is resized while the active mode stays smaller.

bit_putcs() clips to the screen, but the rotated renderers
cw_putcs(), ud_putcs() and ccw_putcs() do not, so on a rotated
console text is drawn past the end of the framebuffer memory.

After the optional mode switch, refuse a grid that does not fit in
the mode that is actually set.

Found with an AI-assisted code review.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN kernel in QEMU (vfb, fbcon=rotate:1) with the
reproducer; not tested on real hardware.
---
 drivers/video/fbdev/core/fbcon.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 2cc199343b84..1597394af5c8 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -2157,6 +2157,15 @@ static int fbcon_resize(struct vc_data *vc, unsigned int width,
 				FB_ACTIVATE_FORCE;
 			fb_set_var(info, &var);
 		}
+		/*
+		 * The mode is only changed for a visible text console, and
+		 * fb_set_var() may fail. Never let the text grid outgrow the
+		 * mode that is actually set: the putcs/clear/bmove helpers
+		 * (in particular the rotated ones) do not clip to it.
+		 */
+		if (virt_w > info->var.xres / virt_fw ||
+		    virt_h > info->var.yres / virt_fh)
+			return -EINVAL;
 		var_to_display(p, &info->var, info);
 		par->var = info->var;
 	}

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-25-6d93b256fd5f

Best regards,
--  
Shahak Morag <smorag@akamai.com>


