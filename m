Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312387;
	b=EeRyc2BWn1xma9yiQh4sIFx+AP9rP9SG+y7p638D1B6zhpaihqJf+bA1eXVydQ11iiBI
	 mQ7g79XKIcIwZPGz89tNKps1l/eGPorHRoibRsTbDzlxS/pbehFgDtYHYJLV/AOYGRkRJ
	 Nk2AQRPjegDp0QCsGBVhLUmEL78hIPWLA3NmJJkbXMwCVRS8y7+dyv8tZs8YAyDDmvl6R
	 Oi4z0rUmCR8FV4a/CTnQll/cGpijxPLW+QztZnzWcqy1ZCLAKUraqNoQuxlbMylYu2B0A
	 Dt0JscZeJSRBJEJNz5ZDOhcHOgvi+wkeoeBGaYqjMMcPSfn3MbqmnkFcI3tQxJIKWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312387;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Lw7XbYuH9HO+5NZsx7Pd9lalq1A+1M4j6ptBht382Xc=;
	b=N7l+e4oxwevmiHM/Eyu+a5AF0awB8UWv0NmwHxv55E/n7XeElKC5tEh2UT+gKpKj/tXP
	 LGCiYLxrXCxnvIE6Yv9jhiayhsJFM7HA71LRbA4A9HWzONszo/J+POIWsZsGb1AibVyB8
	 8BlDUqeII54hD6jOWNYTy8X0sy0hy1nDd5gm/Wkg/l4tZlIPMwUxUz1BgW+H/JhYPfU/o
	 CaQvsG2Mszfz7c3ueYZWQkwtpa8VxtU6WJAd48omCyaQ6wYCQ4rxq0JBDgGsCNqBa+yxS
	 dxZhtGfy1oMzxsILIt4JvY94C5XcuFbgBPetuzor67bMo/G6berr7kv8kPCTWf3T4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 772D1606A31D;
	Tue, 15 Dec 2026 05:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Lw7XbYuH9H
	O+5NZsx7Pd9lalq1A+1M4j6ptBht382Xc=; b=5MsMuOqN1jIYwuRK6OXDU66/xh
	hbnxDQmjQaKL7XkDcD46Pq9WM62xj/6PP6ryzpwzTjOUoOArYLl96IPJ/HCgmy4a
	23G7eP58/CSSGyNPP6LgbL1Bc4RUr7waghNIrnVGFDOlzJPT/DzwZam5s7wAMsUx
	K9yq9oJh1scwSIppc=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBmK8VyzyBr8Q5LAA--.6989S2;
	Tue, 15 Dec 2026 13:26:11 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] fbdev: arkfb: release the DAC after unregistering the framebuffer
Date: Tue, 15 Dec 2026 13:26:10 +0800
Message-Id: <20261215052610.37244-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBmK8VyzyBr8Q5LAA--.6989S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZrW3GrWxKw18WFWxAw4UCFg_yoW8WF43pF
	s5JFWYkrZrtF48Ca1DCF1IgFyrA3WaqryFkFW7tw1SvFn8ArW0vrW8tFyjga98ArZ7Cr4I
	qF98K3yDWFZ8uFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8mZX5UUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUIBWsgA2BfPQAAsA

Unregistering the framebuffer can call arkfb_release() through
fbcon. The release callback still needs the DAC to set the display
mode. KASAN reported a use-after-free during PCI device removal:

  BUG: KASAN: slab-use-after-free in arkfb_release+0x1f6/0x200
  Call Trace:
   arkfb_release+0x1f6/0x200
   fbcon_release+0x82/0x270
   fbcon_fb_unbind+0x25b/0x3d0
   unregister_framebuffer+0x2cf/0x350
   ark_pci_remove+0x124/0x1d0

Keep the DAC alive through unregister_framebuffer(). Release it
after unmapping the framebuffer, as in the probe error path.

The fix was compile-tested on x86-64 with W=1 on Linux 7.3.1.
No runtime test of the fix was performed.

Fixes: 681e14730c73 ("arkfb: new framebuffer driver for ARK Logic cards")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/video/fbdev/arkfb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/arkfb.c b/drivers/video/fbdev/arkfb.c
index 195dbf4a5..87cbd030f 100644
--- a/drivers/video/fbdev/arkfb.c
+++ b/drivers/video/fbdev/arkfb.c
@@ -1089,11 +1089,11 @@ static void ark_pci_remove(struct pci_dev *dev)
 	if (info) {
 		struct arkfb_info *par = info->par;
 		arch_phys_wc_del(par->wc_cookie);
-		dac_release(par->dac);
 		unregister_framebuffer(info);
 		fb_dealloc_cmap(&info->cmap);
 
 		pci_iounmap(dev, info->screen_base);
+		dac_release(par->dac);
 		pci_release_regions(dev);
 /*		pci_disable_device(dev); */
 
-- 
2.34.1

