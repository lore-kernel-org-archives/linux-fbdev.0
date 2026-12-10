Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907349;
	b=igBlRlFgsu9/7i2kn3QtjOhgJLJ+x58b59N1Ok+jqlSWPgVrASm/omCAQxxFUD/+Ps9J
	 WkZKswTyJntiQ87TU+5bMszskie9mvWE4OCexaJBCj3+Wyu/VEpWQo28nT8BeogUvAYle
	 zPGGem2clzqlRFkimDcYnObhrj3vk3NC2iHBdUOJeRbY7GyWSMbJEP+bC6/5L3jdM/o7N
	 9Rq+vqfMvJtN5KL+wrLzrn6gyvde1g45/Wwdrw6EQgC4t/G6XsbqWOFG1aFldWLu1X5di
	 a1AWcchbSAScF5ZGhOEo3N/BL/r7xIS+Qd7ZzgujRZQ7QAgCZVQcf4WKTKOOFBzRaTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907349;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=KRC4yzp1F+WbyqvpegOZc/ep8Mv2J35o9KMG0ki+QUM=;
	b=XvqPT3xE4N7CfJ6l32kr/no2QRvo6jmMURjqYfmpcgtio7YqGn8PosJyKo9ZfKGhMO0T
	 kcw7hXoNH6Ns9fdyDWd5dnWoQJwdGKHF7WJgR0tHLvTZfqTF/ZE+RSFUV0Yx+u38qNvnI
	 eXvwoVj57gx2S3MKItXm/i9pNwdlVE48hZs3c58xeGUR6CYmKBjrvqF5wRuvvPAVkAI5+
	 lX55Yu1U680bGaSoR84zNljRxKcJ+Ih+uewZv+I22S0EBAco1huje9+JlDdYXMdxUXMkf
	 MFnCh3rf2OemnWaiyZflXI5Gt++noIwLZ9PKc9ZSIjNtlELmIR+UabGgMMivX+3pTug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="U5X6nA/h";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DCA606A327;
	Thu, 10 Dec 2026 12:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DCA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U5X6nA/h
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076da55a;
	Thu, 10 Dec 2026 20:55:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Kees Cook <kees+treewide@kernel.org>,
	Pan Chuang <panchuang@vivo.com>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: pxa3xx-gcu: set resource_mem before misc_register()
Date: Thu, 10 Dec 2026 20:55:39 +0800
Message-ID: <20261210125541.1020579-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa260061ad703a1kunm4021db7f93c8c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTU0eVkpJH05NH0ofTUodSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=U5X6nA/h1gUmXbbr2E+bGjqk1ce4Dk83G/TmcKZtRkdvML7VCdOtNBQzEHUK7p5ic9sP9DvENY02p9u6j3wqcg2L/XANM6+fmd8K3fPWJBqdjKq6J8Ng6I6Dxakas2QmJJWJRoNgp1p9EqraIkiceaKJWdGRj4bymrwIEuWkoKM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=KRC4yzp1F+WbyqvpegOZc/ep8Mv2J35o9KMG0ki+QUM=;
	h=date:mime-version:subject:message-id:from;

pxa3xx_gcu_probe() publishes /dev/pxa3xx-gcu with misc_register() and
only afterwards stores the memory resource in priv->resource_mem.
misc_register() registers the misc device and, with devtmpfs, creates
the node before it returns, so from that point on a process that can
open the node (root by default, as no mode is set) can call mmap().
The .mmap callback pxa3xx_gcu_mmap() dereferences priv->resource_mem
with no NULL check: resource_size(priv->resource_mem) reads
resource->end of a NULL pointer, which is a kernel oops (NULL pointer
dereference at address 8 on a 64-bit resource_size_t kernel, as in the
test below).  The pgoff==0 branch of the same callback likewise
dereferences priv->dev, which is also still NULL at that point.

Move both assignments (priv->resource_mem = r; priv->dev = dev;) in
front of misc_register().  Both values are already available there
(r from devm_platform_get_and_ioremap_resource(), dev is the probe
parameter) and neither assignment has a failure path, so the existing
error handling is unchanged.  The priv->resource_mem ordering dates
back to the initial commit; priv->dev = dev was added after
misc_register() by commit 02c486f48343 ("pxa3xx-gcu: pass struct device to
dma_mmap_coherent") and is moved for the same reason.

Trace from a v7.3 KASAN test kernel with an unmodified pxa3xx_gcu
module: a test module held the probe thread for 1 s right after
misc_register() with a kretprobe, and a process that opened the node in
that window called mmap() with the MMIO pgoff:

 BUG: KASAN: null-ptr-deref in pxa3xx_gcu_mmap+0x87/0x1d0 [pxa3xx_gcu]
 Read of size 8 at addr 0000000000000008 by task trigger/83
 Call Trace:
  <TASK>
  pxa3xx_gcu_mmap+0x87/0x1d0 [pxa3xx_gcu]
  __mmap_region+0xe43/0x1880
  mmap_region+0x322/0x360
  do_mmap+0x779/0xd30
  ...
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000008
 Oops: 0000 [#1] SMP KASAN NOPTI
 RIP: 0010:pxa3xx_gcu_mmap+0x87/0x1d0 [pxa3xx_gcu]
 CR2: 0000000000000008

0x8 is the offset of end in struct resource on this 64-bit kernel.  On
a kernel without KASAN the same load faults and the mmapping process
dies on the Oops.

Fixes: 364dbdf3b6c3 ("video: add driver for PXA3xx 2D graphics accelerator")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/video/fbdev/pxa3xx-gcu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the pxa3xx-gcu module built from an unmodified v7.3 source: with the
probe window held open with a kretprobe, a userspace mmap() of
/dev/pxa3xx-gcu hit the NULL deref above in 3/3 runs; with this patch
applied the same mmap succeeded and the guest shut down cleanly in 1/1
run.  The probe order is unchanged on master b83b037f934ea2bc; there
the patch was only applied and checkpatch --strict-checked, not run.
The same mmap() of a fully probed device is not affected: the size
check and the remap still run exactly as before.

A reproducer is available privately on request.

diff --git a/drivers/video/fbdev/pxa3xx-gcu.c b/drivers/video/fbdev/pxa3xx-gcu.c
index 052a6535cdb2..540e9ad73d74 100644
--- a/drivers/video/fbdev/pxa3xx-gcu.c
+++ b/drivers/video/fbdev/pxa3xx-gcu.c
@@ -626,6 +626,9 @@ static int pxa3xx_gcu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	priv->resource_mem = r;
+	priv->dev = dev;
+
 	/* register misc device */
 	ret = misc_register(&priv->misc_dev);
 	if (ret < 0) {
@@ -650,8 +653,6 @@ static int pxa3xx_gcu_probe(struct platform_device *pdev)
 	}
 
 	platform_set_drvdata(pdev, priv);
-	priv->resource_mem = r;
-	priv->dev = dev;
 	pxa3xx_gcu_reset(priv);
 	pxa3xx_gcu_init_debug_timer(priv);
 
-- 
2.43.0

