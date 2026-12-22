Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934229;
	b=ZxJRWshW2ywaqTsd3SiJaply0n2xkUlqyllZKT6ajfTJrP6+bQiU5zQ19vI33glncRoo
	 8YfMSzblhzF/3r9Bg+ktqXBbPdFGQ+LCnritBNLN3VF7QVKkVzVHl+9MkWS9Fb3uuKp+F
	 RJbQuVu5OhbTkTIJqakv0GYv73/5NHcE+vcNhELtgNLbZWAKZ2zlodPM2+mgpAD+rVBtq
	 HlYRhTOMWjbrT215ezh6Xg8OYMAn1qRzJ8nkV7ndi2yWrhmOyGzOiCnqcfMvcTs81/M9p
	 UvjqlfDMlx1dokr7Sld8OQ5tmRulxd4uELOVwunLYMi/GzjJV1zunC153fKL6QYuRKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YWV0Ka3SYeOIKBZVHictOduk7Sp8fd8Iqw24LRZcq4o=;
	b=N2kn4NDtSCQqWJFABftM2oEHAMu0aHkNmqDNImmSAayIEzhYkcnInXajyNVLZqT3vxcD
	 0MA9t8zv6yoMdA2D1tACZPXD8ChyLkTiIRWsHJV86cTi+uWzQfNds6lWXUfNAxa0ZH0dR
	 ZJwy3vctSBcWNiKiMoIwrTmaw5+ZZ5KuSHQ49by9oGOPyGth8Tf7OPqHOE5HH5Q6jHYS3
	 4e9tZdamd8dYB3vNzaR4YUIlDS8dYrtI2CLOF58xSusY20+t169oqXQMOH2N5tbADCVA2
	 69trrRGR4IRaW9Tnh8KFPtwntFfvCKrmni0rSLKMjO27RkMIhG2QDyIIp3RoQRkYPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2rPQZAR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571C8606A336
	for <linux-fbdev@vger.kernel.org>; Tue, 22 Dec 2026 10:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571C8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2rPQZAR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso321880f8f.0
        for <linux-fbdev@vger.kernel.org>; Tue, 22 Dec 2026 02:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934228; x=1798539028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWV0Ka3SYeOIKBZVHictOduk7Sp8fd8Iqw24LRZcq4o=;
        b=g2rPQZARR9sJZ5TdufFpExyOc3OCL1u4gN3DwZQbVnWAUTnWjHxozT3Gqn/v2pte6+
         uwqdHmqTTKGMIUMeWiGloXr9PFGzVHBIbzvN8M9YyVbcZfHVkAJ8+wRHswrJcBY4/JY6
         SmzeYg15lmhSZvnTtiFMfb7tJ+ISLypt1pqPx1F5j6Sqx62HxnkyuAq2dS1CEJmn9djj
         v57dsb8O60s2eXBYyXoXsdapj3bPSnNMpaoeuBsNbLWxRGHPqXsSo0WAJLpivYJmlfq6
         KTim0nG0tvh+m89yw5Fbw2XoCm/QozD4oNokQb1qzUrJh7t1201zRYwRb9nus6VxFctK
         7yHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934228; x=1798539028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWV0Ka3SYeOIKBZVHictOduk7Sp8fd8Iqw24LRZcq4o=;
        b=wOvoOeLwEyd7eCEj4NdWllKTTM5dUTYnvgcfHoEjdL/MqeCWI2Ms+k2J29gT2WGHVE
         Jy09W1zp+FkutKwqMDaN+OD5vPCPF/WFF8sNM52enI5NQrow/gXYp7ouElhY2/ehpzJ6
         ZrHKdyUvfVMPp4LGHCB8CVxbb4XsKLjsbxmJbYmypyjd7whPExsp1RjsasCnh7+2X95d
         aB1PT06zwEf5qm1R6kh2+6ZCy2C0V3oVcoFouaLwHTxN9/C1IPwbP+MTEi9i5kJ1qZlT
         LQymmCErKysr2R9lbm9VCMKj01JLpodl0/ujQih2SfrhpQi6nx6OIxs+CuVmhoGnnrIW
         +gQQ==
X-Forwarded-Encrypted: i=1; AL+hErFEAvjtI1Ap2KoTcRebNkKH7ZLsxajqpbuWzWnX+usG1UWveOkH6EZubloBN6ftjQr8mUGmNbxfaOhOGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBKnl3f2LYiJ2wFuGhU+BPbH76iEKH9CWQ/A1CBg222K6wHoyM
	eSKlfiqowAI92w0bj1vxOJVBzmaCK47+zFfP/ubIbQDbTR7MAWAfBFqQ
X-Gm-Gg: AZFdTZdO5b0lDjfibF0pe/1XlkO24XjOeQhHqKe+4hh1MDAu1Fr3EuOeVWBtbn+HEOn
	WzwFa8Ti8bVEllL+27pf+DniyJrKytzRsAG5o9NPAVwpLQ93tU52nxysPbn3gwClJZ+sEb2b/9K
	F9ssRScsbpCkeQG2LyIEilUTKLVtZ1GB/fzWXdxZcCDEtc9P1vw2mf/dNr0Ectif/CcGISZyi40
	1DXjNdp0MTDK+NEcuv4JNGfoDHf43+iHXzMMZm6A1z7+O6rxP8LDJClHC6O4h5AUWTOOh0o65Wa
	YaERBJF7eh8AqPp/5qXI7JHnmByuYY3u04yrqZOiXzS8kbzKWhUXeeRhQsUgo4opNqngrkNNUKJ
	329YdzyKGpICvYWuztMY88yoUmjEvfOxTLMbhAbN7FCHfDHguMj3/BIg7K21KgVjtpK9iQ8V00p
	Krcx2zFlxfpwKdRKk5HcmdkUHvdPCwmMX9QSZRbzxsZo9FjumMgOwiWs+Bs50M+WzCWNWZmpkqL
	HEGmFIKeqiRxb73p4IBqHizgupAQZlLDbP/CFEvwC+Z82rhQKyyG/NamN0zrFiTw5h1roZhvczc
	+oJNAefcl+2RkqOwCR3kfqfCmS8E4NY5HN4vjh0idHpJ+OJh6YY3aH5TSQgT7uKRaQmEYIIl6g=
	=
X-Received: by 2002:a05:6000:2210:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4effe7bd249mr2891831f8f.29.1797934227504;
        Tue, 22 Dec 2026 02:10:27 -0800 (PST)
Received: from mimi-cachy-NB.fritz.box ([147.78.241.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm22415707f8f.43.2026.12.22.02.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:10:27 -0800 (PST)
From: Mia Kehl <miasophie.kehl@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Mia Kehl <miasophie.kehl@gmail.com>
Subject: [PATCH] staging: sm750fb: clear old address when panning the display
Date: Tue, 22 Dec 2026 11:10:15 +0100
Message-ID: <20261222101015.21416-1-miasophie.kehl@gmail.com>
X-Mailer: git-send-email 2.56.1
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

hw_sm750_pan_display() ORs the new start address into the value read
back from the framebuffer address register without clearing the old
address first. Bits from the previous position stay set, so panning
ends up at a wrong address. Panning back to offset 0 has no effect.

The FIELD_VALUE() macro used to clear the address field. This was lost
when the macro was replaced by open-coded register accesses. Clear the
field again before setting the new address.

This was found by code review with the help of Claude Code, which also
wrote the fix. Compile-tested only.

Fixes: 4463690afc06 ("staging: sm750fb: change definition of PANEL_FB_ADDRESS fields")
Fixes: 7ea833df30ad ("staging: sm750fb: change definition of CRT_FB_ADDRESS fields")
Signed-off-by: Mia Kehl <miasophie.kehl@gmail.com>
---
 drivers/staging/sm750fb/sm750_hw.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750_hw.c b/drivers/staging/sm750fb/sm750_hw.c
index 4dfa1cb6b352..468ae39673bc 100644
--- a/drivers/staging/sm750fb/sm750_hw.c
+++ b/drivers/staging/sm750fb/sm750_hw.c
@@ -518,11 +518,13 @@ int hw_sm750_pan_display(struct lynxfb_crtc *crtc,
 	total += crtc->o_screen;
 	if (crtc->channel == sm750_primary) {
 		poke32(PANEL_FB_ADDRESS,
-		       peek32(PANEL_FB_ADDRESS) |
+		       (peek32(PANEL_FB_ADDRESS) &
+			~PANEL_FB_ADDRESS_ADDRESS_MASK) |
 			       (total & PANEL_FB_ADDRESS_ADDRESS_MASK));
 	} else {
 		poke32(CRT_FB_ADDRESS,
-		       peek32(CRT_FB_ADDRESS) |
+		       (peek32(CRT_FB_ADDRESS) &
+			~CRT_FB_ADDRESS_ADDRESS_MASK) |
 			       (total & CRT_FB_ADDRESS_ADDRESS_MASK));
 	}
 	return 0;
-- 
2.56.1

