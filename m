Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332515;
	b=bdrd3XBluIquXBLEhJZQh8rLcf/fvfuHHOnyxsUxRLXStR5G58c0J6O7WocMA+9sANBM
	 7BkM9vJcS1tYU0JIVM+M7pe5Re0aPCiOlagMYtAz3Ogw2M5lCwKZ4AkandbyOLvcHMyQv
	 q6ePTRHOJCrqKrw6qoFfXViLfks1P2/x1WsUK0fllI5KD+yeUK9JMTi2dZvbBNRsd6WIx
	 VuFjB70TI/Csq4u1KTkhkfGK5YUoN5FkapcG5n5z1H3ne5rzizpM+P58mP7Va0Fpo6Hgm
	 g9dcNaRGhg+j3SgkQuv059CIZRcItIyfxO7Cki1zM7rpFra48+WWVt/qk6BqabHvjZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332515;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BSqYx92okwn1TAX6jE8htguO8xnpbAv35hts8F/twpg=;
	b=NDDEFF2ZiXRx4rBoFloPEESjguwITMc9Sq9e3XZzhwNdyhooHotHTUFFTUr7IM1qn1zp
	 wQI98PnbXdf8dhq6tYnpr1PToZ5ZsyXh33ZJjm0hSw9PTo9pUfVMFacWCCOK0rM0XPjux
	 /CjayiGaAl85SEEMNF3FYVibaGj0UyNdPBrZSZVQokbEw/P9WjIVHeQjBCHgOcLyHKcJH
	 Bd7aB8W0czKaqRdZL+NoWn+I8WUD6GbUypsSU5HpqjlK+sbcnmAOIialiyNKF1MhKthFz
	 Y9EubXUujZaLs3H/+QXirSV7CRlkcwYYcc2UPkLUQxHi6X5HJZ2ApaA3/6faYCMzQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2BA1606A31F;
	Tue, 15 Dec 2026 11:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=BSqYx92okwn1TAX6jE8htguO8xnpbAv35h
	ts8F/twpg=; b=dsjiz3ycL/+PVjBMgx3iV2qTRh0ri2IVYjmRoSL5m+UneQfQKs
	XwZnqqW/NA1kDDKSjpoxD0TK2WVZNLxE3euX9+jZxC5ONJKhKYNcGTUTbYP5low0
	8NRH5yvu2PiDtsKBkInHppZgnZo9tBymweripkXyweHrwYdmPtQcgMlz4=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBGDpUFHiFrlr1NAA--.59963S3;
	Tue, 15 Dec 2026 19:01:42 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Helge Deller <deller@gmx.de>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Shixiong Ou <oushixiong@kylinos.cn>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH v2 2/2] fbdev: matrox: Balance PCI device enablement with pcim_enable_device()
Date: Tue, 15 Dec 2026 19:01:24 +0800
Message-Id: <20261215110125.86926-2-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
References: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkBGDpUFHiFrlr1NAA--.59963S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw1rXw43AF17CFyUury7Awb_yoW8WF48pF
	ZxGFyrKFy5GFyYga1UW397ZF15ta17J34fKrn7Cws8uwnxArWSvryfZFW5W3Z8XrWkCF9F
	yFy3tr18Gay7CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JU2_M-UUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUICWsgA2CX9gAAsP

The preceding revert restores pci_enable_device() in matroxfb_probe()
without a matching pci_disable_device() on subsequent probe failure
or driver detach.

Use pcim_enable_device() to drop the enable reference on both paths.
This keeps PCI disablement in the driver core's cleanup path, even
when matroxfb defers framebuffer teardown until the last close.

Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261214070122.51492-5-23159100078@stu.xidian.edu.cn
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Restore only managed PCI enablement after the revert.
- Remove v1's extra PCI device reference and deferred
  pci_disable_device() call.

For stable, please apply this patch after 1/2.

 drivers/video/fbdev/matrox/matroxfb_base.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/matrox/matroxfb_base.c b/drivers/video/fbdev/matrox/matroxfb_base.c
index ac04a19b684923bf3f1d369a22fa6798d930d82b..8772f62fb2166b517ba71becd4799447079d0650 100644
--- a/drivers/video/fbdev/matrox/matroxfb_base.c
+++ b/drivers/video/fbdev/matrox/matroxfb_base.c
@@ -2069,9 +2069,8 @@ static int matroxfb_probe(struct pci_dev* pdev, const struct pci_device_id* dumm
 		return -ENODEV;
 	}
 	pci_read_config_dword(pdev, PCI_COMMAND, &cmd);
-	if (pci_enable_device(pdev)) {
+	if (pcim_enable_device(pdev))
 		return -1;
-	}
 
 	minfo = kzalloc_obj(*minfo);
 	if (!minfo)
-- 
2.34.1

