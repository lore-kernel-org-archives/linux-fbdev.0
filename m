Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645580;
	b=oAy1jW/0DAJJ8yvy7heug8P/SLzmjb3A2dW0rcUjMIeoDK1kTl7DT+pDlq5gjNjBFsno
	 FPH4D+YTm0N5AoY6dIoVHSN9/TLV5iRK7vOymoLLiyTMlsrNd3yfdjtQRAjtQaCJlZdTs
	 iDvQ5/colGDCyKV5L3NCAeZdxzpb5Dhrepj8W1wukcxwhWHjpPYsuCjdNCnc/57rIT2J9
	 vtG48oXbEiecT2N1l7Urjb4Dgh3fUT5Vudv07VfB6k97csbwgFxupSikDxqrv3+vLDBd5
	 W0TOQycObjt7kX75f+kBfR6z2UuV0x+f8wDTHl8qYLJQGOmYos5khXlGt+4FGXPk0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645580;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RPGDwogEJk2XMWL87AdI12G5JhksY0rlIUJP+ywWekE=;
	b=EU80KKZ056nCOB4AGlbE/Jy4Ss1hSIMEhNL74uYNGba14fyNi15GYEi7v/ruPgRTNif6
	 xDSk56TYVRNLQHNugyV15wD3cbu/xc0dA3bqdXMbZ63rNKB3S/yurRG280ZgGgmucQosV
	 83TfvOaB/ljgdvQzFVYkeoQbCaqr2enV9K28IL6kt8SqAGpY+eQhyN3rw6Ekve/48KTdK
	 MENcVEZ8JXp+57i/UoYmbRHmzckx0bMkTF53FVnKwpR0NFMrWdC9Is0e00QPoaN+/dMx0
	 tMWDIM0aaaMPDEM1whqxhUr2CmMhwyP678A/Z0hbTieJZ6mMZvii/QPPY7bARqF1dZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49041606A32D;
	Sat, 19 Dec 2026 01:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49041606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=RPGDwogEJk2XMWL87AdI12G5JhksY0rlIU
	JP+ywWekE=; b=I4OZVItGkygSwWNV2ymbW7X4xVPOgDX2ktzxTkf9MiP2UIXD5r
	OJO+btMDLgspmKxwHbB+gkZmWaNIg/wbxnwjuvvXWpx8ug50B617GoAK/VaPWj30
	pVJ9ONMjkrkUt77vmOTNEsIakTWnKXxcKcOM5uKXPiBEzyrjaHbELae9E=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkBmDer25CVr8ZECAA--.8407S2;
	Sat, 19 Dec 2026 09:59:20 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>,
	Florian Tobias Schandinat <FlorianSchandinat@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH] fbdev: viafb: fix slab-out-of-bounds read in hw_bitblt_{1,2}()
Date: Sat, 19 Dec 2026 09:59:18 +0800
Message-Id: <20261219015918.256394-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <904365b7-dc3d-4016-844b-8af92c45b4f4@gmx.de>
References: <20261218030341.198853-1-26031212453@stu.xidian.edu.cn> <904365b7-dc3d-4016-844b-8af92c45b4f4@gmx.de>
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
X-CM-TRANSID:BbQMCkBmDer25CVr8ZECAA--.8407S2
X-Coremail-Antispam: 1UD129KBjvdXoW7GF1UXw43XF15XrW5tw4rAFb_yoW3uFcE9r
	4Sgw1kKa15Grn7W3Z3Gr1DZFWUCrZrZw1kA3yrXry0y343Xa4DGF4q93sYv34Fy3yrAaya
	9wnxZrW2ka1agjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbs8YjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY
	1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43
	ZEXa7IU8E38UUUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUMBWslR4E3VgAAsk

On Fri, Dec 18, 2026 at 01:38:12PM +0100, Helge Deller wrote:
> On 12/18/26 04:03, Xincheng Wang wrote:
> > Found with syzkaller in QEMU.  Compile-tested on x86-64 with W=1; not
> > runtime-tested on physical VIA hardware.
>
> it would be great if somebody could test this. Until then I tink we should not
> backport it yet... so I drop the stable tag.

Hi Helge,

Thank you for taking the time to review the patch. Dropping the
Cc: stable tag makes complete sense, and I am completely fine with
that.

Unfortunately, we do not have physical VIA hardware available and
only have a QEMU virtual device environment, so we are unable to
perform hardware testing on our side. Please let me know if you
would prefer me to resend a v2 without the stable tag, or if
dropping it on your side is already sufficient.

Best regards,
Xincheng

