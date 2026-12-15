Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332515;
	b=BBbHaJqGNUDviiRSReT27+L4dP8zimXZOUkx8ZiwdqkImOxPoRzNvCRyBBI9EmCW1P9n
	 f69J4j7V4b4PX/Pwcml+XvKE7t9xPih09rByHmBgzw8kuEniMbhQrls5d4US0NykfPkmk
	 lGtbG/nYQ/zEpkL1i5G+qpgZahvLlS1GKD0VJ7kESmidgLErw31Nzzy6n+xuaSKPIPcGI
	 QNLpvSx5FM/jH1hJrMH2elunU1mtuv/moUc4m5eNSjLz4Z9cHTqrtFn76TGvWiVnCJUm0
	 qBUUHTgQI2n8zckgHX4pbX0aBl2oM+JM1U+vIVgtT73O7Drlen1UZLCTgsnEg76Plmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332515;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jAjMko4gV1gPPaXgvMVKnbOXsQGIyVVRoO55V1mo2YA=;
	b=kurCWFzOd4ZZ4CIqM9+O5VNxWM+YJJ/WhQ80oLoEW65H5I8IqXtSCKBzRxTsIvtbaPvG
	 QJzSDl2rbg3w9W6zDSmM9gs3VbbMQU9ofjfPJD13FlfZ/dueL29W0L85OdBSr2yMVfU5o
	 NuFi64M1grX3Sn2andyzDB0oYUZyPbsoYkptk8Cx+mOvKbe+vcTiiZ8yPtL3scEJZc1I3
	 xG6vrOgo47j0m/ejpn9AeOVQ1Y1M5XmT5ICY+TTyNXJbsAJT00cd3plW6c7BpS7RZNfke
	 C6GFEyDOPxShz8y/f4QSnswjlRTHp/ta2mM0EAiN1tb24X4oQPambHFxMIn7GU+QGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB37F606A31D;
	Tue, 15 Dec 2026 11:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB37F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=jAjMko4gV1
	gPPaXgvMVKnbOXsQGIyVVRoO55V1mo2YA=; b=vy9U8dD4zTzzfn7AzcbJWVzgfM
	HIWAg4GAza/EDFw0QZFV+JDCQbQZPk1LWO2AGIeRI5DDD73vRa0Hu9XJa0PBASDe
	c0siOVSrXLdzQn5p7LMfeyrb7Hv4jhYsRVflSbOpe/gKSeXEfT0AgnaoUI9JRxMR
	Da/OxRbIKOv1GIP2E=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBGDpUFHiFrlr1NAA--.59963S2;
	Tue, 15 Dec 2026 19:01:40 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Shixiong Ou <oushixiong@kylinos.cn>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH v2 1/2] Revert "fbdev: matrox: Convert to managed PCI and ioremap API"
Date: Tue, 15 Dec 2026 19:01:23 +0800
Message-Id: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkBGDpUFHiFrlr1NAA--.59963S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWryDGF4DCr4rJw1rZFyDAwb_yoWrZFyUpF
	Z5GFWYkF15JF17Wrs7AFWDu3WFk3Wxtry5Kry2vrZa9Fn8XrW8Zr4rXFWqqFW5J3sxKr17
	ArsYy3WUWr9ruF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9C14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw4l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JU-L0nUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUICWsgAYCXyAAAsQ

This reverts commit b2c3a91e2ba88aa3d671265c79b5eb321f96ed1e.

matroxfb_remove() marks the device dead and defers framebuffer
teardown if either display head is still in use. The driver core
releases the managed register and video memory mappings as soon
as the PCI driver detaches. A subsequent console redraw can then
access an unmapped address and fault.

Restore explicit management of the mappings and memory regions
so they are released during framebuffer teardown. The next patch
restores managed PCI enablement separately.

Fixes: b2c3a91e2ba88 ("fbdev: matrox: Convert to managed PCI and ioremap API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Split the revert from the PCI enablement fix as requested by Helge.

Please take both patches together. This series addresses the premature
unmapping on detach. It leaves the driver's deferred region release
and existing userspace mappings unchanged.

 drivers/video/fbdev/matrox/matroxfb_base.c | 30 ++++++++++++++--------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/fbdev/matrox/matroxfb_base.c
index 24d312c29fb64a8a98615f94e93dae7a6f31e5b0..ac04a19b684923bf3f1d369a22fa6798d930d82b 100644
--- a/drivers/video/fbdev/matrox/matroxfb_base.c
+++ b/drivers/video/fbdev/matrox/matroxfb_base.c
@@ -374,6 +374,10 @@ static void matroxfb_remove(struct matrox_fb_info *minfo, int dummy)
 	unregister_framebuffer(&minfo->fbcon);
 	matroxfb_g450_shutdown(minfo);
 	arch_phys_wc_del(minfo->wc_cookie);
+	iounmap(minfo->mmio.vbase.vaddr);
+	iounmap(minfo->video.vbase.vaddr);
+	release_mem_region(minfo->video.base, minfo->video.len_maximum);
+	release_mem_region(minfo->mmio.base, 16384);
 	kfree(minfo);
 }
 
@@ -1708,13 +1712,11 @@ static int initMatrox2(struct matrox_fb_info *minfo, struct board *b)
 		goto fail;
 	}
 	memsize = b->base->maxvram;
-	if (!devm_request_mem_region(&minfo->pcidev->dev, ctrlptr_phys, 16384,
-				     "matroxfb MMIO")) {
+	if (!request_mem_region(ctrlptr_phys, 16384, "matroxfb MMIO")) {
 		goto fail;
 	}
-	if (!devm_request_mem_region(&minfo->pcidev->dev, video_base_phys,
-				     memsize, "matroxfb FB")) {
-		goto fail;
+	if (!request_mem_region(video_base_phys, memsize, "matroxfb FB")) {
+		goto failCtrlMR;
 	}
 	minfo->video.len_maximum = memsize;
 	/* convert mem (autodetect k, M) */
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
+failCtrlIO:;
+	iounmap(minfo->mmio.vbase.vaddr);
+failVideoMR:;
+	release_mem_region(video_base_phys, minfo->video.len_maximum);
+failCtrlMR:;
+	release_mem_region(ctrlptr_phys, 16384);
 fail:;
 	return err;
 }
@@ -2060,8 +2069,9 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 		return -ENODEV;
 	}
 	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
-	if (pcim_enable_device(pdev))
+	if (pci_enable_device(pdev)) {
 		return -1;
+	}
 
 	minfo = kzalloc_obj(*minfo);
 	if (!minfo)
-- 
2.34.1

