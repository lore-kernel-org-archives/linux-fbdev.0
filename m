Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049714;
	b=kRIdja23Le9WsHZerokUZ4kQXOdRlWB/d09qazoI4cTh3RtmGEJX/m8383F+HaILMZrP
	 FaQzd7sSNhc5bEjQg8RA+YYAFQguGN7So0FfV9hSEVjuGeE4pWeL1AOYmULePgfNvspj7
	 k1/lBuXyBC8aOurKRklH8UuqCjagWksuQQEue3+ln+VCfQi3w7cQzhQrFcE9OCvsHL3wg
	 pMPeGGsr57QkYpcrvYjIi6i53i8Gkx3CFiFNAx7hISF3qyxyXPiF3fN+c0KJ+InX+FgtS
	 twoURcL5GUuDF27Tt4MB1lOw3Q0g7ml0/O9P64Ni0H8h79u8b9V0EAXy+8afxUJrGsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049714;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k1HIwUr+u89OfQ3K2DJ72G68ZzmnG9mBKo3Fd9n9KeE=;
	b=BWRDxnbL7g83Rk18JqFcR5qoYKG9cgkefHkq5tSGllRSBzlRRAM/JSJD6+hAy7BukCJL
	 NXtIkYHZtrizCa4bhSzemsD/AoMIJViFpe0C8cyboaiwkAEGMxY4hC0zaaW7jXGR7arW0
	 MvpVVtCF0+N+oeYwqpsPRjteHWwi3CbeB627qvRDeFspXCfIFvVFRB/TZQjQhwviktVV9
	 EoDS9eEUSV9lIKYxQOI8s77sG7HuD++dQUVrhgdXb7Si28gyRnmdPVa8Pd6YtHUvhMyjT
	 dC4Qo5WLB1U8OyQjDXKUcWHTjY0jMtlgjVbzWDAK9dmF+4WfOhruHpgkFT6uQ98TsNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4fUyUKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DE5606A31F
	for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 18:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4fUyUKK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798049714;
	b=k0N+QfiemGkZcgZ5Mu1YPDygYBNuhK745g05ZDAK1SsVlmetfqy+sek1P6lHypdXHLfz
	 ZCEjnXG1SHnGeiNCVXDghBNIsvnNHtCRZopPNuQfSjFsQHLc6LTEG3eTAc3LZMOxt9eeg
	 /5W30p2gfAaalYsh3avlWDL5W0lcpBTCeaFIbXwkY8rxbBP98azbQp8yip4Irik6ALAiD
	 vWOZhRytWFLWMeT8SldY8+1ZV/4wdByVzscLci9zQR9E2alkgcBdziKIUUGBafyHr5vev
	 8jVLtWRpg/So2HDo0MVcuMswvrYy//gAXC2KvvYps0/2tXa8e893nJdYZGODw225qWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049714;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k1HIwUr+u89OfQ3K2DJ72G68ZzmnG9mBKo3Fd9n9KeE=;
	b=CjGkL8nYMsnypoOiEkq3Zfcv/VEJn0BOcJ0ndwFn19ZThQTqxP+fq69mVYzU4ii9QJFA
	 AlV1OEgE32xZfyvQhxtKegB606Wjeo19PVeqRC0HkftN1Nf7uorZA5qNKBlpKqxNNlJ8l
	 dRVMLoqyatG/APolIakp+Z0/cX014yFvkNPkbhZt0X8mgShnkOEmj+8ZvutXwWZcgokeD
	 Ud4JuwefNOb/hyIHvk/9Ws5U93n0D1dcrY/CY+1Fx0EV6zUR4ej73Pesg3J9+xNhXutTh
	 BwItwxEWoly8WK0vPVegOJrMomfmLxalXnTzhR+QhckbDpw9+T9KzCPjQ18nIiCowlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EACDF1F000DA;
	Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049714;
	bh=k1HIwUr+u89OfQ3K2DJ72G68ZzmnG9mBKo3Fd9n9KeE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a4fUyUKKIbVSE/MWLuEbyp8Alm2RmcGOYznTym6jROGHrkYXYo/oTCtqDCf1g0i2j
	 SbOc0dx6GP0coiKO5kKZubAHTqLE/4rSw5k6PqVU/Z/Wd6ASUr2VpouYvpcIsFy3vM
	 iBY7plMLro0Nu0VUy4YR6nH3gDEY0bUE+oNOdZwexakTmzBAE9d73qDH6vqmpjtT5g
	 7k8AKAJEWbPCnXCnMveMAuMfbZCVoGHhRAXhggYeHlDo8iQx0JOePhOxIfNlnKYUvE
	 bPBXDxlNFAvdLhuMsecjuELcEGKUpKGkms2yyxkCZM6SG8SHFRwFbUrNoeOpkCRAX8
	 Qlb039MFbmXnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73E62570BB;
	Wed, 23 Dec 2026 18:15:13 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 12:15:10 -0600
Subject: [PATCH 1/2] fbdev: au1100fb: Fix off-by-one in setcolreg palette
 check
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
Message-Id: <20261223-kbug-l3937-v1-1-2e213ff2821f@illinois.edu>
References: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
In-Reply-To: <20261223-kbug-l3937-v1-0-2e213ff2821f@illinois.edu>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798049712; l=980;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=Qwi26HR8KVZR01/4/wlaNzdBJCRjKebbdm5HUkR3u6o=;
 b=NJTOKd33ap4tM+V/udz9bv4NYJkQGcrER0vsLQlh27VyFtc+PC2RfZHaWwqdaPOEjDmcOc3vr
 uXsGBixb9jfBzsAKrBx4JU4YOjYBk6D2NCWyAx3AqHEHSChkzwGMPmy
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

In truecolor mode au1100fb_fb_setcolreg() rejects only regno > 16, but
the pseudo palette has 16 entries. An FBIOPUTCMAP ioctl that sets color
register 16 writes one u32 past the end of the palette. Reject
regno >= 16.

Found by a static analysis tool.

Fixes: 3b495f2bb749 ("Au1100 FB driver uplift for 2.6.")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
 drivers/video/fbdev/au1100fb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/au1100fb.c b/drivers/video/fbdev/au1100fb.c
index 1b29542aa69d..c5ae86fa5066 100644
--- a/drivers/video/fbdev/au1100fb.c
+++ b/drivers/video/fbdev/au1100fb.c
@@ -568,7 +568,7 @@ static int au1100fb_fb_setcolreg(unsigned regno, unsigned red, unsigned green, u
 
 	if (fbi->fix.visual == FB_VISUAL_TRUECOLOR) {
 		/* Place color in the pseudopalette */
-		if (regno > 16)
+		if (regno >= 16)
 			return -EINVAL;
 
 		palette = (u32*)fbi->pseudo_palette;

-- 
2.56.1


