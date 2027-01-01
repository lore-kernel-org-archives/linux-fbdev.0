Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813991;
	b=orLHkXVrIn9Hqccxx/eKkK4UqKyAZ28kEOYO9VADNVUu+o2ayF0E/CLdLslq/WRSOFMB
	 nTu0M0XYEWeqekdEBv3qcQmbQJyGPbyagC6jjtEMcGyakEHuSYeDSB4PQt4+XIc8GsMmK
	 vrjELttPZOT7BhvfdPI3ru3y04y3Z8osmigY4R7d5sKaKd9DHTbC7EB6TkjnBNkVp0ax9
	 8pDi3iRDdPqdKOJ8wtThtMZmor6tCEKVMgh+QR58kGqs9aiieSzOnP4gCvs5OPeccpGsK
	 Et1BrJU1QKog7fFH2tptJeCxH11QFB767MfmkfmErVi1R5CqDY/vyGNM272+oliQkFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813991;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uVS67kebgBMn/LD4uGJGEjRNIhCr83q7KXocpot9dKc=;
	b=cnXnck9mqxMYWNUHBKiFuSrhMhP3FswThbmZsM3xLz4lS/zP4WsyRbQq5uci1b+3fRhw
	 K22Qh/VOS3KUBDum2u5TS4PDT47CnsYgaJ4SFfW+S9w0gw6tts3wVqI7saaHqTZbAVeYW
	 6pkclLe4yxZgHuyGXmULB1itiY3Cw5/q+Bmb50+ymQunCdN6HrgmoXHIZK7jpyaKeZFBT
	 NkGdxn0TZuD+YJ8uTVNtqxrY5G9WDtoYOg7tadLGp3OQmQDiV1DfwZpGJeuOamyic8sJS
	 Xbsc4H4YMkjEvmiUGKbL15PSAq0hiCFyhrXV/V1AR7HX9+ZPVnRRHfx2sO3iqHMLxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=o4V97q6t;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF210606A68D;
	Fri,  1 Jan 2027 14:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF210606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=o4V97q6t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=uVS67kebgBMn/LD4uGJGEjRNIhCr83q7KXocpot9dKc=;
	b=o4V97q6tH6pKKBTYDkK2OiHX4/ccqVPuwZbX5JmdsNuX66qvH2in5csVRrE15n
	Wig4A3/4+zwBznEKZscLZdo40I7nwenHK3yPLxRg1mtwzG/EOWO4sp3x3RcsH3cG
	DnvK3YydaYNHt4S/P70OKMjDrLDxuxLYL66b3DIwDUPMo=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgB3bRgeuTdrtzaWAA--.56865S2;
	Fri, 01 Jan 2027 22:33:02 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.181.6.113])
	by mtasvr (Coremail) with SMTP id _____wDHAN0SuTdrZcwuAQ--.48187S3;
	Fri, 01 Jan 2027 22:33:00 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] backlight: qcom-wled: disable OVP IRQ outside wled->lock
Date: Fri, 01 Jan 2027 22:32:45 +0800
Message-ID: <179881396506.30927.16467473423046714002@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgB3bRgeuTdrtzaWAA--.56865S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWfGr17XFWfGF1rWFyfZFy5Jwb_yoWDZF48pa
	y2ya4ktrWFqrWv9r1UJw17Xr15Wr409rWUGr4kGa47Zw15Arn3WF1fZa4a9FyxXr9rXa9I
	9F40qFs5uF4UAr7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcTCGs2djYZ1wAAsN

wled_update_status() and wled_short_irq_handler() hold wled->lock across
wled_module_enable(wled, false), which calls cancel_delayed_work_sync()
and synchronous disable_irq(wled->ovp_irq). Meanwhile, the threaded OVP
handler wled_ovp_irq_handler() acquires wled->lock to run
wled_auto_string_detection(). This creates an AB-BA deadlock when an OVP
interrupt fires concurrently with a disable or short-circuit recovery.

Introduce an outer mutex wled->enable_lock to serialize module enable and
OVP IRQ lifecycle transitions, enforcing the lock hierarchy:

  wled->enable_lock -> {wled->ovp_work, wled->ovp_irq} -> wled->lock

Move wled_ovp_work scheduling and synchronous disable_irq(wled->ovp_irq)
into a new wled_ovp_irq_enable() helper called under wled->enable_lock
only after releasing wled->lock. Track wled->enabled (under wled->lock)
and wled->ovp_irq_enabled (under wled->enable_lock) so IRQ enable and
disable remain balanced across error paths.

In wled_ovp_irq_handler(), acquire wled->lock before reading INT_RT_STS
and FAULT_STATUS, bail out early if !wled->enabled or
wled->disabled_by_short, and when wled_auto_string_detection() sets
wled->disabled_by_short (and clears wled->enabled) because no valid sink
remains, disable the OVP IRQ with disable_irq_nosync(irq) after dropping
wled->lock so irq_finalize_oneshot() leaves it masked.

In wled_configure_ovp_irq(), request the OVP IRQ with IRQF_NO_AUTOEN
under wled->enable_lock before publishing wled->ovp_irq and enabling it
if the module is already lit, avoiding probe-time races with the short
IRQ handler.

Found by code inspection on v7.4-rc4 and compile-tested only (no
Qualcomm WLED hardware available).

Fixes: 8663c188beea ("backlight: qcom-wled: Add auto string detection logic")
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---

Changes in v2:
- Redesign the fix to keep synchronous disable_irq(wled->ovp_irq) outside
  wled->lock using an outer wled->enable_lock mutex instead of switching
  wled_module_enable() to disable_irq_nosync(). This avoids letting
  wled_ovp_work() unmask the IRQF_ONESHOT IRQ while an in-flight OVP
  handler is still running.
- Track wled->enabled and wled->ovp_irq_enabled to keep IRQ enable/disable
  balanced across regmap error paths and short-handler failures.
- Read INT_RT_STS and FAULT_STATUS under wled->lock after checking
  wled->enabled && !wled->disabled_by_short, and disable the OVP IRQ when
  auto-detection locks out the module with no valid sinks.
- Request the OVP IRQ with IRQF_NO_AUTOEN under wled->enable_lock during
  probe to avoid racing with the short IRQ handler.
- Link: https://lore.kernel.org/all/179790943910.243262.4702627617872226981@whu.edu.cn/
 drivers/video/backlight/qcom-wled.c | 121 +++++++++++++++++++++-------
 1 file changed, 90 insertions(+), 31 deletions(-)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736..19e23f88d 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -183,6 +183,7 @@ struct wled {
 	struct device *dev;
 	struct regmap *regmap;
 	struct mutex lock;	/* Lock to avoid race from thread irq handler */
+	struct mutex enable_lock;	/* Serializes module enable and OVP IRQ */
 	ktime_t last_short_event;
 	ktime_t start_ovp_fault_time;
 	u16 ctrl_addr;
@@ -194,6 +195,8 @@ struct wled {
 	u32 short_count;
 	u32 auto_detect_count;
 	u32 version;
+	bool enabled;
+	bool ovp_irq_enabled;
 	bool disabled_by_short;
 	bool has_short_detect;
 	bool cabc_disabled;
@@ -341,6 +344,33 @@ static void wled_ovp_work(struct work_struct *work)
 	enable_irq(wled->ovp_irq);
 }
 
+static void wled_ovp_irq_enable(struct wled *wled, bool enable)
+{
+	lockdep_assert_held(&wled->enable_lock);
+
+	if (wled->ovp_irq <= 0)
+		return;
+
+	if (enable) {
+		/*
+		 * The hardware generates a storm of spurious OVP
+		 * interrupts during soft start operations. So defer
+		 * enabling the IRQ for 10ms to ensure that the
+		 * soft start is complete.
+		 */
+		if (!wled->ovp_irq_enabled) {
+			wled->ovp_irq_enabled = true;
+			schedule_delayed_work(&wled->ovp_work, HZ / 100);
+		}
+	} else {
+		if (wled->ovp_irq_enabled) {
+			wled->ovp_irq_enabled = false;
+			if (!cancel_delayed_work_sync(&wled->ovp_work))
+				disable_irq(wled->ovp_irq);
+		}
+	}
+}
+
 static int wled_module_enable(struct wled *wled, int val)
 {
 	int rc;
@@ -355,20 +385,7 @@ static int wled_module_enable(struct wled *wled, int val)
 	if (rc < 0)
 		return rc;
 
-	if (wled->ovp_irq > 0) {
-		if (val) {
-			/*
-			 * The hardware generates a storm of spurious OVP
-			 * interrupts during soft start operations. So defer
-			 * enabling the IRQ for 10ms to ensure that the
-			 * soft start is complete.
-			 */
-			schedule_delayed_work(&wled->ovp_work, HZ / 100);
-		} else {
-			if (!cancel_delayed_work_sync(&wled->ovp_work))
-				disable_irq(wled->ovp_irq);
-		}
-	}
+	wled->enabled = !!val;
 
 	return 0;
 }
@@ -477,8 +494,10 @@ static int wled_update_status(struct backlight_device *bl)
 {
 	struct wled *wled = bl_get_data(bl);
 	u16 brightness = backlight_get_brightness(bl);
+	bool toggle_enable = false;
 	int rc = 0;
 
+	mutex_lock(&wled->enable_lock);
 	mutex_lock(&wled->lock);
 	if (brightness) {
 		rc = wled->wled_set_brightness(wled, brightness);
@@ -514,12 +533,16 @@ static int wled_update_status(struct backlight_device *bl)
 			dev_err(wled->dev, "wled enable failed rc:%d\n", rc);
 			goto unlock_mutex;
 		}
+		toggle_enable = true;
 	}
 
 	wled->brightness = brightness;
 
 unlock_mutex:
 	mutex_unlock(&wled->lock);
+	if (toggle_enable)
+		wled_ovp_irq_enable(wled, !!brightness);
+	mutex_unlock(&wled->enable_lock);
 
 	return rc;
 }
@@ -590,13 +613,17 @@ static irqreturn_t wled_short_irq_handler(int irq, void *_wled)
 	int rc;
 	s64 elapsed_time;
 
-	wled->short_count++;
+	mutex_lock(&wled->enable_lock);
 	mutex_lock(&wled->lock);
+	wled->short_count++;
 	rc = wled_module_enable(wled, false);
 	if (rc < 0) {
 		dev_err(wled->dev, "wled disable failed rc:%d\n", rc);
-		goto unlock_mutex;
+		mutex_unlock(&wled->lock);
+		goto unlock_enable;
 	}
+	mutex_unlock(&wled->lock);
+	wled_ovp_irq_enable(wled, false);
 
 	elapsed_time = ktime_us_delta(ktime_get(),
 				      wled->last_short_event);
@@ -606,19 +633,26 @@ static irqreturn_t wled_short_irq_handler(int irq, void *_wled)
 	if (wled->short_count > WLED_SHORT_CNT_MAX) {
 		dev_err(wled->dev, "Short triggered %d times, disabling WLED forever!\n",
 			wled->short_count);
+		mutex_lock(&wled->lock);
 		wled->disabled_by_short = true;
-		goto unlock_mutex;
+		mutex_unlock(&wled->lock);
+		goto unlock_enable;
 	}
 
 	wled->last_short_event = ktime_get();
 
 	msleep(WLED_SHORT_DLY_MS);
+	mutex_lock(&wled->lock);
 	rc = wled_module_enable(wled, true);
-	if (rc < 0)
+	mutex_unlock(&wled->lock);
+	if (rc < 0) {
 		dev_err(wled->dev, "wled enable failed rc:%d\n", rc);
+		goto unlock_enable;
+	}
+	wled_ovp_irq_enable(wled, true);
 
-unlock_mutex:
-	mutex_unlock(&wled->lock);
+unlock_enable:
+	mutex_unlock(&wled->enable_lock);
 
 	return IRQ_HANDLED;
 }
@@ -736,6 +770,7 @@ static void wled_auto_string_detection(struct wled *wled)
 	if (!sink_valid) {
 		dev_err(wled->dev, "No valid WLED sinks found\n");
 		wled->disabled_by_short = true;
+		wled->enabled = false;
 		goto failed_detect;
 	}
 
@@ -891,15 +926,20 @@ static int wled_auto_detection_at_init(struct wled *wled)
 static irqreturn_t wled_ovp_irq_handler(int irq, void *_wled)
 {
 	struct wled *wled = _wled;
+	bool disable_ovp = false;
 	int rc;
 	u32 int_sts, fault_sts;
 
+	mutex_lock(&wled->lock);
+	if (!wled->enabled || wled->disabled_by_short)
+		goto unlock_mutex;
+
 	rc = regmap_read(wled->regmap,
 			 wled->ctrl_addr + WLED3_CTRL_REG_INT_RT_STS, &int_sts);
 	if (rc < 0) {
 		dev_err(wled->dev, "Error in reading WLED3_INT_RT_STS rc=%d\n",
 			rc);
-		return IRQ_HANDLED;
+		goto unlock_mutex;
 	}
 
 	rc = regmap_read(wled->regmap, wled->ctrl_addr +
@@ -907,7 +947,7 @@ static irqreturn_t wled_ovp_irq_handler(int irq, void *_wled)
 	if (rc < 0) {
 		dev_err(wled->dev, "Error in reading WLED_FAULT_STATUS rc=%d\n",
 			rc);
-		return IRQ_HANDLED;
+		goto unlock_mutex;
 	}
 
 	if (fault_sts & (WLED3_CTRL_REG_OVP_FAULT_BIT |
@@ -917,12 +957,17 @@ static irqreturn_t wled_ovp_irq_handler(int irq, void *_wled)
 
 	if (fault_sts & WLED3_CTRL_REG_OVP_FAULT_BIT) {
 		if (wled->wled_auto_detection_required(wled)) {
-			mutex_lock(&wled->lock);
 			wled_auto_string_detection(wled);
-			mutex_unlock(&wled->lock);
+			disable_ovp = wled->disabled_by_short;
 		}
 	}
 
+unlock_mutex:
+	mutex_unlock(&wled->lock);
+
+	if (disable_ovp)
+		disable_irq_nosync(irq);
+
 	return IRQ_HANDLED;
 }
 
@@ -1683,24 +1728,36 @@ static int wled_configure_ovp_irq(struct wled *wled,
 				  struct platform_device *pdev)
 {
 	int rc;
+	int irq;
+	bool enable_ovp;
 
-	wled->ovp_irq = platform_get_irq_byname(pdev, "ovp");
-	if (wled->ovp_irq < 0) {
+	irq = platform_get_irq_byname(pdev, "ovp");
+	if (irq < 0) {
 		dev_dbg(&pdev->dev, "OVP IRQ not found - disabling automatic string detection\n");
 		return 0;
 	}
 
-	rc = devm_request_threaded_irq(wled->dev, wled->ovp_irq, NULL,
-				       wled_ovp_irq_handler, IRQF_ONESHOT,
+	mutex_lock(&wled->enable_lock);
+	rc = devm_request_threaded_irq(wled->dev, irq, NULL,
+				       wled_ovp_irq_handler,
+				       IRQF_ONESHOT | IRQF_NO_AUTOEN,
 				       "wled_ovp_irq", wled);
 	if (rc < 0) {
-		wled->ovp_irq = 0;
+		mutex_unlock(&wled->enable_lock);
 		return 0;
 	}
 
+	mutex_lock(&wled->lock);
+	wled->ovp_irq = irq;
+	enable_ovp = wled->enabled && !wled->disabled_by_short;
+	mutex_unlock(&wled->lock);
+
 	/* Keep the OVP irq disabled until the module is enabled */
-	if (!wled->brightness)
-		disable_irq(wled->ovp_irq);
+	if (enable_ovp) {
+		wled->ovp_irq_enabled = true;
+		enable_irq(wled->ovp_irq);
+	}
+	mutex_unlock(&wled->enable_lock);
 
 	return 0;
 }
@@ -1740,6 +1797,7 @@ static int wled_probe(struct platform_device *pdev)
 	}
 
 	mutex_init(&wled->lock);
+	mutex_init(&wled->enable_lock);
 	rc = wled_configure(wled);
 	if (rc)
 		return rc;
@@ -1799,6 +1857,7 @@ static int wled_probe(struct platform_device *pdev)
 		return rc;
 
 	wled->brightness = rc;
+	wled->enabled = !!rc;
 
 	rc = wled_configure_short_irq(wled, pdev);
 	if (rc < 0)
-- 
2.43.0

