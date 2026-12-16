Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415026;
	b=w1V4laalGVUbKokfqc+4gDIG/h8+xL7X/Vzp2X3+YJiG9HEpw+WaBmSiY7ja8ivu8m4z
	 pqyfr7hwNTf4jMqnfFwbIZMpABRS+z65VVu8M1O+wduBXIrirfrFyaWt98I4nTe3b37zx
	 gId/WuviOKur9GYLcNgPfDqFA/4y7/KuSewrIFNwJu3CPGwYF0Ls+hotj1hnSG/y3Z63y
	 vzGLRLYlshddy9AejWxa1hJQwRpAPpQIk3DUqgyAgxBetYrG18it2w1eYKXTYCTAZMqnU
	 b4acop2FD8Uj+LnD9tptL9y0Njg2NKqra13Y2/k1IEBOqgy85lZfwa4Xjod77lceK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415026;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7HUrgWHzrkM/I3udmxtFVGRliSJfnT8qRWCNOgtrBH4=;
	b=T5QeHxNoWFXU7e+Lwp+bAkbhUQc0cE4b+9ghFLdG01NOV5U2NuLLF7JDDjpnpVLO2ITm
	 +Irl5NvJfp3GTp6/BWCNzAV3kURylQwCTJX0nVRPVx8ndSTOId6iR7BtSCNaTfsmdjO9G
	 ZtaA/sRqucFRj2rcN0NoVLzQEV/823pIWAUalPpwKKQSXiXtSpvxTvEopKnT28m8v22oK
	 OM+OQxpYQ2GvLXAovBCTvcCLMlLY6/ZlrWneIZW1AqJi2dmvOfQT4cZoJCU3MsEh2L6JX
	 9Vvo2N/jIMj9SnZNZqzUaw4pvW5Uc7GVNpypKBJdetTnL3qOlZskVtrq5Zg51zW571w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="jE9/L0bI";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD382606A31F;
	Wed, 16 Dec 2026 09:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD382606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jE9/L0bI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797415023;
	bh=+6kP2XDvqnh58yPmvJc6KHhTBqvxnPEFgl3wEj2zi2Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jE9/L0bI2+5+/FCkN3/ZWisup4XN/dki+LrPIqdF4OhKg62cvbLrBpvzAVTgsyLxH
	 4xinF36fTFbaW5e4mjA56iQwMrN4Zm6tPq6leK5VW8S013WfSnY9otjEud/z4Kc17G
	 w0AbN9Hyr34A4JwsgTzH4I+y5JGm4yzMjn0lyzH8bmpgPkZMb6Pi/lgJvDrohMTUun
	 DvinLBI6cxbS8APv34WaiJ2+f+KPQPN4y7SuRQFJMl8NEHmFIYjGkCJ6GaucnPKfqK
	 Ar8jLJoYy8Zq/DPgxMPK+OWUdbVYuhexMGXRp2A9HbPWqV1Ati6D+0mRMNujigZKtm
	 R9zNyQv3kWsNg==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 802B617E0223;
	Wed, 16 Dec 2026 10:57:03 +0100 (CET)
Message-ID: <bff4dca6-425b-4cbe-bace-4a850e8510a0@collabora.com>
Date: Wed, 16 Dec 2026 11:57:02 +0200
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject
 connectors lacking HDMI funcs
To: Maxime Ripard <mripard@kernel.org>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 Sam Ravnborg <sam@ravnborg.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
 <ayJS-IbSPrGdVwPP@houat>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <ayJS-IbSPrGdVwPP@houat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 11:01 AM, Maxime Ripard wrote:
> Hi,
> 
> On Wed, Dec 02, 2026 at 04:19:58AM +0200, Cristian Ciocaltea wrote:
>> Connectors not initialized via drmm_connector_hdmi_init() may still end
>> up in drm_atomic_helper_connector_hdmi_check(), e.g. when a driver
>> reuses parts of the HDMI state helpers.  Such connectors used to fail
>> gracefully: with max_bpc and supported_formats both zero,
>> hdmi_compute_config() found no usable format/bpc combination and
>> returned -EINVAL before hdmi_generate_infoframes() dereferenced
>> hdmi.funcs.
>>
>> Upcoming changes replace the max_bpc and supported_formats fields with
>> drm_connector_hdmi_funcs counterparts, which would cause a NULL pointer
>> dereference in hdmi_compute_config() for such connectors.  Preserve the
>> existing behaviour by returning -EINVAL early when hdmi.funcs is not
>> set, along with a debug message, instead of running the format/bpc
>> computation only to have it fail with misleading messages.
>>
>> While at it, fix an indentation issue in a later drm_dbg_kms() call.
>>
>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> 
> I'm really not sure why we care. All connectors should be allocated
> through drmm_connector_hdmi_init(), and if people want to use
> drm_atomic_helper_connector_hdmi_check() without it, then the least they
> can do is to set the funcs pointer. It just cannot make any sense
> without it.
> 
> So I'm not sure why we should have funcs pointer check everywhere,
> especially as deep as hdmi_compute_config is. If the only reason is to
> make sashiko happy, then let's ignore it.

Ack, I will drop this.

Thanks,
Cristian
