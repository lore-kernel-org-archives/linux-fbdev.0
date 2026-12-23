Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068449;
	b=xI4xFvEX0a0wwnJ9aGix/Lefcj9T8N1QtrLmiC1UavOmqXJT1M+18wcsIcCgAygj1IOr
	 FSiCqzuOwQuRrfPnG095jI06O2Qdcy/Ge9vS5Bw3TozjGvjm3PX7AMGOy7hZLhxO/Yxfd
	 1xXTwLFdLXHo5HMn/o3MFISOFz0fwgSIZonOgRLmDZw+4TKC9889Ot0k6ksElWoFxxl8/
	 HkdEFvpRBR+Yzx19xHsTOQwF4daIZw1aEWF2E5JXsMQ1HhLsLAhND6dzs4zmykf3+aPvb
	 uaw44g7XHPyD6MaeIMvPFPq/DCHeIycfuF3NePsuPjSs8IdwVpdB03KwpAf9JnUolZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068449;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+lShuePGgPrHSS6927UIYD+syF2+Rio8CP/347M/jbk=;
	b=e9NEMF/StttjIdsxIq/BJhVCkZmvaoGQF8kudn6qyZMM9kiAcIZQlEq/JJKUVk3UTUMR
	 NFc/DZ+cLTlZOjf8XwIEKQ9cGEr5YlQ6MVgYW4wH5rveGhYDyP0m5vXc4GzZHV94Wk+Oj
	 ScMdoJrKKlk6MyP15bISwgA5vvLTw8304HKN8ToZANGJHzwCbB1S1P1fVYdpNyTFfs1eQ
	 rgFsh/iC5m1g1Ngg0HHYZMKayp25x9nqsLvaQx9jO1LxGYlG+0nIW+DXaRadx1H8njJs0
	 6aTpJC8DYrkPxUaMnhshuHir7m/JCohusRVrKCjpsZ0c07cxX8AFOnaYieCaJv7AlmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKrlyaml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920DF606A333;
	Wed, 23 Dec 2026 23:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKrlyaml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE1C1F000DA;
	Wed, 23 Dec 2026 23:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068449;
	bh=+lShuePGgPrHSS6927UIYD+syF2+Rio8CP/347M/jbk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=NKrlyamlqBoy9DN2Trh0x4dsfKjA5O1AZaj9rk0U8lHrhv9Z7fkMfyIEW6+bRfZOB
	 855MbYdZsHpnPrDH5hVz1LiqE569UJ0+b97agA0olPwpekUK71eRoqKyXo2u/4bo+b
	 uKMDyrF6w5fKcFtQZUhuxU9UX6CRyIJUUk/8WNq7a2n+D1RhfHtvzab5wmRmJXZTDU
	 Y4ZP+Yg3mzdkd8vMhrpDPt1PiOx2zKw8aqq+TVX5ewzbbJcypIjZWsn2qf73fkOv+Q
	 LWbZGZo/w+tXjEyn4n6Py6r/LbUMepjiiEj5poMisGIhE5IHUDuABnoBmSJVTPt8jH
	 Vq9YUOESr5lOQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B073808236;
	Wed, 23 Dec 2026 23:27:29 +0000 (UTC)
Subject: Re: [GIT PULL] fbdev fixes and updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <aysHGtBaLsmqHQla@carbonx1>
References: <aysHGtBaLsmqHQla@carbonx1>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aysHGtBaLsmqHQla@carbonx1>
X-PR-Tracked-Remote: http://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git tags/fbdev-for-7.5-rc1
X-PR-Tracked-Commit-Id: 69975cbda1533d0f89e9cfae56fa35e96fcf85e5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c45b73cd9ffad7f15712c9bc735a967c8f14e7b8
Message-Id: <179806844770.2030591.6711163998244410373.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:27:27 +0000
To: Helge Deller <deller@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 00:26:18 +0100:

> http://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git tags/fbdev-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c45b73cd9ffad7f15712c9bc735a967c8f14e7b8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
