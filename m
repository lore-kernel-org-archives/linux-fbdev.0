Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557725;
	b=nOTAVWZ2k0rTf8j32Z4WcONAwb5scJcgiST32YNYhDwrVLngKa/FFVty+2klemjTckaX
	 47cPDCTZXq/tK9quGh15nqy94qZPMufm4e9ffnn9/Q8uZTa0oOmf7CdU+mX/wNpBzJJQs
	 yCzHGfjPSUvp7z2Z55L+5ahgfJgLeu5oWxH369atrUssy4YgMYTE5B/18K26p17oo68sw
	 Il98sr4d1VoLyu3FkJY9JdFvfFJfAJvCDhJS1te8J3Po0EBfJObDJI0QYGCJo1CmdwmpJ
	 OdOK/Hf3KkkU4J/kgadT5fWuWA7ofwd+YYqBYhHlU6qQGjglkBORCNFG4JH9OGLFb/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
	b=EaG9y8DbzgnkGPC3J1kW6pPEu/Mue5d6ddeI98Ly9RkuAEuIMVbIl1VfJESVylRIMbM7
	 4BFa7NSzp8H/UB0EVFzOeb2szA8d2+k3rVu37LmtsgTlmpW71W2siKAIO9ycnimV/ZzSK
	 Efoj/ka7onxWWRA2/vJIZDD5Z5PpY9ykq0EawvjbmhF9tLz6GHaTmLDVLF40+WLjfxFmY
	 S8yfKH4DAPm6oTRMH+5itrCJoITNvXlbNL7u8DyX9ImUhQn9mXG+L5fx3Lhqt1sZ93z3L
	 /nUG4O1gprdq3PXchmRIsZHfrIeMNMrO+XORaA6EiwOV8tAH+l+rXA0RmaeVhKvqJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdiXj4bZ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AF0606A31D
	for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 01:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39AF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdiXj4bZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso1992441eec.0
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 17:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797557724; x=1798162524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
        b=qdiXj4bZ2AiyntLpTX5rO8F/RVaHuxc9c29qvQ2H7DRTqqf5u0+y/yXDt6LDGgFAsD
         s7mp0uQIK4s7N3DUltlMcvBFpbuXB8tWGsWedQiraMeXlkv2v0P/IEY26itqFGosry8l
         T8s7LpzNRxfoEKQS/bGHOBgFfYFwXNWl3GXKbOumspejrmOm0tO+bPWLaGoCa9IsCM9v
         OcD18LQ4W9enH5Z0NYznuVl+y/Q90kYkvPTyFxLaLZnEeWcbq0vlPcBoxTlddkKbBtxL
         iDSyC4I0vynQNEQSVk25d2Wy0blx78aJQVTzYRwFQ2x4rcNtC/OV/OIi2FAVULWSF8G8
         EaOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557724; x=1798162524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
        b=xM2ovcaTBEK+nmYDa4nDJ2eIgKHk4f/pmE7nw6FOY3qVcE7Ns7FloL/gVCpuyRT/00
         N8NY0FlhKEhC6VEo21+TGAEmbtMggdPaQ3S/vIFxYdQG//UdEJLPWEm49vTvVDQrTbW8
         +QAr6L+OuREw6Co1f1Mb3Su7Ah2Zv7OjPdSQS8shMDhrnz0o+ILSSje4X1D1yDOmhj9m
         ImeCGES5w0iagK/waU6L78vgOVj7adCKu7jnRr+SBSs7wX6TEaK2et+IDulHtXxKTZcV
         uPhkxZbbvZoF7XMsPcU7jvWEhGQc20gmhGMBkKWWwUAYqmcNJ8UykUi0jMqsTbtUmx/s
         OjCw==
X-Forwarded-Encrypted: i=1; AL+hErEzYklQDqBDw2eL40LQkw7MYNb11J9Kr+mSgPyEnPSsW7shT6AeSfhljr5eKBjRQw8E9eDyHCFXm0Df6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuCEDi/HCVC6k7UWz7S7LhwBS1MiW7SknPJZFP/5pbK6Sn6m0m
	gkwu9s9Yw/reVUH8HgY3r/V0xM9d9mmET9UXf8zr7M8/0mv8uMk2cwE=
X-Gm-Gg: AZFdTZdgH2dkXiArOkoGD3sztzPm0PTswMRMiiOg77EkcAXevH53GsEo7fTbZCFjEiw
	O3HvRD70iouhKXpZUU83hpbBLInhQAXZgb+PwN3lThYQQjvGpiyRIW0zn0VvkToTT46xSWt2eqB
	WljjTA/uiZMErmgrpVVIUVxcBdjG8CbT6MnGDVCzPY8xtefDKrY/8yN1tnF3WGd9BZZcvXmQJ7O
	5N5kQmORRx0H0vFBcBe3D/wNp8TclT+yRhGEPBrf33xOkWCSrmZDVQDWwHXOI+Q46QKzEb7GB17
	khxgybyte2/JfFI+eIpFn5koZTv9ZFIFVKyu1BP0VeJUrmP2xyVRPDkhH6obI77gJcF1O/97qD5
	RBDgH+4/LAbf6Qq+NpAKbrBKykTEKKyr6mtkrDVZzIBcZD65mNoTqhPWjcfokv1FLyt5ManwFh0
	XB3bVlc4vSuVnmlkwHaKoZDcTQZRmjAtUZzwYMEKrgfELBNpdfb5pE1vq/1WrPn5A0SSXfB4+l6
	WOemzgEPOmpGy86FQBRTz7sOKqbw8DTBygHZWpuieW4DA1lVl4VNHq6GDZMLqKwsDag2cGN+LSG
	ATdp9AQ3RyvfvoKN6c+xBwiaWgDbRafrm82+VRTfBmAcqZm48yEKcOQdvOfMav+4/fsJclKAOsp
	YXGmLkl7ykaQy0jqpS6eqAjQ=
X-Received: by 2002:a05:7301:fa87:b0:38a:7abd:3c75 with SMTP id 5a478bee46e88-38a84dd6795mr702586eec.28.1797557724198;
        Thu, 17 Dec 2026 17:35:24 -0800 (PST)
Received: from ninhodevil-omarchy ([2804:d45:b02c:7700:d987:2f67:3580:4cec])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm16046225eec.21.2026.12.17.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:35:23 -0800 (PST)
From: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
Subject: [PATCH] staging: fbtft: tinylcd: align arguments with open parenthesis
Date: Thu, 17 Dec 2026 22:34:49 -0300
Message-ID: <20261218013449.34095-1-danielgabrielteodoro17@gmail.com>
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

Align the continuation line of the write_reg() call with the
opening parenthesis to fix a checkpatch "Alignment should match
open parenthesis" check.

No functional change.

Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.56.1

