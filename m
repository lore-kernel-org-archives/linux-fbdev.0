Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254698;
	b=FqIVjy8myWBMV/tvg8nSsw5NG/sYay/2x+qrJJgS+ByiRWLzfJAlgp91PbDa9Fd008Kc
	 1iWPH2LSB7DcgnsX48FTnfKb+USG+H0Ay0YB7ZcGch+yFYYafeBLdf5ExvJvX7tu8nnum
	 pyRUfY/FyGFGbLYkiE1aAkstc3c781Uybed/uoeFEq8qim/TVlZviOhvpLCeBmLPbN9CG
	 VVgVbfRSLfBp/jdA6f7Mv0kUEZOcWPkaRxiwVGX+jwlS+5P06aEVsKGLus50IhynYjXGu
	 3LqAm3SKvkPV2xdRUSm6fpj0UbxVMb85GRzjjcAwaAs+5XKAXtCOPLHiGgVsQPdj0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254698;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2w38kAFQMsW30DOS+FCnkx9ZDzf1dm4zTV0TwKo2wHw=;
	b=BpCOw2pXQZBXfCfGnx6E0nPgKyE9FTfD3GhVK02N9hOhRz3SBZETUzcFYyiSXNRpZnJt
	 Z93/cd/P/x5NgoB4cuAcr8EhkY+85qRw8C9Etp/B0AOg5tJNxtfuos6X6eLJxhE+twD9F
	 GYhyyR0oc4/eGXV86jD/JYhtB6lFFfET1LXrpWk1IY/krDO+P7FoVc0JvXlLyf9Wv3pq5
	 e3KI/8aFdxmAAluK/essq8UCSgr1waOXAt3jp8e0bO7pPIfBPwiOVYcpN9Lhah2qZ0nkA
	 yTukUOaSk7wu4Z76+m45hxnYUFRevQF42NTmWTH2P86Dx8WDaXhhcaViGd1ZzcIg2KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="M/NixuL2";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57F9606A32C;
	Mon, 14 Dec 2026 13:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=M/NixuL2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2w
	38kAFQMsW30DOS+FCnkx9ZDzf1dm4zTV0TwKo2wHw=; b=M/NixuL2AxHaU+5r5h
	7rKr6WNpDvowdYvf/ZqePNggypHn3zE+n3AdyyyIZ4spDDknfR92W77++uGWiIWq
	B2aC11CkFW3NiAf6RFKfxu+CdsLFKfLcdfY0g3ogS0LrfswK4P4z+hJVhCw6yEsB
	OVt0IdzxtI4BU2cNSmI1Bzyq8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wAH9DUT7h9rfxmYOw--.51904S2;
	Mon, 14 Dec 2026 21:24:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Kristoffer Ericson <kristoffer.ericson@gmail.com>,
	Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: s1d13xxxfb: clear freed regs_save and disp_save pointers on resume
Date: Mon, 14 Dec 2026 21:24:35 +0800
Message-ID: <20261214132435.227801-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wAH9DUT7h9rfxmYOw--.51904S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr45GF4DXrW8try3JFyUtrb_yoW8WryxpF
	sYgF9xtr15Gr4xGrnrAw1xAF1rJa4rtFWYkrW2yws5W343CF48urWkWa45Wr98JFWkWrWU
	KFZF9ay5Gay5uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jEv3nUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RRjs2sf7hQIXAAA3z

In s1d13xxxfb_resume(), s1dfb->regs_save and s1dfb->disp_save are freed
with kfree(), leaving dangling pointers on struct s1d13xxxfb_par.

On a second suspend/resume cycle, s1d13xxxfb_suspend() skips allocating
s1dfb->regs_save because the pointer is still non-NULL, copies register
state into freed memory with memcpy_fromio(), and s1d13xxxfb_resume()
then double-frees s1dfb->regs_save. Clear both pointers to NULL right
after kfree() (clearing disp_save as well for symmetry even though its
allocation path is currently #if 0'd out).

Compile-tested only on x86_64.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/video/fbdev/s1d13xxxfb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/video/fbdev/s1d13xxxfb.c b/drivers/video/fbdev/s1d13xxxfb.c
index ab09790d6268..554b50658ff2 100644
--- a/drivers/video/fbdev/s1d13xxxfb.c
+++ b/drivers/video/fbdev/s1d13xxxfb.c
@@ -979,12 +979,14 @@ static int s1d13xxxfb_resume(struct platform_device *dev)
 		/* will write RO regs, *should* get away with it :) */
 		memcpy_toio(s1dfb->regs, s1dfb->regs_save, info->fix.mmio_len);
 		kfree(s1dfb->regs_save);
+		s1dfb->regs_save = NULL;
 	}
 
 	if (s1dfb->disp_save) {
 		memcpy_toio(info->screen_base, s1dfb->disp_save,
 				info->fix.smem_len);
 		kfree(s1dfb->disp_save);	/* XXX kmalloc()'d when? */
+		s1dfb->disp_save = NULL;
 	}
 
 	if ((s1dfb->display & 0x01) != 0)
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

