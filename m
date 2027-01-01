Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814546;
	b=yDcFAJH+wO456yIvceXkS3K2yDMd2XCH5AYNymnMF/dgrbCbY6oYUKMvtuiP/+YANxfa
	 7yauychRQnZxJba+RbhVG+m/v0zz1E75wyMix+DWxlAOtwlgw3+TAAK5pSXYCrVxYrZDJ
	 qVYDwhcF4u4S1WSQxR71bRrSqP2fEwhMx56Eu72bt0EWnPTfe6XZgzYd/7zC/bSRtswUd
	 6U73obMR5DSW8O9BACbUFl+LTXy9CxIQnWzUGHIkMqXCuBCcXB+5bs6v5LW7IWj2avz/p
	 NcwPGzQP7AhmR/xighM4S89WlICGxIYaoKwCNjDELlV3YVobU89xKwoHBrbTsOSF+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=yf62B27mTkg3VjSKdysskLVm/FD2L0vOgkVguTIMLrY=;
	b=Th2efrB6S47ADyFXzSu0VNMKzRbqONEE9Y0ihPOlnuAyz7CN9dQzA9sKgK4xch5svxHG
	 alGrqJAh5/0AW74eKEYU3OVydP1of/Ye3C6fyP7IaJzgW7KxjmJnc6HLiX8tMnK5MMqvw
	 0JvI+oufPnVYRB2Yz8GSSRVnlxTkFTwh3WEaJWQIzXVIEFvfQTSObPI6RBBJ0+eJqJ6FD
	 c60t+lFpB6qVX9omRVgLuIrWOvzHA1bKqj/b1+rWS2gMSeF3pn5/SpAwxWaMRYvyHWUha
	 eE/1Ut/DZGHuSvfyZ67uB8Ua2DOWxDLzcEIdAegXlKqVwNVJdWKIBZhDMwX+BiLbRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuhkI8lt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EB8606A31F
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 14:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuhkI8lt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA29F1F000C4;
	Fri,  1 Jan 2027 14:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798814546;
	bh=yf62B27mTkg3VjSKdysskLVm/FD2L0vOgkVguTIMLrY=;
	h=From:To:Cc:Subject:Date;
	b=EuhkI8lt0VHxfoIun+QvzaDJ8aqVbavkWYB7CaFgNaVSlJRlWOs86QNtCsdskjmCc
	 BaY+J64DRQEzh+G7BAI/yQRMQ5b41HVdqLxywDa6WKuDUSRmYiCBlOC0SBLVJ4scqp
	 jmhTCKPB9hLMSfJ9qyTXOiG15/I+xhRVbEBQLa/6tmpTvnICJTebtEhl0rijhIsGRv
	 FQp1djz6mWLcgk+LiefU4moD70u8WA97NaAafFtlAYwNFFh6roNQRkhbpSj5bnqf63
	 fgIaKBR0fYPi4jUjqOx68HwCEXnIH1B6uUsMxnhgvBd/K0lNAioy6fPnPC3PXqcysx
	 Q7BJm6PtNFTmQ==
From: Thorsten Blum <blum@kernel.org>
To: Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Helge Deller <deller@gmx.de>
Cc: Thorsten Blum <blum@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org
Subject: [PATCH] backlight: Use swap() in bl_power_store()
Date: Fri,  1 Jan 2027 15:41:28 +0100
Message-ID: <20270101144126.85287-3-blum@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1465; i=blum@kernel.org; h=from:subject; bh=ADr0A4mn9lzUr2jU7k6dNypSyQWexuLFw3xwyFaljFg=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNnmu8US2OJvXjYK8johHuck8lR9apGYhURVz2sW1kULb m9Zz7K5o5SFQYyLQVZMkeXBrB8zfEtrKjeZROyEmcPKBDKEgYtTACaSYcHIcM3MQLpOkWlPXvAu FhvuP2eiHHgkOp1q/s/c0Wj69I3hHEaG/x8eJZbt/lEj5i36nu97eMmBbr4vskxvPlw1zFSrTfH mAAA=
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Swap the requested power with bd->props.power and swap it back if
backlight_update_status() fails. Drop the now-unused old_power variable.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/video/backlight/backlight.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/video/backlight/backlight.c b/drivers/video/backlight/backlight.c
index fc9bb303e8c5..ed0ff23fa99e 100644
--- a/drivers/video/backlight/backlight.c
+++ b/drivers/video/backlight/backlight.c
@@ -8,6 +8,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/device.h>
@@ -147,7 +148,7 @@ static ssize_t bl_power_store(struct device *dev, struct device_attribute *attr,
 {
 	int rc;
 	struct backlight_device *bd = to_backlight_device(dev);
-	unsigned long power, old_power;
+	unsigned long power;
 
 	rc = kstrtoul(buf, 0, &power);
 	if (rc)
@@ -158,11 +159,10 @@ static ssize_t bl_power_store(struct device *dev, struct device_attribute *attr,
 	if (bd->ops) {
 		pr_debug("set power to %lu\n", power);
 		if (bd->props.power != power) {
-			old_power = bd->props.power;
-			bd->props.power = power;
+			swap(bd->props.power, power);
 			rc = backlight_update_status(bd);
 			if (rc)
-				bd->props.power = old_power;
+				swap(bd->props.power, power);
 			else
 				rc = count;
 		} else {
