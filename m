Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015412;
	b=bwcohaJ1l36S13srHFk2ghNCA+sta8cxqcS8O7Lj9mUitJO4SdLX67wrG+eYB9O46Kao
	 ZCiOX22OIk5V+PaloHK3AnBZGiRxZAxzJbBtulZwkHo8XXFdM8GbOcsz4FBhAy2kHe00D
	 MdH2DH2PwipvkBsDqkjCKjOKaoo8P27k8RWvHCgT4CFaHJktS9/bBOHJuM5wGqre+/E6n
	 apj5i8oWPG1n2kNXNUKCCiedLKGCytwPxhIFcWm+J8DE1wwnbQAUNJr0WNTMqPLfIb6lz
	 jsDvF0Ff0qc5UhxSHDJaJyM+pGAnKwoPolD0J74+wd9geS6LUtww8YGXix4xbQf2ZnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SY4i6s01+avk3KAf3rc0S5aSMJ3aW1JWXbB2Oi8Ptpg=;
	b=up9UxxL0ElDyMnqiJmgCZ0m+rykH2qnUd1TnqDEaYu/i+bmyhqodYH9m+OXe26i1B+Pg
	 QLicXYbLjdcyUogi8EyIfrn2eFNM+g5db3HLaJnOV4UjDXW4qPj8VLuB6t3pSwSvjOTaq
	 7sLs+muAbfUZjJBhT83z2gfvrirLwaABjRpKUNk3yE38ZMnOv8aEbMuCosXieEhrxGryH
	 Q536eL6Vs8QzfMYfJ+qiXKKFG4h+fJodxzCnHln/xWkci6QLWjU27G7Ju8mo2nQ0PrN7M
	 vLgQwIXEwxu/3u6qqT+Ur3YFdIsMj8HCzsFmwP7MGrIHt0/3ni0fIrFzS1Gu7h6rD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwFKSCkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03FE606A68C;
	Fri, 11 Dec 2026 18:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwFKSCkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8951F01579;
	Fri, 11 Dec 2026 18:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015412;
	bh=SY4i6s01+avk3KAf3rc0S5aSMJ3aW1JWXbB2Oi8Ptpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XwFKSCkL/b+SqGi5Aj6y0OLkizERJ2ucucU/EARIIJHH8PY9Ulp01VYQ40jP+ubPf
	 NTtUpEDggaKlOqMBUpiPTH+43VOhr1TJtgAZ7rD+UWQI/AH1cqvh042Lx56tlpvlUJ
	 TZFXmIsuQcwFRS71zs1PvT21s0Kw5A8pOoJVr9WE4pAvh9dwhipEMpiePS+lyJoFSG
	 2mi1RCA8bF/Cq0lOOgCVnhMbyXvUgkL5ohfThXKALLdjtwJf+QLnPJb9CCKb6BUOCW
	 NKHAUEz0cu5p2gAUBOxDDh8XF48CtGNITxZUUvqmoSjwr/a9/zJQUAjK8s/wduK1AR
	 zRaXu/6R+HFHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Melbin K Mathew <mlbnkm1@gmail.com>,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y 0/3] fbdev mode sysfs fixes for 6.12.y
Date: Fri, 11 Dec 2026 13:56:23 -0500
Message-ID: <2026-12-11-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
References: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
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

> Three fbdev fixes for CVE-2026-80580 and CVE-2026-80579, in upstream
> order.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
