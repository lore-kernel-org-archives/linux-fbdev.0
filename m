Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182669;
	b=VlJDWgF7l4mDzA7LVbaaxdsVp1NOl6vVuhZoDJvzTCGqLKTrszOdbOX2hOHFhG/odfA2
	 Xi3Vv7NVYHs6Xv0UPYryYKeJhUpqR+k9mdv5kbe/l09KUJEKf+WR7lz+QYNAtvAXPtqtu
	 cG1D/SeUBe37qfX7in+LHj3wnn8X41H5F80sNaqnmXpnvjamQpBculubwTPMkuFuxBTeX
	 6zmdU0vSCBabKdz9BcQhUiEgP44Wc9TVubbFxfgk10d7pOpoI5Gp3t7Nph7Y7ISzqW5ev
	 Uk46FEk+aUPkDlXnIoQx2++m7VgIeveVcCQbFgOmZzAwBO2LNeuiwivtRQqd6rscasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182669;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=8Hqpw3I8qrn4mjEZ3gV+xobFx5+R6fM7gJdR9sPjC8w=;
	b=P6RuE2k/V9iaCTObqf6C0HLo6ZjktEBupTGfcso+HVbpVc6nP/A7TildlYX7yQHF4DLp
	 opmIS2w8PAM59uT2LQRfamteSlTTphpkF/RiSbicogEA03eKtdMzZD/xSJ6jMe98grtcU
	 boc21plGejWXvMHFB+S25sKhlyzvF/nH9CpE6C7vS2YWxcqR77c4fKzcHDPMcDvQ8B0wA
	 Z+SYltxPQyX0yxlk1GsM+K9QNPciOBmtVjX5UHKNEi++6cscT9Mdm1P57VUUBpcRg3RZL
	 AtdUf6IEyTV8K4K/maXPxN4MNd4zwZ4smykPfwuZ91fHShlTx4LaFOvYufIh23oJCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qYl3PI9t;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCDF606A31A
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 03:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qYl3PI9t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=8H
	qpw3I8qrn4mjEZ3gV+xobFx5+R6fM7gJdR9sPjC8w=; b=qYl3PI9t4XDPTBGyMN
	2ZRgxKwEaEFABGB16QWM2gZoKM/8Z4Pd3DSn7hvU9vBMMWtdmMHAGP8OJvsCPb2z
	wHy52Yo2jtUHMwRBia06+romLDUz75ufGhI8Srw3VSLM3z5BYQpNfzgBD+N9IN6q
	LF6+WvGPk3y9r62wx8FSsSwI8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDn_3Rpkg9rIlO+Lw--.18951S2;
	Wed, 02 Dec 2026 11:37:14 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] staging: sm750fb: Unmap PCI resources on framebuffer probe failure
Date: Wed,  2 Dec 2026 11:37:12 +0800
Message-Id: <20261202033712.3970503-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDn_3Rpkg9rIlO+Lw--.18951S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWUXw1UZw4xKw45Kr48WFg_yoW5Wr4fpa
	48Z3W5ury8tws8uF1UtF4kZry3CFyft34xG3sFyw1rur18tFyFvrW5ta4DAr93JFZ7Cw1U
	Zas8Gw4UW347tFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRLmiAUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Qtdy2sPkmt-uAAA3q

hw_sm750_map() allocates the PCI region and maps both the
registers and video memory, but not freed on probe failure,
causing a potential leak. Add a unmap helper and call it
on probe failure. Also call arch_phys_wc_del() as done in
lynxfb_pci_remove() and change the error label.

Fixes: 81dee67e215b ("staging: sm750fb: add sm750 to staging")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/staging/sm750fb/sm750.c    | 10 +++++-----
 drivers/staging/sm750fb/sm750.h    |  1 +
 drivers/staging/sm750fb/sm750_hw.c |  7 +++++++
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index 6ce02ea48d2c..6e5c6de2fcfb 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -1024,13 +1024,15 @@ static int lynxfb_pci_probe(struct pci_dev *pdev,
 	for (fbidx = 0; fbidx < max_fb; fbidx++) {
 		err = sm750fb_framebuffer_alloc(sm750_dev, fbidx);
 		if (err)
-			goto release_fb;
+			goto release;
 	}
 
 	return 0;
 
-release_fb:
+release:
 	sm750fb_framebuffer_release(sm750_dev);
+	arch_phys_wc_del(sm750_dev->mtrr.vram);
+	hw_sm750_unmap(sm750_dev);
 	return err;
 }
 
@@ -1043,9 +1045,7 @@ static void lynxfb_pci_remove(struct pci_dev *pdev)
 	sm750fb_framebuffer_release(sm750_dev);
 	arch_phys_wc_del(sm750_dev->mtrr.vram);
 
-	iounmap(sm750_dev->mmio);
-	iounmap(sm750_dev->vmem);
-	pci_release_region(pdev, 1);
+	hw_sm750_unmap(sm750_dev);
 	kfree(g_settings);
 }
 
diff --git a/drivers/staging/sm750fb/sm750.h b/drivers/staging/sm750fb/sm750.h
index fd1cf9eb5797..b7f33fbf2138 100644
--- a/drivers/staging/sm750fb/sm750.h
+++ b/drivers/staging/sm750fb/sm750.h
@@ -178,6 +178,7 @@ static inline unsigned long ps_to_hz(unsigned int psvalue)
 }
 
 int hw_sm750_map(struct sm750_dev *sm750_dev, struct pci_dev *pdev);
+void hw_sm750_unmap(struct sm750_dev *sm750_dev);
 int hw_sm750_inithw(struct sm750_dev *sm750_dev, struct pci_dev *pdev);
 void hw_sm750_init_accel(struct sm750_dev *sm750_dev);
 int hw_sm750_de_wait(void);
diff --git a/drivers/staging/sm750fb/sm750_hw.c b/drivers/staging/sm750fb/sm750_hw.c
index c4358d3e5091..fd357527ba4c 100644
--- a/drivers/staging/sm750fb/sm750_hw.c
+++ b/drivers/staging/sm750fb/sm750_hw.c
@@ -64,6 +64,13 @@ int hw_sm750_map(struct sm750_dev *sm750_dev, struct pci_dev *pdev)
 	return ret;
 }
 
+void hw_sm750_unmap(struct sm750_dev *sm750_dev)
+{
+	iounmap(sm750_dev->vmem);
+	iounmap(sm750_dev->mmio);
+	pci_release_region(sm750_dev->pdev, 1);
+}
+
 int hw_sm750_inithw(struct sm750_dev *sm750_dev, struct pci_dev *pdev)
 {
 	struct initchip_param *parm;
-- 
2.25.1

