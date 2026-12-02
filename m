Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228167;
	b=Yp/BNFWjz2Uu8+nzF87m4Iy2XDfHEjGkqdXvF+c81RzarXxVZmAA0enqMjic8Zh9Rf6o
	 JMBBOrEwq6ONUftB+YWrMmlSdA+6LftYQum0F3WhhW6Vhkj+WlW45bHbrUk9hJ18jZVdf
	 hd5b89aH7zZhK3rW0V0biXtJtqNx/FTSkjzO67Z/v3tK5pV/XzGDqs1AhFTCM0ge9Q+cV
	 04q47KvOzIc0TmLKEZ33mna07I2x62NvHvEIt/ah8GPLN04FARS+jNOdd+/s9aRUqAiqX
	 oggWAtiimVvpGQBWWCPtcfiwMTCZpkz73HFYaSoAZUJOlNzC3gvifmjNf5HmschIyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FWmrlxSjayGACOO9yPoGnjJusxqmP/9lvCfyKGkXUI4=;
	b=azCEjxCHbBJLIFWBrmPUZD27ihNeR5+lpRh4D++gAoDQOdw5X5muBFKd4A2pzLZKehs2
	 2Pls8nJiBkLJnf8Xkp+0tZDJJ2ic3wjAIwWCRb8BdFYdDjHA9NzBJpWenQynAMwiwNRXO
	 s29l1XQKvUEWETFHUIWMPFJmxPZPaXJoLos5jzBKcSQTByPsdDwkm0mi+nvSXpaiudOBg
	 e8NGfl2WRRNJSlsDga9TYIkTtTOBAd77BbppYd9oiXdUWfEodOTq4AM8JT3xIzD47uXO/
	 6FzH1x8WOOyMajE66pynW2jwUsQTvEUtEULObNlV5dDx6TJL4NB5KH7nBI6XknCdPyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X6Wf7wdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C57E606A31A;
	Wed,  2 Dec 2026 16:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X6Wf7wdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7E11F00932;
	Wed,  2 Dec 2026 16:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796228166;
	bh=FWmrlxSjayGACOO9yPoGnjJusxqmP/9lvCfyKGkXUI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X6Wf7wdhkqujt2LcRWEyJru7drv36gCYNmbxqj0jHJiQ07lKNske8hFYQht3HHqR+
	 l4/dTQzatNE6/xD373UJYfyMR4ILR9ELKQsLIi6ubak31efN4S+9PbITV84gdojKRd
	 9LN7GEm620gJZ/ey7jEkA4Dtpz4h/+l20M95GiAk=
Date: Wed, 2 Dec 2026 16:41:31 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>, sudip.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <2026120205-visa-storeroom-eb7e@gregkh>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain>
 <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
 <axA5HMGKTQ-xIi7z@stanley.mountain>
 <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>

On Wed, Dec 02, 2026 at 09:05:58PM +0530, Himanshu Bakshi wrote:
> Hi Dan,
> 
> 
> On Wed, Dec 2, 2026 at 8:58 PM Dan Carpenter <error27@gmail.com> wrote:
> > Great.  Have you tested this on real hardware?
> 
> No, I have not tested this on real hardware since I lack it. It is
> compile tested only.
> And the patch doesn't get flagged by checkpatch. Real hardware testing
> is pending for this patch.

Please do not add new features to a driver when you have no actual
hardware to test it on.  That way lies madness...

sorry,

greg k-h
