Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541581;
	b=qOhE7U+JNJSCeLy7+BlIMD2wwsE96FIyA1BGcK8ZIbua+Iee6IOzegRrQDb8zSZqetfq
	 7cKbELhMKR8Z2bOl8e7QyYlujTqH+Bk9rL7gIbQuHymeL1u+Fsg2u8pSf5Yjqx/GuO6PG
	 WV54P5WAAxfs2Gsg7gnIHfqsl7jZ+AIAe5l4E07KJ//VW0baZo47ccPMv3NVvfSmIcmBY
	 EM9cuhUHYIxE8AcgKAu4/KfRV/o9ln1FliAJBlaIk9zWy0kW+6SfJa+ToCdl7dLnrWMkY
	 v9XPQb7oMt/zkHLcvptSEyIg7g3cZU/1xRHQxzScVFp96rMmyiZWHJ6DBwbFAMO5aLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KUnyzj9aHzJyE0MHPDxo0YDUYGV176iUFKYrqsoYI8Q=;
	b=pxV44uTQBPyFBANyrMg0teM8EpA/qMVbT6/FIFUj05ZWBjHgRyThZK9lFm7ZyQ8DET5m
	 i9WXYEmqNQDoTLv1WdoSMy+H5fmHCaS1hEk7dwOiQ0QC5gZIhWNuErGlDm9YDYINYNNSi
	 qA4bpD+4Ndjit8rGAlIfhnuZhMWn+Ftur0Y9WzuGL4VjkC8Jlil/PMCUfQT8VeLjX+nWO
	 q2WNCXkWBHVvy1mgRz9DJiwG+D8wMsCUFVJXhNWAV3+cjQhf+O3WCrnI1Zi9v4omeESyl
	 baAKax987xIZ0hXT0j1EJGaJHp7rQHLMIWAibnjNOavH/TrnK5eHr7gNSWpdXNFEfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ASm5NDDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53548606A683;
	Tue, 29 Dec 2026 10:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ASm5NDDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854E41F000D9;
	Tue, 29 Dec 2026 10:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798541580;
	bh=KUnyzj9aHzJyE0MHPDxo0YDUYGV176iUFKYrqsoYI8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ASm5NDDPW+Bf5URObyrNHRr90hNlG7UdkuMKL5/rPe3QvASz4GLBb2tsHbWVNR+Ll
	 IoRGMwA33cpGQYgCTehww3Cry8GuE367WV68RezEqa7+vvB6wofqYnFaemnFyj8K9S
	 Uazi4Iy/QyAWOLznshM+ZRrywDW2sOoM+5XQnzhA=
Date: Tue, 29 Dec 2026 11:53:34 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: yashdodia.work@gmail.com
Cc: andy@kernel.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <2026122914-styling-yelp-798d@gregkh>
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>

On Tue, Dec 29, 2026 at 03:48:30PM +0530, Yash Dodia via B4 Relay wrote:
> From: Yash Dodia <yashdodia.work@gmail.com>
> 
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
> 
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.
> 
> Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

How did you find this and what caused it to be want to changed?
