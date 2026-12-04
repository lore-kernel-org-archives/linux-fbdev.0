Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375119;
	b=oaFUgrCLwDleescIjZmQ50lscCk5kKV5g0PtRRieWa8U1Crn70TkTeZNpV6VxjMCJtF7
	 ia+5SLCrxXv/Wa8NLxzMA1ZqG/OLFXI8BE1Sfb8po6DMK39U33wF33F6DW6xH6jCuIFxT
	 PHkIYohVLOZ+ARwwRpRAUG6PeyUk+GX7qEYACXqwUaXdmtdrrXFtJ71HDocY1P2rnkSDF
	 gUHsiLz3pBba7J9PVlwO6uqpqn1MQQlAtRb2jUqFF0bjmHu0H4vN246cvCnDIibW+izdl
	 Ysl/J9hidMPh3GvldJs4a6M+fPCNgyeLabVE+b2SgkqsQZVk4KYaw5KhUB9eLFJqNvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375119;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=S9F5kq/LCezw1qiJ/xpkVTIljOjCv+d7y2/HdA/znKw=;
	b=vMXpE3HiTVOu8FQzirVlAY4rwjKYaG5fHEBH21VejWlwHkG3KIIKyXo8ffywfqyFbgGw
	 w5zqouLSWjskGVcLS8K0yZoToGLvv4Hw6Up4x+TbZPV6axhj82aF5FMGYGJzQp1McltTX
	 8FjaViGL8POgeoGDITbQ4vvSuJgyiEY/FP0lF4MOXDfhr6srvAabxI1NC1mmdMLC+S9EK
	 cwu8gqsPdRTKTQD4ta/loWfiW5nnU4Y4xjvXohP0Z3m+VAA/IAD/oqDKAWvY0hirGiQpw
	 YzNGoDHN1TlVoB+6C6FSbAHe0fcCi8bV943f+ShT60bd6qyAgzwFllvKJ/G3g94PeQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DB25606A322;
	Fri,  4 Dec 2026 09:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=S9F5kq/LCezw1qiJ/xpkVTIljOjCv+d7y2
	/HdA/znKw=; b=RfkN1uWis9/5RXLuDxlcMF9zbzrR7CsZIZ6Vy0YUKmvPLK4z8I
	JGPX0Anz06Wt8iBfqTaMcMsrW+xCmqmTi+0uTta8lLpYoOd2+aqLHpoezkzfQPtJ
	aPBR1sOgMNAYnVS5qoBea6wW6Qi3WbJtTLT41ShQWYsT8Pny+rKZ32xDo=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkC22gA6ghJrL9OKAg--.4871S3;
	Fri, 04 Dec 2026 17:05:01 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Bernie Thompson <bernie@plugable.com>,
	Simona Vetter <simona.vetter@ffwll.ch>
Cc: Helge Deller <deller@gmx.de>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH 1/2] fbdev: udlfb: drop stale shadow buffer when the framebuffer grows
Date: Fri,  4 Dec 2026 17:04:56 +0800
Message-Id: <20261204090457.7130-2-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204090457.7130-1-25031212351@stu.xidian.edu.cn>
References: <20261204090457.7130-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkC22gA6ghJrL9OKAg--.4871S3
X-Coremail-Antispam: 1UD129KBjvJXoW7AF13trW5Zry3Gr15KFW3Jrb_yoW8ZF17pF
	45KFWjyr1Dtr1UKa1qka1IqFy5Ca1kXFykCFWj9w4Fvwn8JF1Sg34kJr1jgFyrArZ7AFyY
	vryUKFyUGFy5uaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQCb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI4
	02YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFWl42xK
	82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGw
	C20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48J
	MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMI
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E
	87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUIna9UUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sRhdqG0wABsr

dlfb_realloc_framebuffer() grows the virtual framebuffer when a larger
video mode is set. The shadow buffer that mirrors the data sent to the
device is only reallocated when shadowing is enabled and the allocation
succeeds. If shadowing is disabled at runtime or the allocation fails,
the driver logs a message but keeps the previous, smaller shadow buffer.

dlfb_render_hline() then compares lines of the new framebuffer against
the old shadow buffer at offsets derived from the new geometry, reading
beyond the end of the smaller allocation.

Drop the old shadow buffer when a new one cannot be created, so that
damage rendering falls back to sending the full line as intended.

Fixes: 7433914efd58 ("udlfb: allow reallocating the framebuffer")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/video/fbdev/udlfb.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/udlfb.c b/drivers/video/fbdev/udlfb.c
index 8b7b4bdac4fb..917bcef4bb69 100644
--- a/drivers/video/fbdev/udlfb.c
+++ b/drivers/video/fbdev/udlfb.c
@@ -1248,10 +1248,18 @@ static int dlfb_realloc_framebuffer(struct dlfb_data *dlfb, struct fb_info *info
 		 */
 		if (shadow)
 			new_back = vzalloc(new_len);
-		if (!new_back)
+		if (!new_back) {
 			dev_info(info->dev,
 				 "No shadow/backing buffer allocated\n");
-		else {
+			/*
+			 * The old shadow buffer is smaller than the new
+			 * framebuffer and can no longer be used for comparing.
+			 */
+			if (dlfb->backing_buffer) {
+				dlfb_deferred_vfree(dlfb, dlfb->backing_buffer);
+				dlfb->backing_buffer = NULL;
+			}
+		} else {
 			dlfb_deferred_vfree(dlfb, dlfb->backing_buffer);
 			dlfb->backing_buffer = new_back;
 		}
-- 
2.34.1

