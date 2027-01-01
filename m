Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829899;
	b=II4oTzcUOZFRWlfQ2AFmwqMEcakRFy9ce4uYY8aod1iYB/86AzXqTx8LBkxmYuRud2Bj
	 1B0/SF4hQE1Ig4r8vuJUqLyb9puamMS9CQPsDM745NONGF26i79Y7LEmKlSmeM+FZNtyC
	 iW5qN4D1m4FtWRnYAhUrgsQWIZKj6HHHQZ6xyAIIcUv1aC6dm7QV9AuoHRK7wU6+pYO8b
	 FG594qEb9uI4u1lA9GfirSHlv4hfEq1s17qM7C2OREA0VSKqc3PkgzrqKS2RZ6d5Yjy8I
	 BBnvyHUdn2mDEUCDQm6xdAORAAeUDxg9hS9yKab5QS9zU1SaDMjbyDi1jrkFmgpM8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
	b=TlMomkZOjW4jRd0H0WmXb7l5sXAZYHIYkpcxioRsFh1wDT+vEZX2NiVe1o7f+JCpldDX
	 mECv0EimyDTyGYil16bAYEYcmUB3OYrERqaXTVXgGjKqWmSH3mxaMFtPMGmNZ1Ju6t+qM
	 /tnIs5EY+ZW7Txs9PD+TlRLD3no8Vl3pAJ9wn+go00kJrlUf+YQKBlGLMRX67pVeFRLlv
	 kAa5d17jqI5sqh09fQ3ejRlNP8jkIyf2w5MXThTbEOMespmDSqc4FkSqMHoOkEXSOvM82
	 im3+aPRgutSrjss6dc9pkSggej6WJQixb1NY/b4LhVAJlABN4TlQzrhufGThCN/WeEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g5JpVkW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD0A606A683
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 18:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD0A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g5JpVkW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso37388425e9.3
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 10:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829897; x=1799434697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
        b=0g5JpVkWbURveZkkMIYox+gNctHIJ+AlyoNTFOr4Aa8nemSmKUd1oMazymstpQUIvO
         rPaM+0hWrlt5ynrg+AElJZfFNQhO+JMXRgzm/PvC7y/MZdEwmDTjVlBMu33doyvyi9gU
         Vaw0nK3j1lk5NzRGb4ToedqD3fbM1KtS7dW0LVvPiC4gV+6DKlEpH1Zww5Z2qCMrTpbf
         MHHIi9gFmkuNSHfV6VtkH8M5cwfIVnsc9xjRdR5A1m6wfLVBMJyOl0h0U7uscdix1QzX
         /7uHmo/BAZij4E2JomXC3RiXoUpKPCWFoQGHWC6FBKgvuXQOo82b/fK+3VHgqwrMnHQz
         XPOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829897; x=1799434697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
        b=0JMxUzG8UE6TLjyHlvYcGOZCNXK7Fqs9DAaW6nQ9muUYVC3zSucyuOzZUHqQ5SWbwe
         MvC6V5+WQmLJD6V2qxWLJzLydOFYr++pEbQA+2j36caldQPVDhKpFbbPoTBLT/7NzUWB
         GbcKF88cBTnFIFwMpXrCywOOjRvS/V403stAYg+9SrXfHj16oR4psQsYDYadXoacyYAA
         eAnuVve4wThM1YYrUbA95B3itdDbVOwhyyL95Fmj0yop/vYXNmYGnS2EoZEAeIvPTBoa
         /UeBfkRanlLH6g+gvThhrZWlVs+t4RJ6Oc+1ZthGJrKML0dfmKNW6iEVAcG2uvXWFWj8
         C1Qg==
X-Forwarded-Encrypted: i=1; AL+hErGuqgdzvbm3xwFgxCpT7qI4radJyvOJDX3wJlfx4z9WCX/muNXbhJKFJa6qwUasemOB0/HVln5IZtnZog==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAJTgCfgCBsQrXniFvQG1r89BmDo5UISY2gObXshcT+rB6t9sP
	CFBitxT/YD37hhxb5rsA8MlZtUHvEBwDXNrzt2fiMsuz/Uba7gp7hlFC
X-Gm-Gg: AZFdTZczljf6uTbrosNJbkzs8oZG+rhT8w5pDb8+B6QVWhIHm80h2KY/Ee/4KfT7JA+
	eLT7AJx7mTubUhf4KWmGqK1NJmfyFCXAF4VFlygPWHaqgZUDpYiRMAgsOMdZ2aFZXq2/MV6pYeM
	tENPMj43wj1K3roik0VefTqWd5NisohZQz28dHi44UMkP732EYsfeIq+aZW50OFKhJiuJYOd1/W
	WI7I6KXNGstPmXa/qG9fhCig8KK3DEFzcAUdLrEaOWgZOUo4pSkfAL9jps+ktjOhVEmsmPuYELs
	IPWcncPY+8D6cEEgR1niCV+0FvFRjwn9Z2rOTtIwq/8ovYsLGucmKywBJMomXcgz30C+CVRSw5o
	o9ceCTPnUYY8iy3F+x8FAeWydAkHcndJ/1KwaEa4fxM8OeNv0WUJ6SYgVbWUJTQfPy54U2OvP7y
	3P3NorTvHGtwkWGkfjTStQ+IWjGQ/9A3AbR7bLzBU0awuoEUUuujc0pO1BkZi/XBbnTmo7cUObn
	YT61wQiRWe8wFnPOAOp5QN/Zrumo+XAuvB9aGCdyifv1buoiTEhhpNeus1swFTTNoLPgXiqOP2p
	TXO2XLa1UJABPbQOZ4i345AVO1ij+yP+mZmpWR4YF5hRcy5ZDD5SG18ftcRi1WoB4t6B5AdXSw5
	zT/zX6UqBOWVAdj/A6tN7LoLMzz3WO5ZwjPV9LMRoStPz4g3LEZSzomgFnkRrOzArXrpH84etAp
	O8e0l3TmnrgapZDpJvsO5eWEQLCqffev0p2GyUkMZ0NJfV4XY142jCYP4brXO6t1ceNHaVYoW9W
	1BULUa9fKfxfa1t0/pmCwN6z7LOVw==
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr471556995e9.35.1798829896979;
        Fri, 01 Jan 2027 10:58:16 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:16 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 3/3] staging: fbtft: small style and delay cleanups
Date: Fri,  1 Jan 2027 19:57:02 +0100
Message-ID: <20270101185705.34878-1-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series contains three small cleanups in drivers/staging/fbtft/
found with scripts/checkpatch.pl --strict:

- Fix continuation-line alignment in fb_tinylcd.c.
- Replace busy-wait udelay() calls with usleep_range() in process
  context in fb_ra8875.c and fb_upd161704.c.

Note: These patches passed checkpatch.pl --strict.

Aditya Dhruva Bhaskara (3):
  staging: fbtft: fb_tinylcd: fix alignment in init_display()
  staging: fbtft: fb_ra8875: use usleep_range() instead of udelay()
  staging: fbtft: fb_upd161704: use usleep_range() instead of udelay()

 drivers/staging/fbtft/fb_ra8875.c    |  4 ++--
 drivers/staging/fbtft/fb_tinylcd.c   |  2 +-
 drivers/staging/fbtft/fb_upd161704.c | 18 +++++++++---------
 3 files changed, 12 insertions(+), 12 deletions(-)

-- 
2.54.0 (Apple Git-157)

