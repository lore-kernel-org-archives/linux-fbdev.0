Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197171;
	b=MO9OIJEoGaO6tLdTqpY2/af1rJw//pSCJoZQqXxDmvoxGhQzRTKfdt2rMTkjqThBMJ7Y
	 TSL3xU8OghlVzXBpFjlCmstZaSVatc/O1PMEwWwzKTNV4NuQgNNsGa4w3/bzkkbb34Ipt
	 p6G13hXZHFn4eISQA1DoQUlkZgtIB7bzgrCfr285Mp1YRT4cKdBBzyTU5P2GiHwyWVvv9
	 VXZE7Fkr+epfCri6U97PqqUATzE8KB7k8kZuRHlo0qcuI230Nfvv0K+EDxmi4nAJ/WG+L
	 v4oGzvxesqYRo8HOeTfmPbLwrJuNl5nW9VrQvL9MEMt5Q0v7rWdSRy+ZLOKNQXgeXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hvwV6VQSq2arlieyGdIs62kfsCjQrlGnNqQHfWJ6iqQ=;
	b=A52ex/yqQ+yfmIn1ef0upOq+a0UxupksBpzU2tTwZtFnkF4Aif5tYzntd/+qmGPWwlZB
	 EfWBUtbcy9ES0OLvzE2TDHQiWEqzVYtCvPZysd54s3bt8mg3Nl4+N3Uz0VK8BvBJk26hl
	 rG3+CCcCnveQ4Hld8kSIhlhQq6tbfe/ObQBI+OWHgjfEKsX44CGRu3rLpIvDGxrQb2SJk
	 i4Dl88DVwxc6nqYjUQo/saUyPk6oLaNB25h/+r4u2brLRPGfWwfRSyvY8tv3Sr1egCJkg
	 2+XveVrXU8H2OP6sAoxhpa3pNa6ZPYx3wMYCYN6HdJqs+m7/JqaTiub1vgzIa/1jJEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oxgc7Gm1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF5E606A31A;
	Wed,  2 Dec 2026 07:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oxgc7Gm1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F5D01F000C1;
	Wed,  2 Dec 2026 07:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796197171;
	bh=hvwV6VQSq2arlieyGdIs62kfsCjQrlGnNqQHfWJ6iqQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oxgc7Gm1Wx140P36pcDYqUVj1ccPRsNySqNnI97T04rF6UwQ18iUmz+4wUpnbO4Y/
	 ldEdXgAcg3EU0BOK6Ek49FCtJIbDGbU28Dw5g47hVJBxdTxS0cRm2Fz525DzmjByBK
	 W/z1TwB/y4xOIKMkLic9ppCIGLoE1ms1XLELOW6s=
Date: Wed, 2 Dec 2026 08:39:28 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: sudipm.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: Unmap PCI resources on framebuffer
 probe failure
Message-ID: <2026120206-chamomile-hardcover-db75@gregkh>
References: <20261202033712.3970503-1-haoxiang_li2024@163.com>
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
In-Reply-To: <20261202033712.3970503-1-haoxiang_li2024@163.com>

On Wed, Dec 02, 2026 at 11:37:12AM +0800, Haoxiang Li wrote:
> hw_sm750_map() allocates the PCI region and maps both the
> registers and video memory, but not freed on probe failure,
> causing a potential leak. Add a unmap helper and call it
> on probe failure. Also call arch_phys_wc_del() as done in
> lynxfb_pci_remove() and change the error label.
> 
> Fixes: 81dee67e215b ("staging: sm750fb: add sm750 to staging")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

How was this found and tested?

And why are you doing multiple things in the same patch?

thanks,

greg k-h
