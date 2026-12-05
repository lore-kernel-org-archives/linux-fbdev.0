Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475486;
	b=s7jGRv4d0pWtZN30IgscPuvb0mrJ7yAIeH9gMkC9+KkAs0Axh8khZ9aezl1Ki+HvkdFm
	 J4Ud2allKg2qIYdCWG09N8/h196XyejQICgO41BjFoKy7KXRsnEcfznrDQVfR6cFew02R
	 CaBsY+4cRQ58NK/Gt161aXOAuiWX82ntj5X0kC/wcgYrVbhGVkuTfsvtktDGzfVUWAXN7
	 DuI4sRc94Oabtgm8OyOdbMHT4yd9qOUwkg32boQIo5NJ9sif6jnK7xS3GUx6Q9wjRjmkt
	 YZc9hIz1+q/B2NHo9Qmmt8t522vQJi/rM2vi6TD5hOJJnEzgGHTqOa3nnhdpa+t9k9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475486;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xKTmwPWhrOYjfnRwugTEIZfO2aAsNUiYiMPVqRxPopA=;
	b=sCq1dH0CVIqIwxv5EV8yNDuq9xYJAyMhu4+Fn702Fri+CaGHIE51Xe/WHiLsHM99D72h
	 6C6j//rjeVzU6KD5ziPN8cLWu9YWf+V0s1Ox2Nj1JDnxnVdY7eg1CFJVELz9WSWaXxgN2
	 ckFWtPnRa9BSt+rJe+CAfA5eYb3SHVkE66k7yGFSvVNS3SclisGPJZgKWk1Ezinz8PEu1
	 aKGyNG8WyCeqGqidA/lWOK9kShVg2SjAf0ol1/V30obWsKq+TW2wrW7EN0g2I601/M8Yb
	 HK2bSS9We0Nl9TmrZokAGmii0yz7ndI8EtELx0hi4RWxrooLdgvIZmSACWE0wWci0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=np99IO5b;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C0F606A322
	for <linux-fbdev@vger.kernel.org>; Sat,  5 Dec 2026 12:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=np99IO5b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Subject:Cc:To:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=xKTmwPWhrOYjfnRwugTEIZfO2aAsNUiYiMPVqRxPopA=; t=1796475485; x=1797685085; 
	b=np99IO5bAlHsKmnobJZXklnNn/EqJ15FiDF1rUCvsWOqWntoD40cpvmXHj9tn8wBV6uQfPAhtRf
	8sBdJrYI1yy3fzpUFbJJvtQ/GB7f1ZqXXOT6q+LBvG4DWX/cvwdMad8JoqIJ9iROdC6qItneG5KlV
	a0tW3Wh7HbSoSfpkLRzYy+megfPuwIPUwEhmXtCU5tLGNUBiU/pzf2dGUrT2WQfhSX+0PlDE8iQHS
	NYLg8LlwUaS/mddbdt3mutWPWRc0HRc6ZwUkbtj/mwSFTqlZARn7TS0K2aog8yQqvQnFrVkXYIjHk
	k/t8vRuOkbTVMewaKfAvl7SgjWsqhXN5yfVw==;
From: Andreas Kemnade <andreas@kemnade.info>
To: junjie.cao@linux.dev,
	lukapanio@gmail.com,
	lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	deller@gmx.de,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org
Cc: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH] backlight: aw99706: Fix initial backlight state
Date: Sat,  5 Dec 2026 13:57:34 +0100
Message-ID: <20261205125734.97403-1-andreas@kemnade.info>
X-Mailer: git-send-email 2.47.3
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

Backlight does not set its default state initially, So it suddenly gets
turned on after suspend but stays initially disabled.

As the backlight is generally not unregistered after i2c errors whilst
updating status, do not return an error here, either. As with other i2c
errors during backlight status update, there might be a state
inconsistency.

Fixes: 147b38a5ad068 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/video/backlight/aw99706.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index f898df0d4ed15..9ef9ee47a4df5 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -654,6 +654,8 @@ static int aw99706_probe(struct i2c_client *client)
 
 	aw->bl_dev = bl_dev;
 
+	backlight_update_status(bl_dev);
+
 	return 0;
 
 err_power_off:
-- 
2.47.3

