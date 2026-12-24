Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105985;
	b=gyf3CXTID/qbfxg9mX3BofDDcXtb/WtG9WzupT7ZJXgWpes3rFt5DCm1qtJ07Z6cuT18
	 0OkphErEVGVCen0M0lJG/6vfuk0Fl0T17/vF+tmlr2hQX+t/8y8D5Wzb6x6DlhDO+nptS
	 UyIps8zxrF/DOrSP+fS70J0SLJTkqhtWOnGSHZ+qlERVU7cS9XMHWAytpgzypYUwez/8U
	 zB5XX9k3v1fXCtkJWgRz+SNbKU2V8iKT6MZ0kD6MB9dCWGuqD6fjns9XeyWl41vQ7mpyi
	 LfiAUTwG5I191oDYRtNntmviEXXaSDBWQTngS0dgihGv54WiGr7CzYgSjX/xDc1/HWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pucrjNaU8RbiUrRO3ATObBTNTQ/jYIW+0U4ddwg9Sfs=;
	b=3gFb0Ry9u/6z6ahMpDKgvTA4USLlDXtMRuc+aKRPOFTEmC4z3fgoVQVoxJsE+XrXgzjb
	 kHYzSxdJOX/fVVy4dCSlFwPHAOFXaLnBhDrm61MpGQ+gKgQuUcT3+9RuJQsn+plmjbsYT
	 9ymIOEbHs5Ln8oZNGTwV7nbpDpwJDIsYwrBmSphLlCrOERwWzAUSzJq/bJYyO2MQCXO32
	 CWm30cSGNzpuqiSTHcKIMtQDIhrahxGH9NlFTUHqe7HqP3RxvXdzYxyvxCCvq0BcSn1zV
	 VM68qbUSIp65tvlbq+3Iq22cGB4aqZd3E3NjvSMCUsj7vx25PHiJlujvzSCPLWZDuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wZz/bQgj";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2618D606A31F
	for <linux-fbdev@vger.kernel.org>; Thu, 24 Dec 2026 09:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2618D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZz/bQgj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so21071495e9.0
        for <linux-fbdev@vger.kernel.org>; Thu, 24 Dec 2026 01:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105983; x=1798710783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pucrjNaU8RbiUrRO3ATObBTNTQ/jYIW+0U4ddwg9Sfs=;
        b=wZz/bQgjR2XojqZzCWWTRWVzPCRl9jU/27RpVE9Xji8z/5GWkT5jCJeEPKAWoG8cTR
         Tjzkp3bgmAkqhBHX1DOrt19jhhYFSrN4AKLKFfxrMyCu7jWAqNtQE9IaxkocgdaMucfD
         eHaQFl9DWlXwsqzehY/OkxVqfvOZIu5wLi5FL0jz1hxAmu+uWQu2+arYLk9nZt8zjaCX
         eNJNK7f+UswrArJPloVzTMC9W2PPlQrS0PjCQ90Wgo7njo2eVuTeZcQlZHPa8cSVZWJn
         E8e9Wtdoj0ZnbDi+jpxvzUbse0xnqqH+GyM9HnQxEiixVzcnKopl9qm+5wnWwW9n+D3f
         a36w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105983; x=1798710783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pucrjNaU8RbiUrRO3ATObBTNTQ/jYIW+0U4ddwg9Sfs=;
        b=f6k5AlVyddnHzmpuIa/3gCDCiZrJ2BfPikYdyzJrODIOUYI246lvX/hcs/oG1o6N0A
         s81PxsTzdRWCypTH4ouxmNTKmdyi2HzYI2AbPyytvSCF/R3p+/zekmwlenyN9ZCjDQqH
         5GkgyvsMxiPLceu6yT+pvTjSZNueonnr428MlAd9I81CnL+2l5oVM8giEcLFZu6IFJ6C
         oqtBs97kqMXN6XD1vcyBwvtZgU3llUL9hmod9xnL8NOFWg98enwZHKWGjkFibVo++OYZ
         N9KmoY8rFYkHILHTlmCo7Rv+GsUIyEyVXLeuzP0WNMxQdnrwZ7lqYcUEK9D7wm5xBuVV
         7n1w==
X-Gm-Message-State: AB4q+uETlQE8WQ4457AHlxJGuMOw6LLWxVa7Li8inB0Q3+cemY8kz3nJ
	znNZ63okFbR5jK9iSAI2kw8x0t1xM2pDsf3aoiQeTaVERTUsTitHgvM1
X-Gm-Gg: AZFdTZe5jHfsY3PQo6UWsYZ+uT2hiaTi6taNkVIgozmjxGbQ2Rqgjl2PI54CuSCyKad
	VRyt0xFKhcGR1x1pzCNXP1M/p5c1SmE/+nHv0a91pCvrO7tyEF/pOUo9rcH2nXD0v2UE5F00oz6
	/wZ86BrbTb3Gjr/5KoduDvg/xZ55R4xLoDsrVDOvERM74eLV+gmMAZJeryaJ0xQJw41IJY88Bl4
	0otniZ6iQx/4SMvBT3BRMe297AG+lP8z01Tr21M0ILuVH6QXVsfnMR0cwTviE4mtR2EwoXw47XZ
	BCdkptWbBu9/H+AEUKTiaE6M6STcjrZ1ie3SMKVYTc/HRIU+DO7rrTRHHXmGMvfcRobirwNfQNt
	QJpdtUIwbc8pMEAeEK5E5ul8C9psbigKs9sk4Njl/K1KhjFQKgZzAAOuPaFc+8YgPtlI1gduHY5
	1+lg946sgu/9F2rvz5QrcouKmqr09VU/9BzVWzSfTP7MQWAsNH0ch1YPYSwJQa0sdOYUYKALt07
	Wi/Sm9rvAr121ga+/gPaGiFod8/OY7EfYGcv+ggh2DUhkCGolySIUVXgOkbEh7P8rOx/0uRv+Ya
	aMbcqczlwoMzZhLkTD/MwGP1MAztkWcoQvn4t76SNUszsiyvx/KweYq/EmSKSngdQuQtN0sdeYL
	YDq7O6rBezKaFVeGpRfYkl20ZcDSafk91vEroAC4RJBSXrFzlC0BnAQg1EVQrblrA/L/w+twd7y
	3i4eRfdh8yhVVroykSMUDW7Amy6qaj/R50DMvwTc439aizZZrX5bjDOiXI
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr147867425e9.10.1798105983196;
        Thu, 24 Dec 2026 01:53:03 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:504f:7956:cdd4:6052:e04e:2b96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm38020291f8f.20.2026.12.24.01.52.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 01:53:02 -0800 (PST)
From: Petr Nemecek <petr.nemec11111@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Petr Nemecek <petr.nemec11111@gmail.com>
Subject: [PATCH] staging: sm750fb: simplify sm750_set_current_gate()
Date: Thu, 24 Dec 2026 10:52:39 +0100
Message-ID: <20261224095239.46766-1-petr.nemec11111@gmail.com>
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

Both branches call poke32() with the same value and differ only in
the register. Use a conditional operator to select the register and
remove the duplicated call.

No functional change intended.

Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
---
 drivers/staging/sm750fb/ddk750_power.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_power.c b/drivers/staging/sm750fb/ddk750_power.c
index cd63f43283f7..01ac0ae5fe82 100644
--- a/drivers/staging/sm750fb/ddk750_power.c
+++ b/drivers/staging/sm750fb/ddk750_power.c
@@ -74,10 +74,7 @@ void sm750_set_power_mode(unsigned int mode)
 
 void sm750_set_current_gate(unsigned int gate)
 {
-	if (get_power_mode() == POWER_MODE_CTRL_MODE_MODE1)
-		poke32(MODE1_GATE, gate);
-	else
-		poke32(MODE0_GATE, gate);
+	poke32(get_power_mode() == POWER_MODE_CTRL_MODE_MODE1 ? MODE1_GATE : MODE0_GATE, gate);
 }
 
 /*
-- 
2.56.1

