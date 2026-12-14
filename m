Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=I0+E+yIY+VKkdVRKYiQGkH2kUbnmllXgQyCefUYa9J74pn41+2PfWn8YL0PD74FNAzTM
	 RLQBqyWBmYcp7sb86the6JqDb5mh9REzdfEgjYUyNgH8Q3302u/SDJwpqQDkr/dLmQmTW
	 ptZXrbAdL1JAPwEHkq/tkl3wvUx8lGescHKAEXNT8Dr/v4YCGMgb399b4lUu9VspR6K1w
	 dFkW8EU7r3seAtQgyTfYbVI24b/w1XQAk+39dS2sCIyYhygyfYYUwhZfwwn2w0NI1KG05
	 QLxXh+hwcPt5QbZ7tFfq9n4JawbZiMF7gIqcRO9mFWvP0ZKVf6b0qZtwfaUN1kZqDgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IjWOPvPGV3GSVw1jN52Y13IFbxPG4YWRcvE22ioUa1Y=;
	b=DGhD7RbGEi2MrRO1vKQ0QgecrSLkvJLCzHuLjzkXLdSZosZ12Oq3Jw2fVUOKiT8li3+N
	 BIyGCvq1fd8wP5DgnxVCteaFvSeoM8xpDtOFTVMt5x8jV68xd6stzAZ+LcEfY8hFr8hiX
	 QEiLYDYD8ruP55/HjLWr2ikwktXDIcLaF7ceqmD5mQ3Uswes+eb2VL5pTmcC2+uDYNshe
	 2fDkPhGHXwtRTfjYvrZ4nAwAv35Z+TdcHxhn+7D9yAtSNDuXh/l/nyylP2dD3QJP00Z2e
	 lpEt3WQ/gsmcpwjEa8THq2DJuQcN8LEys8qFEF75TmfAvqfxdlx+T8gfBOK8HhEhkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhHqTZ0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A5160A261C;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhHqTZ0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B431F01566;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=IjWOPvPGV3GSVw1jN52Y13IFbxPG4YWRcvE22ioUa1Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dhHqTZ0GXIvpcUJvrhSIQrxr9lsAoZD9IwsA+/9d2d3fNw3CAFsT758Px92Y+hcLL
	 sEEBO2TKXlAUYDb/vU7Wv6ltRxsPIwrMjwKKlhZ17dsmvK9eig//0lCkjZkd1+sr/Z
	 73414ON4DexaH9CVhUW0EGe236Xc+h7YEm0TTtMXS95jf24kXftdoZT1ks75BLc8xs
	 tM1OTkL4qB9kUZMrBNHSjWc75QnBKqFpI03xjGcPSJ0c+wpbm1mOciLTzaDDIOOHfT
	 fO06rkDZTWFUwxOq396Lre4cGVyD09mwmIkN2Vm9lzO4Uod+gDINeI9kZE6pvHYi93
	 4moqnqpp6hCpQ==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Alexey Charkov <alchark@gmail.com>, Thomas Fourier <fourier.thomas@gmail.com>, 
	stable@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	Helge Deller <deller@gmx.de>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the
 IRQ
Message-ID: <20261214-bold-flawless-ibis-29dbcb@quoll>
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:28:56 +0800, Yuanfu Xie wrote:
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next == NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
> 
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
> 
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
> 
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




