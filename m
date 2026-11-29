Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.189.121.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991295;
	b=kemXRFuKEp9odOvV3pRO4pPvyNG7hhYOAINbE60N5DLU21/QMSzjLZiaeoDQQrfu67dx
	 zWwc++MVBlkdfIWJNTWsHLl/GP+ZmwWjXw5ZL7IF1XSMfCozXy1NK6HZYjBJdLvIOwcMf
	 IzfnGwde4P/64U/bdXIkCvO4RVPPflGpXiEu+U4Uv7yomI1CglhcHbsnRLXPWkOEXrVdm
	 dQrabwZVk+aaTqRZlA0XIVisxDX8ECcXTedjKIzWlV7owyZZSO8D588mdc17DKlL5M62Q
	 DytzmyDrKFaK4Y08uLAmvMo7E2nLF18aveqw4v1ELOVg7xXiOU7xD/1mePQ91bdg/xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991295;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZBT0FUzh5wImX+Lx3CSb8pqRX6b22XJInxTx+3jlMX4=;
	b=VrzKU3AF0IYWAUl6SwBont7BIT2f7JnA6cf13zJ8+LxRWvr0aK0j54VBjwW3tAEmLy86
	 TCEes2y9g5yXnKcD0ZVnDR1hvGAvB2V6YN1xHSgCmMqaF1YGVB5AcI1LSYXBl7EqjsOXL
	 kg1mYiCIhPRnFPbFIC7DMtJE+kYosMv8Tdm2s9NUTvJbKEkNbibPAqv5R6P3E/1xPDlnR
	 uDWR/0sf5xMD3i2hcTAr6ph+sV4qrdFWhNry2X7oFk1iNRKeEe8toTE/lgKVoInQmsXmj
	 F90lNM3gKbMXccKnkIhX9F2Dv7zVt8OqqjapIaJFUIsNwgTCh2/rtsgk7N3UOOit5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=itx.no;
	spf=pass smtp.mailfrom=itx.no;
	dkim=pass header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=WUVgvQJt;
	arc=none smtp.remote-ip=91.189.121.228
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81454606A31C;
	Sun, 29 Nov 2026 22:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81454606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=itx.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=itx.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=WUVgvQJt
From: Stian Halseth <stian@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
	t=1795991286;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZBT0FUzh5wImX+Lx3CSb8pqRX6b22XJInxTx+3jlMX4=;
	b=WUVgvQJt23z3dvSiPNKa5vcFOICSeoA9XozRPI/MfHad7djV3tzLoBnW8nVPkKPap0ix3c
	IUTOSwWBu5l3IqINWFsPZogiwPvEI4JVWLZjKpPbyQwRCdO1ZpmTmIvuEhKAnqBb0DrLQe
	5DVKlyksPoqndso1fqAmW4omQRA+8S4=
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Shixiong Ou <oushixiong@kylinos.cn>,
	Stian Halseth <stian@itx.no>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: atyfb: Fix the pcim_request_region() check
Date: Sun, 29 Nov 2026 23:27:47 +0100
Message-ID: <20261129222747.499487-1-stian@itx.no>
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
on failure. atyfb_pci_probe() tests it with "!". That was right for
request_mem_region(), which it replaced and which returned a pointer.
Now every probe that gets its region fails:

  atyfb 0000:01:02.0: probe with driver atyfb failed with error -16

On a Sun Ultra 5 (onboard Mach64) there is no framebuffer console.
The screen stops at the early boot messages.

Test the return value for non-zero.

Tested on a Sun Ultra 5 with 7.3.6: atyfb binds the onboard Mach64
and fbcon takes over the console.

Fixes: 27c97be7f3c6 ("fbdev: atyfb: Convert to managed PCI and ioremap API")
Closes: https://github.com/sparclinux/issues/issues/133
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Stian Halseth <stian@itx.no>
---
aty128fb has the same inverted check twice, from e36aa3669e0f
("fbdev: aty128fb: Convert to managed PCI and ioremap API"). I have no
Rage 128 to test a fix on, so it is not part of this patch.

 drivers/video/fbdev/aty/atyfb_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/aty/atyfb_base.c b/drivers/video/fbdev/aty/atyfb_base.c
index b1f3364..d19949c 100644
--- a/drivers/video/fbdev/aty/atyfb_base.c
+++ b/drivers/video/fbdev/aty/atyfb_base.c
@@ -3549,7 +3549,7 @@ static int atyfb_pci_probe(struct pci_dev *pdev,
 	/* Reserve space */
 	res_start = rp->start;
 	res_size = resource_size(rp);
-	if (!pcim_request_region(pdev, rp - pdev->resource, "atyfb"))
+	if (pcim_request_region(pdev, rp - pdev->resource, "atyfb"))
 		return -EBUSY;
 
 	/* Allocate framebuffer */
-- 
2.43.0

