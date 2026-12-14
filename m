Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=ORV34XYL0wppsnnAHyTzGXueMIMEgChxfIHHUAG3St8YodjL+xfOihW15wDK4S+S0VSB
	 lricGA1aU6cNpGWSEVvzMOIZCn0xjsen+gTJucnR7n3pp9eluKGVgLFhVkyLVURLlSeKQ
	 fNDeDgNzmd/oEnmF7azaFfacNBkr/wMRYg8Ls92jyqkwc9fuLqSrDzVfR1n3MGcZGmgz/
	 l8yTq0JZ/FXPf2BgVCh/q/iFVmngPJMv7ef5kJqN2grUOcTtCKZMgdCw8jR37L1fSXhoB
	 KgEU4UUZpv2uLU/QnG4bYo8hz2j+dYL0CAKR42WCQ1bV7c4K+v6N0F8m9q3Tu0I7j3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zINehFRTrpN9K0tKj+gNcb5LCBWCwUgLo3AhBrRp3z0=;
	b=IZitg/XkcxsJd+WbV2PKpOWcb96zCj5h6CaLRDmW/MxhH83/XsQFXwcr3tq6C0xznTdz
	 eFvLUxjxYT69T15bzVDRjeTdQBchJBhoaqXse7hBnUPdURhJn5Q8Tpz3KlDgF9Lfkax2O
	 KA3x0Ljeqv0GOY0MOjI+G1OCt6dkFoP7snAUhVx7S3uGEaHPjkv2T6wpNeWOWMy8V557z
	 mPrKLo61D2GLoD0k+lXuwVMDkXP+CdbH7qfqwkxAktUYO8d/D58Mis2Scfwhjnl8LxLjj
	 ++sB9gnRMLVUI2cNbqYFr+W/i/eO9lQbQJQ70WGjsHfUk+7jgJG1FnVg+spCE3unU3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd7oQLbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD95E607407D;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zd7oQLbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D671F02809;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239285;
	bh=zINehFRTrpN9K0tKj+gNcb5LCBWCwUgLo3AhBrRp3z0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zd7oQLbdH55+3cPfLjwDvLoZMsrJeejsDr48yKifyUhpK3pfSevnPpB0ScrSIXytd
	 HEU55DG+f5SnCumiqeWFebE7eZrVlGQakbeK0GqXapzDcSwaLRYOCoprViWZH4LVg+
	 XTKrTrkXdkPO5oUA1rzB/j15+wFF0oJgJrYefKT1j6KCQv7dDcCZCh6hVSegECR8+Z
	 0ivuw7jhpodXggbjb6bF0TiM3x+RAdWTZYjCI+9JeauYYw2Ym1Nqyw2cP/iLkF9bXa
	 jw9OQc2aTgUwuH6wo03F+tqi/qyjyJkFnsoQZ4q9UNn6vdB1KSdYkihgRZQjKSrwZ3
	 4Hvc8MMje1+iQ==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Helge Deller <deller@gmx.de>, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, Jingoo Han <jingoohan1@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] fbdev: s3c-fb: initialize the vsync waitqueue before
 requesting the IRQ
Message-ID: <20261214-mottled-influential-gorilla-dec4ca@quoll>
References: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 17:18:03 +0800, Yuanfu Xie wrote:
> s3c_fb_probe() requests the frame interrupt and only later, from
> s3c_fb_probe_win(), initializes sfb->vsync_info.wait.  sfb is
> kzalloc'ed, so a VSYNC interrupt that arrives between
> devm_request_irq() and the first s3c_fb_probe_win() reaches
> s3c_fb_irq() with an all-zero waitqueue and wake_up_interruptible()
> walks a zeroed list head in __wake_up_common.
> 
> A display controller left running by the bootloader splash or a warm
> reboot makes the interrupt pending when the IRQ is enabled.
> 
> Move init_waitqueue_head() to s3c_fb_probe() before the request and
> drop the copy in s3c_fb_probe_win(); the waitqueue is per device, not
> per window.
> 
> The crash seen when a pending interrupt is delivered during the window:
> 
>  BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>  Read of size 8 at addr 0000000000000000 by task swapper/1/0
>  Call Trace:
>   <IRQ>
>   __wake_up_common+0x62/0x110
>   __wake_up+0x36/0x60
>   s3c_fb_irq+0xbe/0xd0 [s3c_fb]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>   </IRQ>
> 
> Fixes: efdc846d2f71 ("s3c-fb: add wait for VSYNC ioctl")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/video/fbdev/s3c-fb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> Tested on Linux 7.3.0 (x86_64, KASAN + LOCKDEP).  That kernel is
> built with CONFIG_FB=n, so the run also loads a small module that
> provides the fbdev core symbols used by the driver; the driver itself
> is unmodified.  A platform stub with one window and a virtual VSYNC
> IRQ plus kprobe_widen on devm_request_threaded_irq was used.  Before
> the patch three runs reported "trying to register non-static key" and
> then KASAN null-ptr-deref in __wake_up_common (stack s3c_fb_irq);
> with the patch the same run delivered 143 interrupts in the window and
> the probe registered window 0 with no splat.  Compile-tested before
> and after with W=1 and default options, no new warnings; checkpatch
> --strict clean.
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




