Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375120;
	b=5AycuhWEr/WPI4rZ6mbPkjlOB4RRdQAjoSp9mSaVToSF85W1BEkk1M4PT12Ur9bUuR/5
	 ZgXY3Z7qOSHRvn4p0v7rrDgzTyb2I2EDBUYWK2D030mYB9wz58BPx8MKswP0G/SG8K+EA
	 4QvAHfV1yZAgPRRky/UKPySQoMHZG45eCVE3TCldYnK9jTssIQjuOS9y3rLrfbkEi4+vX
	 5JISe8Hu7bwI18P4Kq9NxzDvPJ6fwNd715GiMK75iaa/rcPIUdsBD3GG+KpeqaT06KkDI
	 h2g0vALLRmMDirj7rmSrHBJA0lbEDWKNfKc6sjNsMs3hDC44bf8XLQlDvy0/48d4G/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375120;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=c5a9bQeksTAImqcKosSQJ3eLrJoJFJnGzgeyr5eWRjI=;
	b=NOdC0yiFlhMK+5c92lI58pq0ILrPNAV3ZvzPF5BdUrIk2U4CMaUiqYHckpGT8uICZ1Py
	 755oHSMNkfiGHesXnYysIC77xPC3gZ0+7aI3Hbo3Z3MRB24v9Hk+7YhE+XBNqkWvLzAV4
	 Fy2nB5aM73loJJ6/MU4KGPDAhfFgMS3dbFD3PmQWs1BRsHLglkB20pU/wqdByRiM144tv
	 5rXbqXrU8BWJkQNYImpxebkwxyaMRnFTXXUEETuy5OjV88aWeQGU3tTQA3wdCJVBoAPQT
	 QtXG38UraQBdHkoFWBPF/Q7IiFnmajAO8xDI9sGYX7nJYJsQnftwQmMUNBeiO4wRaQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5485606A681;
	Fri,  4 Dec 2026 09:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5485606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=c5a9bQeksTAImqcKosSQJ3eLrJoJFJnGzg
	eyr5eWRjI=; b=ZR6jczv2Ksy/4pH5ZUdDYJWk+ju3EP+1oFE/jbKmjUiKOLq6mC
	Chy26IX2s1pglruv4vobdOBVAO8Py/xB+Xkg622NzyPSh+U/yiwN68/Dwe6ltIAj
	v8PAuvjD/5lgivM/wJ1G1SCMf0DKs36d7HAUZzlCSiE6yo6neWr3ter5s=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkC22gA6ghJrL9OKAg--.4871S4;
	Fri, 04 Dec 2026 17:05:02 +0800 (CST)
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
Subject: [PATCH 2/2] fbdev: fbmem: don't fail registration when fbcon cannot take over
Date: Fri,  4 Dec 2026 17:04:57 +0800
Message-Id: <20261204090457.7130-3-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkC22gA6ghJrL9OKAg--.4871S4
X-Coremail-Antispam: 1UD129KBjvJXoW7KFy8Xw1UXFWfXF4kGr45KFg_yoW8Cw1fpF
	s8Ka45KrZ8tr4Uuw4Uua1I9F95C3Z7WrWF9FW7t3W5Zrs8XrW09rWUJa4UGa45Ar1xAry0
	qF4UJw48uFW5ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQCb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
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
	87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUVjjgUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sRiE2DaAAAsN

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

