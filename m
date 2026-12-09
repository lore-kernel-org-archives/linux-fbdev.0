Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853320;
	b=QC5n9jcea3l3tUKBfg0BR+gj+bP6HQzbqJXjqq80aou+0NZSqnMandghdlnLUED5aZ5M
	 u3UXSoqp8+hTe6qYp0hFJWqREINn4T3vV2QJXMxSO3hWATGmytFYdF9IRnLpvPjvMUiSS
	 yWH6M1tRwaMEPkgu21fXgQ8DwxIjC23fXBJvgeNtiUqKQ9OTLWRawCtFugmjjUbfLS7lk
	 5p92ZVLKC+YI0UBfpJRI7NNrlcjPTqzoYI7j7FpkTAunGpyuLjs9gXRb3uZmuOdqpDkBi
	 W+wAYl6qYNrUFxjW1lrqT5iJWgOucEUaVPSZzYRdn3BkRNp1JIGfdFxWKxE2y3mI+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853320;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lx0kmXwWWcul4HCpxvfNXdWqbEZeiwVkikrh1sJ6SeA=;
	b=cpgsC6+K/9VhBeoZwLk6x/2V1oWN6My1iYMWaxWCyZXe4aR3knnJK4x7ZOnsKWyXXpa0
	 7W8E1tk6Jn5RYs8PSzfW88dWEEyxvGDdCbK1Ct8eGJ1vAYXhibFWPifyZqgHgO5MKnhgQ
	 DsEoa3qdaUL5GsvJUWTknfHCFQXBMP+EFV4NEEqMhHhBvp55irZC5JZ0Lky6CuRyQ8ABe
	 ClFQZc0Qq7rG1s4w9XFnbCykX7vr2E/XG7bRI92jdWXvr1SN0g3Lle3C4lL3JP4QGWyfn
	 8Gt1YDh0VkPrtyt8e+46B047tgwkf2aXVemvclSbLIhhiJTMfNUSC38UST5kNdxJ5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=ObgimaON;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04804606A31A;
	Wed,  9 Dec 2026 21:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=ObgimaON
From: Stian Halseth <stian@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1796853318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Lx0kmXwWWcul4HCpxvfNXdWqbEZeiwVkikrh1sJ6SeA=;
	b=ObgimaONLkwcpYgzjvKxuFs5mXrjozkTf9aHkxT+OxkSG0m0EW4R4F6/IASryDzt2ElX5z
	KpE8bMvZRWwCiouzPD+WDSfw+2LtI4+CsesO+dBTmnwoEs5Qo2W2kfuxYjInTOCUeRA9wR
	SLicPqmFLFQv3H4FQ0viXZwAdPMV1gk=
To: Helge Deller <deller@gmx.de>
Cc: Shixiong Ou <oushixiong@kylinos.cn>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Stian Halseth <stian@itx.no>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: aty128fb: Fix the pcim_request_region() checks
Date: Wed,  9 Dec 2026 22:55:07 +0100
Message-ID: <20261209215507.988368-1-stian@itx.no>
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

pcim_request_region() returns 0 on success and a negative error code
on failure. aty128_probe() tests both calls with "!". That was right
for the request_mem_region() calls they replaced. Those returned a
pointer. Now every probe that gets its regions fails:

  aty128fb: cannot reserve frame buffer memory

Test the return values for non-zero.

Fixes: e36aa3669e0f ("fbdev: aty128fb: Convert to managed PCI and ioremap API")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Stian Halseth <stian@itx.no>
---
Compile-tested only. I have no Rage 128 to test it on.

 drivers/video/fbdev/aty/aty128fb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/aty/aty128fb.c b/drivers/video/fbdev/aty/aty128fb.c
index 6f71c3c63..837bd739a 100644
--- a/drivers/video/fbdev/aty/aty128fb.c
+++ b/drivers/video/fbdev/aty/aty128fb.c
@@ -2017,14 +2017,14 @@ static int aty128_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 
 	fb_addr = pci_resource_start(pdev, 0);
-	if (!pcim_request_region(pdev, 0, "aty128fb FB")) {
+	if (pcim_request_region(pdev, 0, "aty128fb FB")) {
 		printk(KERN_ERR "aty128fb: cannot reserve frame "
 				"buffer memory\n");
 		return -ENODEV;
 	}
 
 	reg_addr = pci_resource_start(pdev, 2);
-	if (!pcim_request_region(pdev, 2, "aty128fb MMIO")) {
+	if (pcim_request_region(pdev, 2, "aty128fb MMIO")) {
 		printk(KERN_ERR "aty128fb: cannot reserve MMIO region\n");
 		return -ENODEV;
 	}
-- 
2.56.1

