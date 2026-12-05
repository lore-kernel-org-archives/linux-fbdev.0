Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493024;
	b=BexI3MfUf3p7TdMKNCajwMo9z3mjkiPZqzkeBBoJER6pnxWO43yJZUwxAJTUqup9FWcU
	 RBWZojvsaFqxMMo6L7Q7GX6Wskd90ItrE1Hwrj8p6II4keR7AE+G1VS3Q7sYIZLA5XMHW
	 3f7sMsjydK0U/4Oj3KnjCx9s7ToecyJX8wOE3vcO9N10Pq3hc67zzqZyj2ksSWr/N4VPR
	 7ESq6Js2Nx49Qk9BFy/AXVMGXAusSvYkmPdS4hxsMbZLKo4fDNfbXLkJyAx+y6I2CNZHc
	 Mmx3s4NecFse1UeTj3MifxA542R5MX8GLzg7yXov5XV/ttIbPpkX8HnKpaYWzjazETA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493024;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kParabjp9XZit1ShLw2/PDl/qVMt5RTBDC6vss9TqGc=;
	b=GXJHac3gk9Vbu+ljJv7Ot+4M/iVZ20oYsEdf8/JY1LkrQaKtWTwevlWQxp6NQIS1KpGY
	 vVPqOFrBSGuBeNc5RLafUlVlZMi93RrJFMWDXaMYkfVkwyUvbCSs8oJ7xvdguGYRva3AQ
	 XJsSr18Nshgk+aqK8b0iRsG/eMIsHrhE5xf59xVywMWV4IYHTgBWY+x0sWRYT41iZz6Ds
	 /a+ZXYzILDEhjztseEYqiME0QjplCjY271A6Fkmr6fJtkNNGBZyeq3RlD4STX2W8fcOty
	 t45AUVAzku0Up9l/SvxoC82E89yYZZFnkn31ou+kt2ov8+x7pEWbdqY+gZkqCXA4+CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4890606A322;
	Sat,  5 Dec 2026 17:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4890606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=kParabjp9X
	Zit1ShLw2/PDl/qVMt5RTBDC6vss9TqGc=; b=vzIfsR5aksvGntu/xQyBSFv41G
	yI+TLUqtTiqL6T3FA/xbqFpu1gVKvsLX7OKT0IohZswumU/3Tt6QHK6/JWdzRAqr
	FDiMHC3nNhQiDqzYSvnyWy/kCJYakAb8m5mrE5DOici/1WhK29U2GLlKvovZV5G2
	KmAhP7bzOeVJi2tbM=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkAmSwHRThRrUUOVAg--.11045S2;
	Sun, 06 Dec 2026 01:50:10 +0800 (CST)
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
Subject: [PATCH v4 0/2] fbdev: fix udlfb shadow buffer and framebuffer registration
Date: Sun,  6 Dec 2026 01:50:07 +0800
Message-Id: <20261205175009.9119-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkAmSwHRThRrUUOVAg--.11045S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF4DAr4DCw1UJr18XF17GFg_yoW8Zr18pF
	W5Kay5tr4DGr17uFsrCF4fJF9Ykan7GFWUKFWDtw15Xr15WF1F9r48KFyUWFyIyrn2yr1j
	9r4Y9F18Ca1DA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4l42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUk-eoUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUSD2sUKNsOQwAAsY

This series fixes two independent problems in the fbdev paths used by
the udlfb driver. Both were found while analyzing failures observed on
a DisplayLink USB adapter; the changes are compile-tested only and no
hardware testing was performed.

Patch 1 fixes an out-of-bounds read when the framebuffer is switched to
a larger mode while the shadow buffer is disabled or its allocation
fails. The driver kept the previous, smaller shadow buffer and
dlfb_render_hline() used it to compare lines of the larger framebuffer.

Patch 2 fixes framebuffer registration reporting a failure after the
framebuffer has already been registered. A failed console takeover is
not fatal for the framebuffer itself, but drivers treated the error as
fatal, freed the live fb_info and left a dangling entry in
registered_fb[]; the next open then dereferenced freed memory.

Changes in v4:
  - Patch 1: keep the change local to the driver and reuse
    dlfb->render_mutex for publishing the buffers and the line length;
    no local geometry snapshots.
  - Patch 2: unchanged; the return-value cleanup of the fbcon hooks is
    left for a separate patch.

Changes in v3:
  - Patch 1: capture line_length and smem_len under dlfb->render_mutex
    and use the captured values for the bounds check and for rendering;
    publish the new line length under the same lock.
  - Patch 2: drop the now unused return value from fbcon_fb_registered()
    and do_fb_registered().

Changes in v2:
  - Patch 1: publish the new buffers under dlfb->render_mutex and free
    the stale shadow buffer directly instead of deferring it.

Based on v7.3.5.

YuanZhe Liu (2):
  fbdev: udlfb: fix shadow buffer handling when the framebuffer grows
  fbdev: fbmem: don't fail registration when fbcon cannot take over

 drivers/video/fbdev/core/fbmem.c |  8 +++++-
 drivers/video/fbdev/udlfb.c      | 44 ++++++++++++++++++++++++--------
 2 files changed, 41 insertions(+), 11 deletions(-)

-- 
2.34.1

