Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049029;
	b=2lsRS60EK7Xrib5llxH+WYAii4XxCoEacCZpn2NDEojhs4/kpLqbfyRKLYmo+PcaknS7
	 EdeS/i/9uc1my/j2aK+eXfh4zevhITDdaoMkL4+Z5Y+tDKeaioL61fMGJw06v3c4cW6e0
	 EQ3HGhGoYovBi0ctBsvPvdHSq/cb4m9kLG4BSgnGgrY4Q7ooRYOgWVNIDkfSNE8mbl4BZ
	 MWx5VQMYMPKD7qy3LkJ8ObmT97J+rXoQrnCCfDsP32s9kZ4gJvYnkPeE/WJ6S606dmWUO
	 5sZqWeW825JIzTqlYDxVHjtmCyGJBnuCkurni11VHCihypOUbZvcQox5HxvBuXYdBrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049029;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=HiXcDYf/yUWDjbQy0ozRZ2DJ98FjkCR6VirtEIxLbNc=;
	b=yIFvwBgpP3+qQK4m8bA9dTpDK00CTHbXhVdcd3qDK8MelmtXGUWP456equwo8RLjQLjT
	 DHgTkM/M78eutBFY+bhka5bEi1znLMiYEJfUEthOjma9Wlwa+MwMUY/qx/Rpo2Ii4uR0F
	 8ZUMdn5VCZCzFZzLpOeksQ5cZc4/fEHYwOzg565gqdy/5O+EX8G8CluacGjdspTthh0aK
	 Ysa4GuXStAPlAg2NWz1g/VyL3C2zgqbm5BVj2hsZndnbMaL2ADR63rTY9YgAW6GM6apWl
	 m6hNIKgjNHf5Ck37qYUVg1g4Ls529c0Xs5cUlAJTS9Dk3x3oCqBovBhaRACcuJtHROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=X7iHFWqY;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCBB606A31A;
	Sat, 12 Dec 2026 04:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=X7iHFWqY
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a9d6dda;
	Sat, 12 Dec 2026 12:17:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: benh@kernel.crashing.org,
	deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: radeonfb: set pdata->rinfo before registering backlight
Date: Sat, 12 Dec 2026 12:17:02 +0800
Message-ID: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26878028a03a1kunm755f1f651021c7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUgfVkMZHkxMSEpOT0lMTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=X7iHFWqYCmefqoXL3IdoetCCEJM1TfabE8BolsHxMDpHmNSRMReq8nfIdtslu/HvlsRd3VwtjqBWrHsHkwgE8Vefn618aF1uyTydv+IGHbjouTh6trHgsuvDGWwzB6GvEMFf2o6VOpZqnSYv9+vHGmlfi2Dvmcybc1fWuZWZOBA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=HiXcDYf/yUWDjbQy0ozRZ2DJ98FjkCR6VirtEIxLbNc=;
	h=date:mime-version:subject:message-id:from;

radeonfb_bl_init() publishes the backlight device with
backlight_device_register() before it fills in pdata->rinfo.  The
private data is allocated with kmalloc_obj(), which does not zero
memory, and the /sys/class/backlight/radeonblN/ node only accepts
brightness writes once backlight_device_register() returns (bd->ops
is set just before that).  Any write that lands between the
registration call returning and pdata->rinfo = rinfo executing runs
radeon_bl_update_status(), which dereferences the still-uninitialized
pdata->rinfo pointer and reads rinfo->mon1_type.

On a KASAN kernel this surfaces as a slab-use-after-free read; on a
non-KASAN kernel the same read mostly returns silently with garbage
(the pointer almost always still points at mapped memory), and faults
only if the leftover value is NULL or unmapped.  Observed on 7.3.0
(x86_64, RV100 under QEMU, reprobe while a writer was polling the new
sysfs node), KASAN build:

  BUG: KASAN: slab-use-after-free in radeon_bl_update_status+0x45/0x4a0
  Read of size 4 at addr ffff88800a30b7b0 by task sh/81
  CPU: 1 UID: 0 PID: 81 Comm: sh
  Call Trace:
   <TASK>
   radeon_bl_update_status+0x45/0x4a0
   backlight_device_set_brightness+0xf9/0x1b0
   brightness_store+0xb6/0xd0
   kernfs_fop_write_iter+0x1d7/0x280
   vfs_write+0x602/0x7d0
   ksys_write+0xc9/0x160
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Move the pdata->rinfo assignment, together with the pdata->negative
computation (which depends only on the function argument and fields
that probe already initialized), ahead of the registration.  The
registration-failure path is unchanged; it only frees pdata.

Fixes: 5474c120aafe78ca54bf272f7a01107c42da2b21 ("[PATCH] Rewritten backlight infrastructure for portable Apple computers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/video/fbdev/aty/radeon_backlight.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

Tested on a 7.3.0 x86_64 QEMU guest with KASAN + LOCKDEP, the driver built
from the upstream sources with include paths adjusted (out-of-tree, with
the backlight gate compiled on).  The natural window is only a few
instructions, so each run widened it by delaying the return of
backlight_device_register() with a kretprobe (2000 ms).  Without the
patch, writing brightness during the widened window hit the
use-after-free read in 3 of 4 runs; with the patch, 3 of 3 runs
completed with no report.  The patch applies cleanly to
torvalds/master b83b037f934e; on master it was verified with git am
and checkpatch --strict (no build).

A reproducer package is available privately on request.

diff --git a/drivers/video/fbdev/aty/radeon_backlight.c b/drivers/video/fbdev/aty/radeon_backlight.c
index 32d7f32db46a..c0b34f6a1f70 100644
--- a/drivers/video/fbdev/aty/radeon_backlight.c
+++ b/drivers/video/fbdev/aty/radeon_backlight.c
@@ -142,6 +142,17 @@ void radeonfb_bl_init(struct radeonfb_info *rinfo)
 		goto error;
 	}
 
+	pdata->rinfo = rinfo;
+
+	/* Pardon me for that hack... maybe some day we can figure out in what
+	 * direction backlight should work on a given panel?
+	 */
+	pdata->negative =
+		(rinfo->family != CHIP_FAMILY_RV200 &&
+		 rinfo->family != CHIP_FAMILY_RV250 &&
+		 rinfo->family != CHIP_FAMILY_RV280 &&
+		 rinfo->family != CHIP_FAMILY_RV350);
+
 	snprintf(name, sizeof(name), "radeonbl%d", rinfo->info->node);
 
 	memset(&props, 0, sizeof(struct backlight_properties));
@@ -155,17 +166,6 @@ void radeonfb_bl_init(struct radeonfb_info *rinfo)
 		goto error;
 	}
 
-	pdata->rinfo = rinfo;
-
-	/* Pardon me for that hack... maybe some day we can figure out in what
-	 * direction backlight should work on a given panel?
-	 */
-	pdata->negative =
-		(rinfo->family != CHIP_FAMILY_RV200 &&
-		 rinfo->family != CHIP_FAMILY_RV250 &&
-		 rinfo->family != CHIP_FAMILY_RV280 &&
-		 rinfo->family != CHIP_FAMILY_RV350);
-
 #ifdef CONFIG_PMAC_BACKLIGHT
 	pdata->negative = pdata->negative ||
 		of_machine_is_compatible("PowerBook4,3") ||
-- 
2.43.0

