Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231725;
	b=dJuK/7JdAcJCROn7WNZotGIyNFkyuHfX+vk0hbDvABSqbUsVovwZ+M4galNHqUmH9n+P
	 YvM4HbEgT18Gfjh+Ok8Z4FlWXETUrDdW+cxw4nhFoaXX8ILWvGxu7lxbDx6ymrbSo2jJr
	 C0FPy8jp/HBo7PxR+OPL18TUjHt3yYKzuGMWLzDW5p8N6Yefg7zUWXwuJfH4WQVEdY2Ko
	 rNXa5AmFKG6yaHTMupTp6NxDT8liVEGLqO0lLlJxoABGSosqBTZAQPr35ZNqRkuJYG0yq
	 PkhvHPmVL/asEhxezi+wj2/QXUKhqW/2BZ5T1GspTK6e+3a9QNu27HSoIlf5DPLRI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231725;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=x+H4QM0Pg1Ymy3F4f41l8oZYnQY+BJint6pcHrcwOL8=;
	b=oliNMWQsOQ5VH2E/NVyE3oEus6dP+CYk9Px1Oc3qU9ju3JPYq+MmrHr+bxxim4/O9QzM
	 BUdv5abtf3W0q6B6bUPAl9NVc4NWQff6WJvlriV0Oyhl2AVaK35eRJARr5DlIg2rtqEsd
	 SYj7OWdt6UKkqt6qDC5VJVdjX0EYnOnLzl8creJNjaiiNlVZVeDUAwjxLVfk1d5xp1iBn
	 Zbj376yrhM4gQniVROqn7zu6mqxj/oJwAcpy4/xY5TRCmu31qHuSlNL9tqNkRPvJlufc+
	 VvoQ6RiQFj0+FrwRkUIRXNR/y+K4ZaL4zRiljfMsumDqpgJU2xmcEXgeYHalSBgQihA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E18D7606A329;
	Mon, 14 Dec 2026 07:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18D7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=x+H4QM0Pg1
	Ymy3F4f41l8oZYnQY+BJint6pcHrcwOL8=; b=zF8i3alTOdP2u/dMMQzLRxXW1L
	sDyhsKxTFarBm6r3xf13IUS3/UOSpVw/jFIn0ZoIW+fQk1hgMe+0g+OHPhH+tV/k
	biXKeBtFNLZBw5DmKz6/Q84pCr0wmZlmimK0/WBX9sgyG7s/wBK+6S1zoms05wgM
	/sczgP3KdOjOqKTyA=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmCZBDlB9rrUA+AA--.47837S4;
	Mon, 14 Dec 2026 15:01:53 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] fbdev: cirrusfb: Release resources on the last framebuffer reference
Date: Mon, 14 Dec 2026 15:01:20 +0800
Message-Id: <20261214070122.51492-3-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDmCZBDlB9rrUA+AA--.47837S4
X-Coremail-Antispam: 1UD129KBjvJXoWxXFyDuF15Jw47ZrWkKrWrAFb_yoW7Jry5pF
	45Cay5trZ8tF12gr4DC3W5ZFnYkFs7tryrCr47Ja9ayr13JrWFgFy8GFy0vFWrA393AF17
	XrW5tw1UC3WqkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU8EfOUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAAEss

An open file can keep fb_info alive past unregister_framebuffer().
Releasing it in cirrusfb_cleanup() triggers the reference count warning
and drops resources that the remaining users can still access.

Move the colormap, mappings and framebuffer cleanup to fb_destroy and
keep the parent device alive until then. Track the VGA port reservation
per device so a delayed cleanup only releases its own ports. Unmap the
Laguna register window when present and balance PCI enablement on both
failure and final cleanup.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/video/fbdev/cirrusfb.c | 35 +++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/video/fbdev/cirrusfb.c b/drivers/video/fbdev/cirrusfb.c
index 2693b5cc053f3e5bb65bc462cdee276e823de5a2..d9fcd04f69f5c2551ff11fd06cf7610efadc57ce 100644
--- a/drivers/video/fbdev/cirrusfb.c
+++ b/drivers/video/fbdev/cirrusfb.c
@@ -355,6 +355,7 @@ enum cirrusfb_dbg_reg_class {
 struct cirrusfb_info {
 	u8 __iomem *regbase;
 	u8 __iomem *laguna_mmio;
+	bool ports_reserved;
 	enum cirrus_board btype;
 	unsigned char SFR;	/* Shadow of special function register */
 
@@ -1855,8 +1856,6 @@ static void cirrusfb_imageblit(struct fb_info *info,
 }
 
 #ifdef CONFIG_PCI
-static int release_io_ports;
-
 /* Pulled the logic from XFree86 Cirrus driver to get the memory size,
  * based on the DRAM bandwidth bit and DRAM bank switching bit.  This
  * works with 1MB, 2MB and 4MB configurations (which the Motorola boards
@@ -1929,15 +1928,16 @@ static void cirrusfb_pci_unmap(struct fb_info *info)
 	struct pci_dev *pdev = to_pci_dev(info->device);
 	struct cirrusfb_info *cinfo = info->par;
 
-	if (cinfo->laguna_mmio == NULL)
+	if (cinfo->laguna_mmio)
 		iounmap(cinfo->laguna_mmio);
 	iounmap(info->screen_base);
 #if 0 /* if system didn't claim this region, we would... */
 	release_mem_region(0xA0000, 65535);
 #endif
-	if (release_io_ports)
+	if (cinfo->ports_reserved)
 		release_region(0x3C0, 32);
 	pci_release_regions(pdev);
+	pci_disable_device(pdev);
 }
 #endif /* CONFIG_PCI */
 
@@ -1956,11 +1956,23 @@ static void cirrusfb_zorro_unmap(struct fb_info *info)
 }
 #endif /* CONFIG_ZORRO */
 
+static void cirrusfb_destroy(struct fb_info *info)
+{
+	struct cirrusfb_info *cinfo = info->par;
+	struct device *dev = info->device;
+
+	fb_dealloc_cmap(&info->cmap);
+	cinfo->unmap(info);
+	framebuffer_release(info);
+	put_device(dev);
+}
+
 /* function table of the above functions */
 static const struct fb_ops cirrusfb_ops = {
 	.owner		= THIS_MODULE,
 	.fb_open	= cirrusfb_open,
 	.fb_release	= cirrusfb_release,
+	.fb_destroy	= cirrusfb_destroy,
 	__FB_DEFAULT_IOMEM_OPS_RDWR,
 	.fb_setcolreg	= cirrusfb_setcolreg,
 	.fb_check_var	= cirrusfb_check_var,
@@ -2030,6 +2042,8 @@ static int cirrusfb_register(struct fb_info *info)
 	/* sanity checks */
 	assert(cinfo->btype != BT_NONE);
 
+	get_device(info->device);
+
 	/* set all the vital stuff */
 	cirrusfb_set_fbinfo(info);
 
@@ -2063,6 +2077,7 @@ static int cirrusfb_register(struct fb_info *info)
 
 err_dealloc_cmap:
 	fb_dealloc_cmap(&info->cmap);
+	put_device(info->device);
 	return err;
 }
 
@@ -2072,10 +2087,6 @@ static void cirrusfb_cleanup(struct fb_info *info)
 
 	switch_monitor(cinfo, 0);
 	unregister_framebuffer(info);
-	fb_dealloc_cmap(&info->cmap);
-	dev_dbg(info->device, "Framebuffer unregistered\n");
-	cinfo->unmap(info);
-	framebuffer_release(info);
 }
 
 #ifdef CONFIG_PCI
@@ -2100,7 +2111,7 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 	info = framebuffer_alloc(sizeof(struct cirrusfb_info), &pdev->dev);
 	if (!info) {
 		ret = -ENOMEM;
-		goto err_out;
+		goto err_disable;
 	}
 
 	cinfo = info->par;
@@ -2140,7 +2151,7 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 	}
 #endif
 	if (request_region(0x3C0, 32, "cirrusfb"))
-		release_io_ports = 1;
+		cinfo->ports_reserved = true;
 
 	info->screen_base = ioremap(board_addr, board_size);
 	if (!info->screen_base) {
@@ -2163,7 +2174,7 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 
 	iounmap(info->screen_base);
 err_release_legacy:
-	if (release_io_ports)
+	if (cinfo->ports_reserved)
 		release_region(0x3C0, 32);
 #if 0
 	release_mem_region(0xA0000, 65535);
@@ -2174,6 +2185,8 @@ static int cirrusfb_pci_register(struct pci_dev *pdev,
 	if (cinfo->laguna_mmio != NULL)
 		iounmap(cinfo->laguna_mmio);
 	framebuffer_release(info);
+err_disable:
+	pci_disable_device(pdev);
 err_out:
 	return ret;
 }
-- 
2.34.1

