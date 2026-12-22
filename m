Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909447;
	b=vPbYL9RzffTSOu0bVOGM4bCewBFu+8IzBCgWMS3KdT9LG4lsGIcoKdxBL2pONH+Xo8Ut
	 ACccOJdwjJr7mMOZQ/TxZLOqInlf4oMvByrAqoW5G6tO14tbJ39EqVQHNg5u+HuR/L5zE
	 I1WoLKBoHdP0Nzkwu9OYX8Ur1THkWEuKHdc5MgWWY6QZWtOhQ8mZxuH8bzsYrvJiME27r
	 p/cPW8jrjTvhClGkaOS+uA5cDTD3C46leqhpl6bkc6hHw9rqxzU78x1APqdUZrPJga3lw
	 d688l9eWXRTQcYWeUGauCmODm1J4K/VlZgGCPv5jyRo4Vn2OZ8/XJ+CdTU7rx0gEenw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909447;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=guI7kIhqOWa2KW131Izi4Acu5K8RB9c+LUs9RyQ91oE=;
	b=U0XN2+6JCeCLAbrSomNbRhash2PlpV1onDZ2HxEIwPsATr0362DF88iBJ8WQEtYWhnNJ
	 mmtyX8yOoLJbjNsFZ4YRVG6Ok62sb8ToWWZIWlnQq7ngdMBW9hc3cK40fH7Feo98aysz/
	 t8x0SwssfZHknEQ8DH0GvZQYdNpCobuDAqxx1EpmRQOXkwIFw1a3+jhDx352E3J43DFnE
	 6fFUm1dOaYKVUNl85W6wFVCWjPw842K1+fnzUeDV44oYC45Eyf3GX4qvxBzTQh5Ut+iLh
	 6ezDy34g774WJNlqtQDtYqA+B5DJGjhcxAnulOLbqYK4+RXBpWkga+7Bhz8hpIiF/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=eXwOOtSr;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11976606A33E;
	Tue, 22 Dec 2026 03:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11976606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=eXwOOtSr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=guI7kIhqOWa2KW131Izi4Acu5K8RB9c+LUs9RyQ91oE=;
	b=eXwOOtSrUKuUDQKb8Z62K6N3a7ealergyZPP2Uy7yKdbbhKtRWVNJugOfeNXQy
	zasal6dxzgBGYTtN/iWK6u+zb75J75UwUICn1BJWsaCwAxibCdWET7/V52soNpjX
	85gVibb7Q5Ie0+KY6Hmkimh4+nxoayeu0bJni8nvXMXgY=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBnnxrC6ylrBC6MAA--.49618S2;
	Tue, 22 Dec 2026 11:17:22 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDXkt2_6ylrwiIdAQ--.53121S2;
	Tue, 22 Dec 2026 11:17:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] backlight: qcom-wled: use disable_irq_nosync() for OVP IRQ
 under wled->lock
Date: Tue, 22 Dec 2026 11:17:19 +0800
Message-ID: <179790943910.243262.4702627617872226981@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgBnnxrC6ylrBC6MAA--.49618S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGFykJw4xJFyDtr18uw47CFg_yoW5XrW8pa
	yay34Yy3yFqr1v93W8AF1UZryru3y8GrW7GryxJa47Zwn8ZFn3WF1xZa4S9FWUJrykJ39I
	9FyDZF4ruF48uw7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU8a0PUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUVwAAAsh

wled_module_enable() is called with wled->lock held from both
wled_update_status() and wled_short_irq_handler().  When disabling the
WLED module, if ovp_work is not pending, wled_module_enable() calls
disable_irq(wled->ovp_irq) while still holding wled->lock.

Meanwhile, the threaded interrupt handler wled_ovp_irq_handler()
acquires wled->lock before running wled_auto_string_detection().  If an
OVP interrupt is in flight when wled_module_enable(wled, false) calls
disable_irq(), disable_irq() waits for wled_ovp_irq_handler() to finish
while wled_ovp_irq_handler() blocks on wled->lock, causing a deadlock.

Use disable_irq_nosync() in wled_module_enable() instead, and guard
wled_auto_string_detection() in wled_ovp_irq_handler() under wled->lock
against !wled->disabled_by_short and wled->brightness so an already
in-flight OVP handler will not re-enable the module after it has been
disabled.

Fixes: 8663c188beea ("backlight: qcom-wled: Add auto string detection logic")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/video/backlight/qcom-wled.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..b404de9787d0 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -366,7 +366,7 @@ static int wled_module_enable(struct wled *wled, int val)
 			schedule_delayed_work(&wled->ovp_work, HZ / 100);
 		} else {
 			if (!cancel_delayed_work_sync(&wled->ovp_work))
-				disable_irq(wled->ovp_irq);
+				disable_irq_nosync(wled->ovp_irq);
 		}
 	}
 
@@ -916,11 +916,11 @@ static irqreturn_t wled_ovp_irq_handler(int irq, void *_wled)
 			int_sts, fault_sts);
 
 	if (fault_sts & WLED3_CTRL_REG_OVP_FAULT_BIT) {
-		if (wled->wled_auto_detection_required(wled)) {
-			mutex_lock(&wled->lock);
+		mutex_lock(&wled->lock);
+		if (!wled->disabled_by_short && wled->brightness &&
+		    wled->wled_auto_detection_required(wled))
 			wled_auto_string_detection(wled);
-			mutex_unlock(&wled->lock);
-		}
+		mutex_unlock(&wled->lock);
 	}
 
 	return IRQ_HANDLED;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

