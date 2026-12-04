Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400533;
	b=I/VE1mBMN1oUZBL4xEBPzYvB/6AyaQguhQjOSHQGAzA3HrGnJdVQ1V0XX91xOifAjqQW
	 ULG/tmnX8feP+f3kw5c7eYo3Q8B19WU1fyB8mLGSwysqnyqp2R+8jI1WkU58uLuX/iQld
	 or+fgWgsr0juf0WlJW/LXTopW1znAVMufzRJlJPs8DXFrAw9fpLdBcxvFkV2wIXdtW09w
	 +/XgP6IZwwiTksM/TDqPV3zUso9d3vfUCq0xbUB2pfEfK2EDJGG0neBGKHUJZ373DijMk
	 uRuarZnO+UdW79wIIVpbSo5Cl9RLcxu8ZcGuAYa1xUpE1Jmyr2vf+B1ESmySCn/iaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=c5a9bQeksTAImqcKosSQJ3eLrJoJFJnGzgeyr5eWRjI=;
	b=x2eksy0bVubGaDCqsubVLKLBlv5tdr++PMWXdiIAKZd1m7QuJGH32ZTRn0H8xDh9C8uZ
	 mcQtoftRpBY7Jgd9vJ1dWa4PGMNEdkJsKmavQZxwTyvzHcqn5GFT+7InTTiqxIDO6M0Ka
	 7r+72G8Jb4NVm5gc3WkmAfUWBEAe5gC/2EK38c6oQlWXL4laXae6MbrrnkxJFBRwUH2rt
	 tsSiDyylFowko6PX0uo082IxEJ2Cy8zB/E3Q/qt6VhsHW7ERhYo83GYif5FFeqezyljIF
	 OpmZYkHHK3V1abdihz0rzMnVGT5vw0mGgiHsnFaF4BqmYtkNmdcvvOzYMEDnzXBxzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45858606A322;
	Fri,  4 Dec 2026 16:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45858606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=c5a9bQeksTAImqcKosSQJ3eLrJoJFJnGzg
	eyr5eWRjI=; b=R8nzG6u3dbJ6EKzIzNya++22OImzPK7rD9agL6QzqFJvdfwqMd
	57DCgsTetYczI/1sajaoziNVgZesfi0FTTK27/w6RxTvtcL8VauJiZTCpJHcNLdN
	3PdFa23xzrdeEe7hmPkprXPwlWVRtDHXvWmJdVXRF2xPEsCrQENKDtwTM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWnQKE5RJrRt2NAg--.49773S3;
	Sat, 05 Dec 2026 00:08:37 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Bernie Thompson <bernie@plugable.com>,
	Simona Vetter <simona.vetter@ffwll.com>
Cc: Helge Deller <deller@gmx.de>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2 2/2] fbdev: fbmem: don't fail registration when fbcon cannot take over
Date: Sat,  5 Dec 2026 00:08:35 +0800
Message-Id: <20261204160835.16470-2-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204160835.16470-1-25031212351@stu.xidian.edu.cn>
References: <20261204093601.9900-1-25031212351@stu.xidian.edu.cn>
 <20261204160835.16470-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkBWnQKE5RJrRt2NAg--.49773S3
X-Coremail-Antispam: 1UD129KBjvJXoW7KFy8Xw1UXFWfXF4kGr45KFg_yoW8Cw1fpF
	s8Ka45KrZ8tr4Uuw4Uua1I9F95C3Z7WrWF9FW7t3W5Zrs8XrW09rWUJa4UGa45Ar1xAry0
	qF4UJw48uFW5ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQvb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r1j6r4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YV
	CY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_JwCF04k20xvY
	0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I
	0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAI
	cVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcV
	CF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIE
	c7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jTnm_UUUUU=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sS11oJSwAAss

do_register_framebuffer() installs the framebuffer in registered_fb[],
sets its reference count and registers it with fbcon. It then returns
the result of fbcon_fb_registered() to the caller, so a failed console
takeover is reported as a registration failure even though the
framebuffer itself is fully registered.

A driver can reject fbcon's internal fb_open() call, which makes the
takeover fail. The driver then frees the fb_info because it was told
that registration failed, leaving a dangling entry in registered_fb[]
and triggering the reference-count warning in framebuffer_release().

Console takeover is auxiliary. Report success once the framebuffer is
registered and leave the console unbound if the takeover failed.

Fixes: 97b67986f145 ("fbcon: call fbcon_fb_(un)registered directly")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/video/fbdev/core/fbmem.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/core/fbmem.c b/drivers/video/fbdev/core/fbmem.c
index c8aa163b0ecf..2f6d6be673b4 100644
--- a/drivers/video/fbdev/core/fbmem.c
+++ b/drivers/video/fbdev/core/fbmem.c
@@ -535,7 +535,13 @@ static int do_register_framebuffer(struct fb_info *fb_info)
 	}
 #endif
 
-	return fbcon_fb_registered(fb_info);
+	/*
+	 * The framebuffer is registered now. A failed console takeover
+	 * is not a registration failure; reporting it would make drivers
+	 * free a live fb_info and leave registered_fb[] dangling.
+	 */
+	fbcon_fb_registered(fb_info);
+	return 0;
 }
 
 static void unbind_console(struct fb_info *fb_info)
-- 
2.34.1

