Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235270;
	b=lfcwhFhxEehY3SAGEQU3OftiWN2j8kTBledk2A+rC8wpNOKmLwvGR6GmD6uymjPDV4Ey
	 EnnNdgiG4oNfqCUYokmOTJYl3vwfcAsw9++5lZK1ErRhVhA2P1o2tsJmbhau1j9RvmPDH
	 S+byp+E8I5SiB6Xspp/bQunvud2hLC2mBhVfCiaQX32srBbjCeRcDY3xv0j11m+WfzK5k
	 SyrqFMaGUOUlPfQLM14hVBGriU7ZPd0L6Xzk4/B3KHPyFHdq6U+jah9cCuwxNm3KQ2V7i
	 bHelSy67xaR0gUGETE3xWzFBnGCYBgM/NlvPwW48QJb0puflInJAkrzXYwCNL1ambuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235270;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jfuke7rPE87K4xwzJ+ctkVUYbEEXmwa2WkR+fgEyZzY=;
	b=bzOozpHFM8rCSrBf9UAkGZDKY+KDih0pu02EZo6lDr2KDolRKEkDfF//XmGLYeJLA4Li
	 qR4mc7gpLboQvSJqaveparB3SpWSMwJsBuyG8pecw4nIXvirn5ay181MTvQamyh9QvAi4
	 WUsrzFX2xe5vxTw8BmJz336SLYKJLQslJ3YFMmbFkjZg+Df/o5WgRlF4juVkQv3t6U5M5
	 nMF+yr9xIgj1Majhrh2jPNUfjgggXw5sdeMTZ8mxxVUFHQLgpXj8r+rm/amLylRkR9bfC
	 1kWFccJSXgZtQKKdXXjuWUbsMoWWJMwABD+vnOBgA+0WuOJOUsv1GGoRJz+9Cps/jcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPGJzpbX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2775F606A31D
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 08:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPGJzpbX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235269;
	b=jtqFZd4+meDj3rMrlOgq8lcH+1Nd89eN0nJICQSp+Lk6sWaAnflPkGRGyx0vi4YCpii/
	 IMyZystsYxAl1MfglL+tW0JjwARqagc3+2+rHUSXtSIeOuUGk3TjPndp23zDQvnjzpn0U
	 iKSpqOdGCNMxLcluwbuIx1/+U6ogT+qiA25jmY1KkzQgM8E2Zwhx0BDOf/RpREofwV3UM
	 s5sYzBafMOz3AKoHhBI8QaMl3euty8y4BBgGxYWVDjBGefpPedUeJkVx699M885WnE+g6
	 srvqfzmY/dhY3VlVQMUtXbRJ6Bc5ryF63wis4SEgXyIRN7Lr0Oly/F4235jX7F/oQdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235269;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jfuke7rPE87K4xwzJ+ctkVUYbEEXmwa2WkR+fgEyZzY=;
	b=ule4VTjAJ+dtx1FP/PTRHLknwbtBsnDc/Qe8aA41ADK5I9f7vScrA8ArGkeSzellMlmY
	 1lI6HXkrM2HawLzM3IDtu2adspOia1mX2JnZYMgqT9vDQtWaXWTmXcjFOVPJMhKS7UNjC
	 M+P8e15sEVxggIJLXvqUY+3eTPjfyxydO0hcjR7cv9UBgb5djMIz3rjoMEsAKYy3oxaTD
	 QFB22oT0xb5yblCItARQNucYpGRZiSsmGUqaf6pUdVDKcmlRGasw30mwD2c5fYX1B7kZ9
	 eBfh9Qk8Guj8OWx94nGvXr33Pdrs56sf+RckEcJ5XW+RbcXhfCSpjr72WJ5CtXWkqXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3993B1F00936;
	Mon, 14 Dec 2026 08:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235269;
	bh=Jfuke7rPE87K4xwzJ+ctkVUYbEEXmwa2WkR+fgEyZzY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fPGJzpbX3t9MqdtnAOeTl3+QlTtCe80tio3lUszBdNjAlTAipwxjpt896JF3zQ1tC
	 oJ1P5d3zuM6jRo9W4UzjfrgK5xX6u1cRqEs7stKE6mKHmywko7QgBX0RdRW2CjX01t
	 3LpclcHI3Cwuga0+/kTL0PKxBIVOxPlPIq7p/Kpq+Boe+kDMoPP8p+vm35hhoRyQwO
	 eR2BLlr3nZ1NS8nPBxEDurdWWU7hjKgfRzEdJeDGqKqOODvHPsCL19j6duZnfW+XqB
	 N5BaUV+/gx50tfs6PSRamG7mMwUb0Y6vVf2hLeOiU5olSQCjKtltQE2IK62LITPjkM
	 aN3yrQvm37TMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FFD153A31;
	Mon, 14 Dec 2026 08:01:08 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Mon, 14 Dec 2026 02:01:09 -0600
Subject: [PATCH] fbdev: ssd1307fb: Free video memory with free_pages()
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
Message-Id: <20261214-kbug-l945-v1-1-28afbc3bc707@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAESiH2sC/yXM0QpAMBSA4VfRubayNTSvIhc2BweNNpOSdzdcf
 vX3X+DREXqokgscHuRptRE8TcCMrR2QURcNIhMFF1yyWYeBLUrmrMi5RNV3WMoMYr857On8XnX
 z2wc9odnfAdz3AzxqovltAAAA
X-Change-ID: 20261214-kbug-l945-6514e9fde740
To: Helge Deller <deller@gmx.de>
Cc: Abdun Nihaal <nihaal@cse.iitm.ac.in>, 
 Maxime Ripard <mripard@kernel.org>, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235268; l=2131;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=JPW+mvinzsFI4nQ7UTElvrmpf/g6rc5sa0WrwQDJSPo=;
 b=uzYK6MPAs21KVTWis4TTGjhqxFVQ/i9dwKf7vUXVZkwF8c2kZ1gWG0biL2y2VM+NkGHuBD3/r
 ewSBGqm/8VcA9ED27IPWAq4wTeMCOp8DBjL4556b90d2UYcXVf87QUR
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

The video memory is allocated with __get_free_pages(), which returns a
kernel virtual address, but the probe error path and ssd1307fb_remove()
pass that address to __free_pages(), which expects a struct page. The
page allocator then operates on framebuffer data as if it were a struct
page, so the buffer is leaked or unrelated memory is corrupted.

Use free_pages() with the virtual address instead.

Found by a static analysis tool.

Fixes: facd94bc458a ("fbdev: ssd1307fb: Allocate page aligned video memory.")
Fixes: 164312662ae9 ("fbdev: ssd1307fb: fix potential page leak in ssd1307fb_probe()")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/video/fbdev/ssd1307fb.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/video/fbdev/ssd1307fb.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/ssd1307fb.c b/drivers/video/fbdev/ssd1307fb.c
index dbe5dc67e044..60068d9eb228 100644
--- a/drivers/video/fbdev/ssd1307fb.c
+++ b/drivers/video/fbdev/ssd1307fb.c
@@ -830,7 +830,7 @@ static int ssd1307fb_probe(struct i2c_client *client)
 reset_oled_error:
 	fb_deferred_io_cleanup(info);
 fb_defio_error:
-	__free_pages(vmem, get_order(vmem_size));
+	free_pages((unsigned long)vmem, get_order(vmem_size));
 fb_alloc_error:
 	framebuffer_release(info);
 	return ret;
@@ -851,7 +851,8 @@ static void ssd1307fb_remove(struct i2c_client *client)
 	if (par->vbat_reg)
 		regulator_disable(par->vbat_reg);
 	fb_deferred_io_cleanup(info);
-	__free_pages(__va(info->fix.smem_start), get_order(info->fix.smem_len));
+	free_pages((unsigned long)info->screen_buffer,
+		   get_order(info->fix.smem_len));
 	framebuffer_release(info);
 }
 

---
base-commit: c9890c55ad375fc03b0ac54aa4b7b238fdc1c306
change-id: 20261214-kbug-l945-6514e9fde740

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


