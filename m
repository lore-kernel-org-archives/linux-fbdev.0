Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376974;
	b=TH9SfFS6seiDg0aCGxW3DqDYOdmhiFVj5qD8EGry7EkM8bZahl4ljNBzMY84dyo4H7Gr
	 j9zFOdbImABFYYtgAMRm4SWf3DBQ+rhgzp7xNfgT+jhC9gt7eYotWshEDjFX6PO/tS63h
	 OY8CER1sOl+r3ARnx4qyc+JWsq/93a0v1PM13xD6yDSp48c3x5mvau48k6sdpQxFfPobI
	 P8S4i4AEFQobDuVhiPpY6zlTyJHvb1DgFhDKximyVFRw5PFme2iVi1ieFXeEcY+aglW3h
	 eA9W/3kvsyLEggy6gxmgAFRgzUTtSX/ZBZC9UgEk+mpqjStPt/Kv/qodCqkVuKnuMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376974;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3fMRxyUcAmed9zU3lc6tvVjmc+X2M7uyqXGo0pFR9BA=;
	b=SwstBHBKoT+uqEsrIqbgYZGdQmM8yKSDj2AnjYu4DBDMsgictUgq8LpKnHKY68LFuxBz
	 HnwaNHod0EK4GfrNAXOlcAIQou8/+mOps8hH4oQOAXtTtfe0TWovU3JaQMR2xsVKFT2LU
	 p4D0fGPq930Ngt8Nvw8mr6nLlUng71d//3h+jFucMveJktM07QIomCK3oBLi71fjUp1on
	 Pqgcj886QCZllXAz4Dw4ZeMI59OKFlFsr89Pv3BgHeTXfO/lEzM33urZbtYJDLJWUHb6D
	 vPbjD1ojupvap21NaNJ+nQJOL7kshROOZC7tS+GrTjevFwvEDi3iQTrtduj9+FTiYCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78982606A682;
	Fri,  4 Dec 2026 09:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78982606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=3fMRxyUcAm
	ed9zU3lc6tvVjmc+X2M7uyqXGo0pFR9BA=; b=F4zSB/i0AzCmRkeJNILUhxQSJC
	DkhUrj6LHu61fugFDbxtOTUVhDElmcLs6TUE/knPiV/4EBiEmcpEGY4EIQq/1nYP
	PfjYcaccy2gDwtoTdKRphPev1oGz9j+NPWUnRpVRfG3B00Up/e5uuJbQeSG6pXZl
	ssC50x8KCa6fzULiA=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.118])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkC2+v+CiRJrxg2LAg--.14895S2;
	Fri, 04 Dec 2026 17:36:03 +0800 (CST)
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
Subject: [PATCH v2 0/2] fbdev: fix udlfb shadow buffer and framebuffer registration
Date: Fri,  4 Dec 2026 17:35:59 +0800
Message-Id: <20261204093601.9900-1-25031212351@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkC2+v+CiRJrxg2LAg--.14895S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF4DAr4DCw1UJr18XF17GFg_yoW8Gw4xpF
	ZxKay5tr4DGr42vF43CF48tFyrCan7GFyUKFW7tr15tr15ur1jgr1xKryUWFyIkrn7Xr1j
	9r1Y9F48GF4DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r
	4fMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5v-e3UUUUU=
	=
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAgURD2sRiE2DaAADsO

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

Changes in v2:
  - Patch 1: publish the new buffers and geometry under
    dlfb->render_mutex, free the stale shadow buffer directly, and
    validate damage requests against the installed framebuffer.
    Patch 2 is unchanged.

Based on v7.3.5.

YuanZhe Liu (2):
  fbdev: udlfb: fix shadow buffer handling when the framebuffer grows
  fbdev: fbmem: don't fail registration when fbcon cannot take over

 drivers/video/fbdev/core/fbmem.c |  8 +++++-
 drivers/video/fbdev/udlfb.c      | 45 +++++++++++++++++++++++++-------
 2 files changed, 43 insertions(+), 10 deletions(-)

-- 
2.34.1

