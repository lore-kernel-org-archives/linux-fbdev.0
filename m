Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375119;
	b=Gk1HijhSZnugGqwnw5k4RdXT8OM4NGrKq+qX59c4RUrdaaldykq8PxaYaRshmGf0LiUo
	 gKU9yXF47+ldCmSlEFG2uT/iKetB/EnwHOc/dZhTFJ+4rgzhynMS05bbZ0b2zQYamkDvf
	 jYfQw0eqYQmAp9r49VFXVuekjFWgJ+QWH2RS31bTrNigiuSDbp8gLnGgjDa+s0veiVp3E
	 R283BOD0CAD1p5pubjVLkijiRWoLqAgTDV03Y6wpyeHe8fp59MgYhq+YFUTX01lsZT3A5
	 jSe/wSeKDO8kwmxdz9+9xK1oWVvg9wI/v1FviB8qNasDJidgfxpC5u87hVhIoTSUe0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375119;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wS8EW94V/Ooyim52fpcnBYTYoVjncxfy1ZGH2lu8KyI=;
	b=Xe60VwMfchSwHMcGoyrjneGvPpRy01ZcmyBYgnk5kOgYZPZovSQImYpIXg9Mhh5ZKItB
	 UmWT5cRKXROcw8B5Q3W0AklShIPKNT7r1s9ra9h6vZ/BmEwF/zE/kA+DaJKdMFw42z4Cv
	 OCWR78YHOxl3FYG3xvFbr5fDW9HPKOZtJ4rDqGym5lAocmrH/Ff1Xk8mcE/yrq4U4eRwm
	 XT5j0RA3+ddf+mOa+QuUv81f5jRqHWlP0aie6z3RT2hXK+t2yWhm8YLP6a0e7soUORnCw
	 IgSSON1bpCqnDPe5hrLPPd5gx9/2KUuqSE1A6QxW416R2Uhfc02y7ZHbHDSKqcMAvXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DBDA606A32C;
	Fri,  4 Dec 2026 09:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBDA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=wS8EW94V/O
	oyim52fpcnBYTYoVjncxfy1ZGH2lu8KyI=; b=cDJG5Z6rDVGetwr/prb5JigYYY
	caionZD+FW3mLFkVo9RoyuelYjzgVoY5IMt9mj/fAOmwpClmKVC1naHCcsJDottO
	isgCcVi4eGkhDxZHkzm4WvMMB+mHJ4uQ5I+93MACsVxTYb3OgCyfsXRbWcxnTLlD
	2Tj0cJ+JJIMCukq5o=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkC22gA6ghJrL9OKAg--.4871S2;
	Fri, 04 Dec 2026 17:04:58 +0800 (CST)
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
Subject: [PATCH 0/2] fbdev: fix udlfb shadow buffer and framebuffer registration
Date: Fri,  4 Dec 2026 17:04:55 +0800
Message-Id: <20261204090457.7130-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkC22gA6ghJrL9OKAg--.4871S2
X-Coremail-Antispam: 1UD129KBjvdXoWrZr1xAFyfKFyxCw4fAFyxZrb_yoWkKrg_ua
	4v9rykG3W8GFnxCF1xCr4DZrWIkayrZrn29w1DJr98GryfArs5GF4kZr1rZFs7Ja13Jrn3
	Ar9a9r48uw4a9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb6kYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GF
	Wl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg_gCUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQURD2sRhdqG0wAAsq

These patches fix two independent problems in the fbdev paths used by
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

Based on v7.3.5.

YuanZhe Liu (2):
  fbdev: udlfb: drop stale shadow buffer when the framebuffer grows
  fbdev: fbmem: don't fail registration when fbcon cannot take over

 drivers/video/fbdev/core/fbmem.c |  8 +++++++-
 drivers/video/fbdev/udlfb.c      | 12 ++++++++++--
 2 files changed, 17 insertions(+), 3 deletions(-)

-- 
2.34.1

