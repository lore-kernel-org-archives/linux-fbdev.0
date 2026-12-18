Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563039;
	b=uJztX7YUlq3H1ZeD86TdVZGpxy+CXZRhf7cSKLIrB4nua6552cNwhX6+bh42R2m2d9uq
	 Pd3UCAWYrd2RUcqQY6zZNOWKQNIFJwfYsh0YW6KtRD8nz9YujhVc5KIJnSU5Q2n+slRdg
	 cVoOVae6EaBXecEsd0cB1OHZPIPyagjZpM80IGA/LuQ9hWNHHFACPUolYqOl1fc5nzkoW
	 AphGJQF+qd0O+vf3cfztFlMM/qIvRkhyGP/G8cz47UNW8f5DfzZAJJduoiaRI4efBCD7/
	 /CNfGGKUUja9wLTi8WhssV3hVQ+YUTFp7+il34QM48sr2Se9RfKLUjd+9VIBpz1TYTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563039;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Rlp3mVwach1RG1DV7AL96H2jKRzojSnoinYjgGDTZhI=;
	b=q5UtY47HWY6h8Q1WGguReiYRn6asSOlOV3Xqc6FOaPjJaVdWz4UzzQ2YDVWap/aaarkt
	 KNJK6T4Y0gEAFoBfs4P9zdi7CvkOHFbLYxZtF+aF13O94WC1rQC1j4RyuC1u2L0Rv7v1h
	 O6qFUTG261sM+2UGPGYPkZdatWqqPV9i9krr5YorRVOLqv+3PAjJ4MvwVSbQIQvH6wAgA
	 eMa6YcmBogL3jPeYCWhaPRIZERpl20mnWyOpwxGIkEUBq9K0fzmZ7awh2PwLZh3agJJbc
	 rs8Txp8zV1OuLcxyIZP2akCV+pLN4/rQ0ekS+LB31gFtfeg/iDEG6KH535rCwAWiv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D35F606A689;
	Fri, 18 Dec 2026 03:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D35F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Rlp3mVwach
	1RG1DV7AL96H2jKRzojSnoinYjgGDTZhI=; b=x5w1db17b8BD6/dCgZrThXUWKw
	JJN9puHZwBUML7WmNsUWf4QUY5hc8L2E/0wViQ/htj7E3qQBil+ewhwKr90gly3G
	dg5i9WGoPHHqspNgPZzVd2zFwKK+VcJKfnLJhC3kZkXccgUemNxJ3apdv2GcMebc
	cMG955dSTZHYaoZks=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkA2PTKOoiRrL0AHAA--.14190S2;
	Fri, 18 Dec 2026 11:03:42 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Florian Tobias Schandinat <FlorianSchandinat@gmx.de>,
	Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] fbdev: viafb: fix slab-out-of-bounds read in hw_bitblt_{1,2}()
Date: Fri, 18 Dec 2026 11:03:41 +0800
Message-Id: <20261218030341.198853-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkA2PTKOoiRrL0AHAA--.14190S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGF4xKw1UWr4kCF18Gr45Wrg_yoWrCrWrpF
	17KFWFkw1YyF1xWrs8Ka1vyr4Fya1fZFy2kF9akryF9F4fCF1furWjkFWUu34xG34Ivr1x
	X34DC3y0gFWDWr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9ab7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8GwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_Gr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU0wqXPUUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgULBWsj9+FcJAAAsv

In hw_bitblt_1() and hw_bitblt_2(), the byte count streamed from src_mem
to VIA_MMIO_BLTBASE is computed as:

  tmp = (width * height * (op == VIA_BITBLT_MONO ? 1 : (dst_bpp >> 3)) +
         3) >> 2;

For VIA_BITBLT_MONO (image->depth == 1), pixels are 1 bit each, not
1 byte, with each scanline padded to a byte boundary
(DIV_ROUND_UP(width, 8) bytes, as viafb uses the default scan_align of 1).
Multiplying width * height by 1 therefore overestimates the source bitmap
size by up to a factor of 8.  When fbcon draws text via bit_putcs() ->
viafb_imageblit(), the loop reads past the 8192-byte info->pixmap.addr
slab buffer:

  BUG: KASAN: slab-out-of-bounds in hw_bitblt_1+0x750/0x760
  Read of size 4 at addr ffff888102fa6000
  Call Trace:
   hw_bitblt_1 drivers/video/fbdev/via/accel.c:167 [viafb]
   viafb_imageblit drivers/video/fbdev/via/viafbdev.c:750 [viafb]
   bit_putcs_unaligned drivers/video/fbdev/core/bitblit.c:145
   bit_putcs drivers/video/fbdev/core/bitblit.c:211

In addition, because viafb leaves info->pixmap.buf_align at 1, src_mem
need not be 4-byte aligned or padded to a 4-byte multiple at the end, so
reading the final partial word as a full u32 can still read 1-3 bytes
past the buffer end.

Add a shared viafb_write_blt_data() helper for both hw_bitblt_1() and
hw_bitblt_2() that calculates the exact byte size (DIV_ROUND_UP(width, 8)
* height for VIA_BITBLT_MONO) and copies both full dwords and any trailing
1-3 bytes safely with memcpy() into a zero-initialized u32 before calling
writel().

Found with syzkaller in QEMU.  Compile-tested on x86-64 with W=1; not
runtime-tested on physical VIA hardware.

Fixes: c3e256738431 ("viafb: 2D engine rewrite")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/video/fbdev/via/accel.c | 42 +++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/drivers/video/fbdev/via/accel.c b/drivers/video/fbdev/via/accel.c
index 1e04026f0..10ad915a0 100644
--- a/drivers/video/fbdev/via/accel.c
+++ b/drivers/video/fbdev/via/accel.c
@@ -36,12 +36,38 @@ static int viafb_set_bpp(void __iomem *engine, u8 bpp)
 }
 
 
+static void viafb_write_blt_data(void __iomem *engine, const void *src_mem,
+				 u8 op, u32 width, u32 height, u8 dst_bpp)
+{
+	const u8 *src = src_mem;
+	u32 size, i;
+
+	if (op == VIA_BITBLT_MONO)
+		size = DIV_ROUND_UP(width, 8) * height;
+	else
+		size = width * height * (dst_bpp >> 3);
+
+	for (i = 0; i < size / 4; i++) {
+		u32 val;
+
+		memcpy(&val, src + i * 4, sizeof(val));
+		writel(val, engine + VIA_MMIO_BLTBASE);
+	}
+
+	if (size & 3) {
+		u32 tail = 0;
+
+		memcpy(&tail, src + (size & ~3U), size & 3);
+		writel(tail, engine + VIA_MMIO_BLTBASE);
+	}
+}
+
 static int hw_bitblt_1(void __iomem *engine, u8 op, u32 width, u32 height,
 	u8 dst_bpp, u32 dst_addr, u32 dst_pitch, u32 dst_x, u32 dst_y,
 	u32 *src_mem, u32 src_addr, u32 src_pitch, u32 src_x, u32 src_y,
 	u32 fg_color, u32 bg_color, u8 fill_rop)
 {
-	u32 ge_cmd = 0, tmp, i;
+	u32 ge_cmd = 0, tmp;
 	int ret;
 
 	if (!op || op > 3) {
@@ -160,11 +186,7 @@ static int hw_bitblt_1(void __iomem *engine, u8 op, u32 width, u32 height,
 	if (op == VIA_BITBLT_FILL || !src_mem)
 		return 0;
 
-	tmp = (width * height * (op == VIA_BITBLT_MONO ? 1 : (dst_bpp >> 3)) +
-		3) >> 2;
-
-	for (i = 0; i < tmp; i++)
-		writel(src_mem[i], engine + VIA_MMIO_BLTBASE);
+	viafb_write_blt_data(engine, src_mem, op, width, height, dst_bpp);
 
 	return 0;
 }
@@ -174,7 +196,7 @@ static int hw_bitblt_2(void __iomem *engine, u8 op, u32 width, u32 height,
 	u32 *src_mem, u32 src_addr, u32 src_pitch, u32 src_x, u32 src_y,
 	u32 fg_color, u32 bg_color, u8 fill_rop)
 {
-	u32 ge_cmd = 0, tmp, i;
+	u32 ge_cmd = 0, tmp;
 	int ret;
 
 	if (!op || op > 3) {
@@ -292,11 +314,7 @@ static int hw_bitblt_2(void __iomem *engine, u8 op, u32 width, u32 height,
 	if (op == VIA_BITBLT_FILL || !src_mem)
 		return 0;
 
-	tmp = (width * height * (op == VIA_BITBLT_MONO ? 1 : (dst_bpp >> 3)) +
-		3) >> 2;
-
-	for (i = 0; i < tmp; i++)
-		writel(src_mem[i], engine + VIA_MMIO_BLTBASE);
+	viafb_write_blt_data(engine, src_mem, op, width, height, dst_bpp);
 
 	return 0;
 }
-- 
2.34.1

