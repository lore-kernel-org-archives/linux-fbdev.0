Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686445;
	b=VBNTZlJOoJRsG5Dq1zx7fa8aUfQeX8B9ESZ5VdjnDpbpDZMSdMtdSZmU6r1BCpkJeHIZ
	 kjcSgsXeQjzDFGWz/1C/dNLPww51xUt7fO3iJlEvOOjQcARn8sCyrwa9gXisvmuMuVz7r
	 MHBlxm1L8mfEbWkLClmbvVPxqew0C/btGBCRhhyL9L6YTg8eRccdy1qOxFZ2wr5XdP27+
	 LFUCNFF+TNXZ4IAFLbvVgCflR+AmgZl/UgIlwYq9wc0ti2To0jRIlKaaJKZdAskV5EuyM
	 p2N7Xff+u+rQq5B8+ZeB+xxZmRYV4iA03XDa/ICs0cMB9YTeOm9WQB8T4R4ULbRnAJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
	b=vO4MUyi2l9n2EZugwPPCG2b1TC9spfLRwb9KpXC2np3F3kh3jnWB0zsX7cjpL8OWv6hj
	 kcJECNCtjj2RWuLinNECoDo/Ba+IY5KySrorT8Pn2q+aZ3jEOXVWqTz2feXpS+xYNQF0s
	 2T5iG4JnNvRCb0/EaSV+Luo5wq3uSmNyrqAzVnXQ+j33B4d8qwvBn8tl06+izN42IWa/1
	 6h7unYJ4yCsuoh75wV/0d2Ti5PWXMMK/SEclKzFJYgfqiywANLfznTNZIgycYK5Yo5oCy
	 k8fWo+XV8nGE7BFOgNd/zl7pAxQqsIEgjsoMhygLLm9f65t7uApx+cX7rQ+DLcYDK8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Buotd/61";
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79FB606A33F
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79FB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buotd/61
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef831928so1501209a12.0
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686444; x=1798291244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=Buotd/61HnQHzl8NyFyBWIS9zc01gwnTTvMvQIBh7wjlibZIn4/leEelBI4F4zawIQ
         7RTFtr8GMJbLPHt3LiFPiX8I4nQhfQi3By3hB2LRU+ajOLmrTFo8xU315qtNN5ngWlSF
         wHhOFgkWiP330o+Y5od5ASTcl4JK1Fn4tAPuSqJGNeBYwAbdGGZZY0THC4IyhzDFHybY
         qM3wVYPa0+kBdgQ47sQjYyliMtsFUSW+ByJFpmaTJSGNNAvhwQt9AFFacXMsMdeIEnPu
         1VoLu8DwP45Wvu16LiDF7xrOvKWAUNtJEZLbRHVLvPznpCR8UJRnhxsnwDOZv/0CygYC
         aqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686444; x=1798291244;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=X2mUiDyQi0mESmncw3MW+UHUpihnv/xQL6GNJYMZkofRVzToXA9rRHolk5GBBY6ziN
         4sMOEDwsr1uaXRVlrqzlXGjCFcs0+r6kNpwsIPa/Qdjytq4mCinkNDh4DfIBcPBBIjet
         mFeZrtGVX2kbdZOl70iF+JK103RFhPeqYrK6DVFto0heU3djO1zpbajrLG3Mq9AnbJqj
         dKQ7aO6tdFWvrq2WNDoPM4Cvmhu2FKtb86KaM4V7e76MO3kVe7Gej4CBoyzEggMS4WP3
         1HhZyK97xtZtnt6AF0PSlC4RRfcaF0UfGmpvPjj42Pg5w/CBiy0WLv36Hd3XDdZXVjIm
         FHcg==
X-Forwarded-Encrypted: i=1; AL+hErFvNa1oQs/YpBuTy13SLcdB0WXpuyz6nR9XaKRcm8dSj8lqC6Y31gb9A2Ad1wlGwgNgZZ7L5UQt6AHXvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ62LEhbRqVUOfePyrUs4D1VLpy+knB4CQDO2SRKMSqJo/EFQK
	Y1wH1LbMo2mS1ZJhNSDSoJMgmrkmBzxQ8bifmAGe4CG9H4c3aCSBUHgY
X-Gm-Gg: AZFdTZeoRa5XtYAvHb6GOb3xsMmR9cY4q/89DpWA2d6S5YBJG4zJHdt7DGHubcfWvgG
	mU969TugQqQjWX7X0PQ59gSXqegYXWBeCh0lrz4dHA68nvnKLCy4oSLOD2yw224/Ejw2sXavw1A
	u9dwF2+ufMi+O24jGwcBKFh99x1wirIGxprjSa51PyoWqFMpEZUSMwUFMHYGmGEQNj+MHqvTT/E
	em45SSd036a3/9qA/iCdfYevl6i4v7O/D/7lKGweFeY7QuvTzBW5Y05R9yL4pndVkskdcFBrvwz
	5GrF2/LBLxKlRLBO8ELA84NME2hBHuCk+mBUagLN6Px2n41zELdubcxPGnR7QoVeye2kGdBtqGw
	mJO/YeRxB5WLowNt8kKnMgAcufR4ueKW3smj8CkGJq/z+ET9zxT3hf5FGYhCr5X+hSRfpp0sGNv
	M4QvJCn/F+auMMbwcScSwKvfoUj5owt5cOA1GZOYSzgbzfeXrtSVX0S9/1NfeXqsn6ca6w8m/Us
	sjUrFzuExIQa4MjhmmjqTm+5CPIkx5D3IS+sXBbwx7dyZrLbauaheypKpf1niXBUndEqKcSoHYf
	TsN5J8KmWTKkQbQ3UD8hiNOB6LDr5JOLObYJLwLTqziEyU8SmprHTQPp/ms=
X-Received: by 2002:a05:6a21:ed0d:b0:42a:36fe:7377 with SMTP id adf61e73a8af0-42cd19959c9mr1524007637.27.1797686443941;
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm1540019a12.22.2026.12.19.05.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
From: l1za0.sec@gmail.com
To: deller@gmx.de
Cc: zenghongling@kylinos.cn,
	kees@kernel.org,
	linux-omap@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: omapfb: account each mmap only once
Date: Sat, 19 Dec 2026 21:20:35 +0800
Message-Id: <20261219132035.2168821-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The region is already pinned before vm_iomap_memory(). The second
increment on success is never balanced by VMA close, leaving the region
permanently busy. Remove the duplicate increment.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
--- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
+++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
@@ -1119,9 +1119,6 @@
 	if (r)
 		goto error;
 
-	/* vm_ops.open won't be called for mmap itself. */
-	atomic_inc(&rg->map_count);
-
 	omapfb_put_mem_region(rg);
 
 	return 0;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
