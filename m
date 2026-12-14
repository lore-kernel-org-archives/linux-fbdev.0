Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231734;
	b=vv9L32w89CfusP7/DKcLCr/OUI2AzCDcnLnsbtBMiHqzmdnJlYhYuTEnLHrN28G1pkAy
	 1LmyvPXzib8Gmnj+95DJybPYh4yd3QE94BXCPfCcrZN3Bg9CuevivjmapsM9y3urn376n
	 1EZKP929aCH+0/na4i2Xm5O1GVLTYk08+SNObI+j58uBxy6yggjtLbqyhuy19AiKl2g74
	 tjKmYcs3t2Ngg/0qLUmXh/Sw+yfP+3PuYkjzZfaYZDLYWSpvTlbQfPjTKKIKtA218HiVs
	 fAGYM0d9TCB0MTquv6yLcCRp4TyiMpeAAfxlo7JxQAxF5bfekKCjft15EZRHNl7Sx8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231734;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w5TtZFQOcljkb7GeXBPvKNhpbphuMHQpv7D+LS/wIRs=;
	b=4zUVrP6NqQJv6nuQ1ySnxxCux0qoaBmnPL7/ojYnVLruJI238Vd++CLDOZqfNsYSec+S
	 GJWvQwGTTutw8Q36yLy9y5LWitZwzkxikrdMcUYN/E51BXeoXoiAjBHLtXVgojMaaxI2h
	 MnRE8HobxlzZG36ZVGV0uLxTsDIJoUdws+1e5PZH5eDsPOICrO7NjxyPWtlGX1ci0xBIB
	 LIb+sbHpjlTW10eKAj6m60nrqZJ5DZHT7JTADhYKRT4JJaO6LK6DYrE/iosbOKHz0sNPE
	 6vh9F/cRJAuXtGGCyxQDanzd87IHXrKsswR2lRELYp0DBflwVylbNwLWkF0BKTvV9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 500EB606A32E;
	Mon, 14 Dec 2026 07:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=w5TtZFQOcl
	jkb7GeXBPvKNhpbphuMHQpv7D+LS/wIRs=; b=tzUf6hYZu6qq84mw0oV5dxvyTw
	1WvYb1HHQ1geLQtlk1wItH6BpA1ZUDSrZc+KaAKlDdBQ5zWuEG6Hsrv515h+2BkU
	55Dc4TSfaRRgt+CHuepOH1QkLqm+z/0xbniAIgvP3QOXpwsTpKc0h82cEm6M/h8S
	9/UKfS0M/9WJDcj80=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmCZBDlB9rrUA+AA--.47837S6;
	Mon, 14 Dec 2026 15:02:04 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: Shixiong Ou <oushixiong@kylinos.cn>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] fbdev: matrox: Keep mappings alive until deferred removal completes
Date: Mon, 14 Dec 2026 15:01:22 +0800
Message-Id: <20261214070122.51492-5-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkDmCZBDlB9rrUA+AA--.47837S6
X-Coremail-Antispam: 1UD129KBjvJXoWxZw1DCw17Ww1UJr43WF4xtFb_yoWrKFykpF
	Z5JFyYkF98JF17WrsrAFWDX3WFk3WxJ345Kry2vFZa9rn8X3y8ZrWrXFWjqayfJ397Kr1x
	Arnay3WUWr97uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQj14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYI
	kIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2
	z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr
	1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_
	Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4
	xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8
	JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20V
	AGYxC7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCF
	x2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14
	v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY
	67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2
	IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUySoXUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAAGsu

matroxfb_remove() marks the device dead and returns while the
framebuffer is in use. The last close finishes removal. With managed
resources, the driver core unmaps the registers and video memory as
soon as the PCI remove callback returns. The console can still access
the framebuffer in the meantime.

Restore explicit mapping and region management so that the existing
deferred cleanup releases them. Hold a PCI device reference across
deferred removal and balance pci_enable_device() on probe failure
and final cleanup.

Fixes: b2c3a91e2ba88 ("fbdev: matrox: Convert to managed PCI and ioremap API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/video/fbdev/matrox/matroxfb_base.c | 40 +++++++++++++++-------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/fbdev/matrox/matroxfb_base.c
index 24d312c29fb64a8a98615f94e93dae7a6f31e5b0..c1890aca5054d352d7674ae9381b68fe437d47ea 100644
--- a/drivers/video/fbdev/matrox/matroxfb_base.c
+++ b/drivers/video/fbdev/matrox/matroxfb_base.c
@@ -374,6 +374,12 @@ static void matroxfb_remove(struct matrox_fb_info *minfo, int dummy)
 	unregister_framebuffer(&minfo->fbcon);
 	matroxfb_g450_shutdown(minfo);
 	arch_phys_wc_del(minfo->wc_cookie);
+	iounmap(minfo->video.vbase.vaddr);
+	iounmap(minfo->mmio.vbase.vaddr);
+	release_mem_region(minfo->video.base, minfo->video.len_maximum);
+	release_mem_region(minfo->mmio.base, minfo->mmio.len);
+	pci_disable_device(minfo->pcidev);
+	pci_dev_put(minfo->pcidev);
 	kfree(minfo);
 }
 
@@ -1708,14 +1714,10 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 		goto fail;
 	}
 	memsize = b->base->maxvram;
-	if (!devm_request_mem_region(&minfo->pcidev->dev, ctrlptr_phys, 16384,
-				     "matroxfb MMIO")) {
+	if (!request_mem_region(ctrlptr_phys, 16384, "matroxfb MMIO"))
 		goto fail;
-	}
-	if (!devm_request_mem_region(&minfo->pcidev->dev, video_base_phys,
-				     memsize, "matroxfb FB")) {
-		goto fail;
-	}
+	if (!request_mem_region(video_base_phys, memsize, "matroxfb FB"))
+		goto failCtrlMR;
 	minfo->video.len_maximum = memsize;
 	/* convert mem (autodetect k, M) */
 	if (mem < 1024) mem *= 1024;
@@ -1725,19 +1727,19 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 		memsize = mem;
 	err = -ENOMEM;
 
-	minfo->mmio.vbase.vaddr = devm_ioremap(&minfo->pcidev->dev, ctrlptr_phys, 16384);
+	minfo->mmio.vbase.vaddr = ioremap(ctrlptr_phys, 16384);
 	if (!minfo->mmio.vbase.vaddr) {
 		printk(KERN_ERR "matroxfb: cannot ioremap(%lX, 16384), matroxfb disabled\n", ctrlptr_phys);
-		goto fail;
+		goto failVideoMR;
 	}
 	minfo->mmio.base = ctrlptr_phys;
 	minfo->mmio.len = 16384;
 	minfo->video.base = video_base_phys;
-	minfo->video.vbase.vaddr = devm_ioremap_wc(&minfo->pcidev->dev, video_base_phys, memsize);
+	minfo->video.vbase.vaddr = ioremap_wc(video_base_phys, memsize);
 	if (!minfo->video.vbase.vaddr) {
 		printk(KERN_ERR "matroxfb: cannot ioremap(%lX, %d), matroxfb disabled\n",
 			video_base_phys, memsize);
-		goto fail;
+		goto failCtrlIO;
 	}
 	{
 		u_int32_t cmd;
@@ -1952,6 +1954,13 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 	return 0;
 failVideoIO:;
 	matroxfb_g450_shutdown(minfo);
+	iounmap(minfo->video.vbase.vaddr);
+failCtrlIO:
+	iounmap(minfo->mmio.vbase.vaddr);
+failVideoMR:
+	release_mem_region(video_base_phys, minfo->video.len_maximum);
+failCtrlMR:
+	release_mem_region(ctrlptr_phys, 16384);
 fail:;
 	return err;
 }
@@ -2060,12 +2069,14 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 		return -ENODEV;
 	}
 	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
-	if (pcim_enable_device(pdev))
+	if (pci_enable_device(pdev))
 		return -1;
 
 	minfo = kzalloc_obj(*minfo);
-	if (!minfo)
+	if (!minfo) {
+		pci_disable_device(pdev);
 		return -ENOMEM;
+	}
 
 	minfo->pcidev = pdev;
 	minfo->dead = 0;
@@ -2109,9 +2120,12 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 
 	err = initMatrox2(minfo, b);
 	if (!err) {
+		/* The last close can run after PCI removal. */
+		pci_dev_get(pdev);
 		matroxfb_register_device(minfo);
 		return 0;
 	}
+	pci_disable_device(pdev);
 	kfree(minfo);
 	return -1;
 }
-- 
2.34.1

