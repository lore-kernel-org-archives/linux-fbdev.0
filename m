Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798028089;
	b=mmv/n/20x2BZgj+y3Hy7rW3M50uCTXy+0wPJRNnkYyWiWxvJrszlsLxYSAcaeAfi8X9p
	 bfQFuXK/OpkMrMzTgBFQQtalXN4PheAkX9uvI/1AiBuZFnazZb/BXOzKqfOkjKlRyHQYY
	 rCc33WQ0C+yRSTmVpw0folq4UIOUddcoF8gK4p7s7sBFPeSxNHF5OPzpLGuN3NXEBWcTS
	 2RGN5ej17x/s30yqGAignDKUQ/Vi2jHSkc2Q3XKnUR/QXX0X/vRUG+wmy6RWDLE5Kpykw
	 W8Gm4K0rWxx0CGYj18qvO9mcIJE+apVM88ynJE8x68ZLQWlfkUTlRXXynQ4MGK/kW+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DtfsnfImAx/YMt5iso+4S1JAlfSsRd/N7tdNZQPHbU8=;
	b=FQDNru055t5il9RWg/QGNlDeGYspvLahjPkTz/SYvac4vhLXj4rsP9LCipWmmJwMfhyN
	 SMcJ5KZy6S7UT8DKlXhf3hyBc441EMpusaLLQ5F77kbABjb+cBOcVljEdc6BVZqGYoDAu
	 EyPFGWZIkZYWrif3xm8p/QtF8sYROi7LbIh61q2q3XTMuDXhfn6+rbRHrjbw/R5D3RllD
	 dR0TuKkQ7pS/LBMztu8yqpzHV09BgAp597mMUJQiUZPyfy3SKdGNG4fXixonS1M+XZFEj
	 rw/yDv1UR4MxZHZ1RAlLJrbPhvZ05Ukf/l2ho+5J63JgZwpPC2APkYH8EYGu1ENDkxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxSB1mkS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D95606A333;
	Wed, 23 Dec 2026 12:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxSB1mkS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798028088;
	b=hzQEVUHiEYfW+RXgsyumIotx6dpCRIZ3uQm6EYlPDiHdbcSWUbOw79v++wBOVdXRp1u7
	 rqI5aWeEfJdUb7E5Y9ZTcd9i4m6gBN1/4a2DqJzCXswmpVb+itP6enkIYWtRszfPmsqfp
	 Se9apU+F90+RpFUOHdO5UegibvC95UhbIuvW9zzwUXnrimLmB4gN/jLb+a1ixHrRdt4Ql
	 0o0SpwgK/iNs8svTw33F2r5bi0LdkvM1zZxQPf6nUCgUfKLZjuRDxKhaMGzyIn4MTIJ2V
	 UK/mA01g5Yb1+BGFt8es5Ej1RgAq9m8gtqBejcF2SPih0af8Fsfm4OAadyjqsJ/9Y3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798028088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DtfsnfImAx/YMt5iso+4S1JAlfSsRd/N7tdNZQPHbU8=;
	b=KHaECXBQ3G1eD6QQxoxVqvuwNFzRpgYFn4NXT/yT7ZOwNRWvdER1kSL1uoZmsKfcrGuL
	 i7bQapu0vkU1NmFd6dRw0VkuVI8zA+3GJ+i5bD6V6yGV1YgJu9YgA0l3cVYe43uDP2SN9
	 oS3iMTXVwD3NPKxn/uKGBqXqg/T59Of8LkktK1w1x6PGp1A597gS1+dB7YHeESckPzTQE
	 2dcxpfeZdrt3c+64KpfTn6daits/FQYwRNJHRz+YHg/vQWUeVSFtFDi4h8xXn6NDDACo1
	 aqF3VwfnmKf7yCPYo9oshJDYE+qiCbYYImFeNR3DXCZDXmWNSYyKyGZb2AHWkkv20Hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 645BA1F000D9;
	Wed, 23 Dec 2026 12:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028088;
	bh=DtfsnfImAx/YMt5iso+4S1JAlfSsRd/N7tdNZQPHbU8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RxSB1mkStrGVC8/Mx16klyBq0HFMxA5xGvR5N/+O9wZAkpGLFq2Lma3r1NAD+pCsE
	 GebLV5PpEfZ8FawaIjkjWGpGOc4hUeMW7IUBtJaRVYiEvkH69B6B+zev58I+/am9dY
	 qtCHGhtAJgRf/HMPnCnMF3MzNKKvetz76FElU70+1zsgzsiDEB3Bgi3etCGp0IHN6H
	 tpPEkhBTYm3HDAunoS2tOp3tVzknKsgURHHEw/8teAkUa3y4XVM9wEJozDoE0kdLEb
	 hiXqMsc9x869OFxLjtNdunZ8vhcbiVSDmv5TPghx+zI2tWfxTZ7NgOlzHLJy1bhw/A
	 WMFfZa1YrhoOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5FCD56F93;
	Wed, 23 Dec 2026 12:14:47 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 12:14:47 +0000
Subject: [PATCH] fbdev: udlfb: make the edid attribute writable only by
 root
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-udlfb-edid-perm-v1-1-5b0d277e11c1@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gY0ZbR4FXFhbaoR/2hVBsS7T
 0eX3+K9CwJ74QBVcoHnU4KsS0SeJtAN7dIzio0GyqjIiRQednIG2YrFjf2MpXZKlR/SpA3EavP
 s5Psc6+Z1OMzI3f7fwH3/AFR/BP5zAAAA
X-Change-ID: 20261223-udlfb-edid-perm-78f33752828b
To: Bernie Thompson <bernie@plugable.com>, Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798028087; l=1779;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=Q1KCkNWLqnFzXdbPtUXLooHRB4v/QrnYxl7Mj8QfxJU=;
 b=0jBf25GPVR1CRLkJgPMPVTERcciNp1YPYEJqgLxtdxB958rhXWTta9G2HWri4ty9FVmwkV99/
 sCZ8bmWiD2JC65hQBJsPxnbPPTSRDkUnSyEG3YZ9WuciAoe0rvsnLwb
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

The edid sysfs attribute of a DisplayLink framebuffer is mode 0666.
Writing 128 bytes to it makes edid_store() call dlfb_setup_modes(),
which throws away the mode list, re-reads the EDID from the display
over USB and rebuilds the list. If the display does not return a usable
EDID, the written one is parsed instead and, once accepted, the display
is reprogrammed with dlfb_ops_set_par(). The write is refused only
while the framebuffer is open.

So any local user can make the driver rebuild its mode list at will
and, when the display has no readable EDID, pick the video mode and
feed the EDID parser data of their choosing. Supplying a backup EDID
is an administrator's job: make the attribute 0644, like metrics_reset
beside it, which is already S_IWUSR.

Fixes: 8ef8cc4fca4a ("staging: udlfb: support for writing backup EDID to sysfs file")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Found while auditing other-writable kernel interfaces with LLM
assistance; verified by reading the source.
---
 drivers/video/fbdev/udlfb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/udlfb.c b/drivers/video/fbdev/udlfb.c
index 8b7b4bdac4fb..685c82de4895 100644
--- a/drivers/video/fbdev/udlfb.c
+++ b/drivers/video/fbdev/udlfb.c
@@ -1520,7 +1520,7 @@ static ssize_t metrics_reset_store(struct device *fbdev,
 
 static const struct bin_attribute edid_attr = {
 	.attr.name = "edid",
-	.attr.mode = 0666,
+	.attr.mode = 0644,
 	.size = EDID_LENGTH,
 	.read = edid_show,
 	.write = edid_store

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-udlfb-edid-perm-78f33752828b

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


