Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183146;
	b=YrjadLLcCJQ/3nMKcUfCqOU+/PSOig5Eoc8kJ3TjHePSHNdn6pKwCSyi/OgLLXrsVi6t
	 zrjy5Sm4boOeSt+RglMTkUMkLs2ZqqoWEtijbQD3BCf/SZRotFkjK6G5IbKfEY81OB5tC
	 z3hSlurzmHGhvH3sPHaW6HSoHqJpkYNX7nJsZnSgc2D4jyVtdIKzax67z7ChqvqqSk6D1
	 6WxIv7/O8YF9+3LHGQNODLSQp8HI9eemI7cY/LiYR98XC8my0BDWNXq1JiGYuOUROO3tm
	 vWSYnXwPramduYMGKjIrmMbvQwu8YvS2XxZBgxGo+l0KFyuAAEuig3kWcQLS57eDNow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183146;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zKjHzUtNhuxk/BMwE/IBsZ3hs61DJjRAs7wFkzicb/U=;
	b=dwA0BejlD4MIm5+7EIGmsxg1Uv9EqfANJ53bz0Jmmg51gyahEEtdI0O7GTg0OHf75ApZ
	 2eDr853tV/ZlmceCi0F2izYIXmjd6Xsj6pDpJqvVGmEugcNXF+ZUIqF8Ce0qSZ2E1JSTP
	 VFTZ/EG+Nf2Hz2I580SNzrUMk9emVFshiwL3gPcNztKHr3EtWecpX9qiNAYUgMRZyEjiE
	 12MErjB7zTuUgN2B0icNkS/SB5nhizDO936QutIDIhtpeOgaBvAAExzlumdRADx1Lwsd7
	 dq0h1lSQiBCjtW8juRFoHx2NpdLzdJ6KNYBK8BUOcrH1iZ1HaDSAfqCIXiXCLHZMJLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6myc+4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F412606A325;
	Wed,  2 Dec 2026 03:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6myc+4c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796183146;
	b=W8PBj7g2aW4IRV/cpZqf+A4P3Q3q9Wx4RNQE/Tjwq3ouJdvN7uIBGYoje/3p5I/LFfpN
	 hECaveL6OWw71pJn6nDyQuAjBRKwF1g8uBcdJQcwJLVao5n4Dlty2c2tAPshp33bPQ3HB
	 vTcyxsHW0yA3fwHkVhnfk5ZTgEKksXW0gKYN/CqT+iYzTPvt1tsoizaFPBN5F7eAK9uKV
	 mG7ZC4+9OrPfp3zc1Vvk4186wGUIwM1fAd0AW1oFZj1EnRb//hksmp+Hxk3FeoUfU8icD
	 0oixCc3I1alVRQ3qt/3YzlsvEPgq9S9mYP0qGv5kkKG+9s46yOkzurtqSHeF+52vIqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796183146;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zKjHzUtNhuxk/BMwE/IBsZ3hs61DJjRAs7wFkzicb/U=;
	b=Y8zHpJGwxxNizA7pxGWG21xrUJ19NI23yJMDbrwiYlxSXhnMljYDoggQqgfdWWtK+lK1
	 5CjygSPArr72FW9orUueQvPD6TQ/6KeNDdfJOU7ugb8U6rj3qvulT6wSon6FciJbmHjNb
	 oxinwdtyny5fFNHY9/q4h0lrxuHuIpq3GPjw0bP/q0fAMeGIv+L3hK924aN0mOyubeEpW
	 qMuSBRG8P1zfOTbyFIWkOIOxeeRvIKN3qAKIBxhUqRdKq3SODAhbMkA+wGM8TsuWFNW1M
	 cfAaYVDr3hsFcypEVxJoLn8KUSMGhB2ix7GPoQUhtYJC/1hwNJfFJ6uRJ1sLwZdsqvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E342C1F0089A;
	Wed,  2 Dec 2026 03:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796183146;
	bh=zKjHzUtNhuxk/BMwE/IBsZ3hs61DJjRAs7wFkzicb/U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=U6myc+4cmJ/YpyA1KF9RWKMbjIg0GfsbiiJzXYcLplYe75wvLjqC6RQI+a3yqGAml
	 fenMkuJOqgKfjr+gt1UeJ34blrWkyRp/qHePpDzfTc9KTmlwKjNWLiCYiDs/28DnUm
	 OwfIUcUdHvHZG9DFwPlT7BE/YFvZ8w4tVJIDcdzZLu0OJkSrEp+yRAW/PpETlvYe3a
	 n4uKyIHhqrsBNQ4LJMOyM6iAACY4zyT0P3DLWnuurdGj7gOHsdkXB9RgQXaIy28LBD
	 SoibJRaDum/Lu+frtVem0n+7KTqtLMSfYD8cfDhLxE6E4GTBW6aOyIHkqLqc9nQAyG
	 lPI68eChZRPeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F9AD4F237;
	Wed,  2 Dec 2026 03:45:40 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Tue, 01 Dec 2026 21:45:40 -0600
Subject: [PATCH v2] fbdev: cirrusfb: Fix overflow in the video memory check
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
Message-Id: <20261201-c4-n053-v2-1-e18ac50a32cf@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAGOUD2sC/2WNQQ6CMBREr0L+2pq2gBRX3sOwqO1HviEtaaHRE
 O5uwaWZ1UvezKwQMRBGuBYrBEwUybsM8lSAGbR7IiObGSSXFyGEZKZijtclk02rtLKKy1ZDtqe
 APb2PpXv347g8Xmjmvb4bA8XZh89xlcTu/a8mwXKwqrFv6pJX5kbjSM5TPKNdoNu27Qv0qf29s
 wAAAA==
X-Change-ID: 20261112-c4-n053-2798a8d8029a
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Krzysztof Helt <krzysztof.h1@wp.pl>, 
 Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org, 
 Zijie Zhao <zijie4@illinois.edu>, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796183140; l=4627;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=GP8rfyilCv/Jq6gP4gNVpBBKvDVaQb2EoN2cbSAXEko=;
 b=ClCKsH0FquEGidipy7anFU5zZLmxNvoYINj36+7vwOrJCO+CWdbJ35He1B8NoePyrE60ZeLaB
 LQYJA6/sdBdC0OrkkX7MCgb7ea9cp8d1YiOKXN5HNMAJbPQotNAuBT7
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

cirrusfb_check_var() raises xres_virtual to xres and then checks
xres_virtual * yres_virtual against the video memory in 32-bit
arithmetic. fb_set_var() checks the product for overflow, but only for
the values passed in, before the driver raises xres_virtual. A mode with
xres 65536, xres_virtual 640 and yres_virtual 65536 passes that check,
becomes 65536 x 65536 here, and the product wraps to 0, so the mode is
accepted on a 4 MiB card. The framebuffer console then draws far past
the end of the video memory mapping.

Reject an xres_virtual above 16384 and a yres_virtual above 65536, which
keeps the product below 2^30, and cap the yres_virtual the driver picks
for -1 ("use highest possible virtual resolution") at the same limit.
The yres_virtual limit is above 16384 because at 1 bpp a 4 MiB card
holds 52428 lines of 640 pixels, which the driver picks today.

Found by an AI code review agent. Reproduced on x86_64 under QEMU with
-vga cirrus (GD5446, 4 MiB), KASAN and video=cirrusfb:noaccel: the mode
above was accepted and fbcon faulted in cfb_imageblit(). With this patch
it is rejected, and 1024x768x8 and 640x480x1 with yres_virtual -1
(640x52428) are still accepted.

The reproducer, fix and changelog were drafted with AI assistance
(Claude), then reviewed and tested by the submitter.

Fixes: 09a2910e5464 ("cirrusfb: check_par fixes")
Cc: stable@vger.kernel.org
Cc: Zijie Zhao <zijie4@illinois.edu>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Tested on v7.4-rc1 (05441d697f7f), x86_64, KASAN, QEMU/KVM -vga cirrus
(GD5446, 4 MiB), video=cirrusfb:noaccel. FBIOPUT_VSCREENINFO:

                                       unpatched           v2
  65536x128x8, virtual 640x65536       accepted as         rejected
                                       65536x65536, fbcon
                                       faults, panic
  640x480x1, yres_virtual -1           640x52428           640x52428
  640x200x8, virtual 16384x200         accepted            accepted
  640x200x8, virtual 16385x200         accepted            rejected
  1024x768x8                           accepted            accepted

No KASAN/UBSAN reports with v2; checkpatch clean. The code is the same
in linux-next. The reproducer is not attached (AI-found issue, see
security-bugs.rst) and can be shared on request.

Changes in v2:
- Bound xres_virtual (16384) and yres_virtual (65536) instead of doing
  the multiplication in 64 bits, as suggested by Helge. yres_virtual
  gets the higher limit so that 1 bpp modes that work today still do.
- Cap the yres_virtual the driver picks for -1 at the same limit.
- Fixes: 09a2910e5464, which added this check (pointed out by Sashiko).
- Shorter changelog.
- Link to v1: https://patch.msgid.link/20261112-c4-n053-v1-1-1e45ef75304c@illinois.edu
---
 drivers/video/fbdev/cirrusfb.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/cirrusfb.c b/drivers/video/fbdev/cirrusfb.c
index 2693b5cc053f..8e6fca3b2fed 100644
--- a/drivers/video/fbdev/cirrusfb.c
+++ b/drivers/video/fbdev/cirrusfb.c
@@ -527,6 +527,10 @@ static int cirrusfb_check_pixclock(struct fb_var_screeninfo *var,
 	return 0;
 }
 
+/* keep xres_virtual * yres_virtual below 2^30 */
+#define CIRRUSFB_MAX_XRES_VIRTUAL	16384
+#define CIRRUSFB_MAX_YRES_VIRTUAL	65536
+
 static int cirrusfb_check_var(struct fb_var_screeninfo *var,
 			      struct fb_info *info)
 {
@@ -579,7 +583,8 @@ static int cirrusfb_check_var(struct fb_var_screeninfo *var,
 		var->xres_virtual = var->xres;
 	/* use highest possible virtual resolution */
 	if (var->yres_virtual == -1) {
-		var->yres_virtual = pixels / var->xres_virtual;
+		var->yres_virtual = min(pixels / var->xres_virtual,
+					CIRRUSFB_MAX_YRES_VIRTUAL);
 
 		dev_info(info->device,
 			 "virtual resolution set to maximum of %dx%d\n",
@@ -588,7 +593,9 @@ static int cirrusfb_check_var(struct fb_var_screeninfo *var,
 	if (var->yres_virtual < var->yres)
 		var->yres_virtual = var->yres;
 
-	if (var->xres_virtual * var->yres_virtual > pixels) {
+	if (var->xres_virtual > CIRRUSFB_MAX_XRES_VIRTUAL ||
+	    var->yres_virtual > CIRRUSFB_MAX_YRES_VIRTUAL ||
+	    var->xres_virtual * var->yres_virtual > pixels) {
 		dev_err(info->device, "mode %dx%dx%d rejected... "
 		      "virtual resolution too high to fit into video memory!\n",
 			var->xres_virtual, var->yres_virtual,

---
base-commit: 05441d697f7f9a927264f4058cbbc6a03dfcac9d
change-id: 20261112-c4-n053-2798a8d8029a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


