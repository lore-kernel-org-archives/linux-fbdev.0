Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223917;
	b=W+W0hxliIu4TuoH+cs7Me+zvW65ioYmypLSciEBm2UXwf36x19AGA5hStx7rvsj4nJYc
	 C+GWxAOptPsarQSfLAPk+5qV4oX/u0ejU75XxVlRZ4ogR8sbyvIXGGt8CNrIZ2B0b7g9m
	 Q+i7EVNWcpZI3UFtQx/HGBVCEubTrgBW2t+LV1Yh+qFWWK7tJc0BOttUIiAZWrUiLdTNI
	 nSfrp+o+OV1+ubaXwWWIiSNvkGzZh5oBpFIrpC5M9U/2VKvFH5RVbxK9m1H0imD2gC8Oj
	 pCuLGMJ9sWwDs11LeLqXzDXOIQeESdSE+LEb5cKtls/pM5bT0WDOH0DV5CEWqXC1EUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
	b=hHXc0nrIqAUrr3iwhTDv6Faxwo67wXJu/45uXGt3MyKxKM/719u+wEh6QrPtN2j+miND
	 /M8gfQwCLdN+s3nVj3DCFRLniU3LuSqM8A5e76fcd7Wq+wXIJsy5HbsoQpZvj19WtBHp3
	 YLvb+ae0hfky8WFXD1vvUQ8WOReQX+g+j21vUHYvGrC2h61yh3tFycCREYiZZQd5GL4yJ
	 qpMc083ffLris4+ORXwZfr3y5geEKnIgDRnbCWRIR3apkRlTKOYtQKN0KIAejkgwWDGH6
	 4AGfjC2H0KnwkJMRwz6CBAyyPYqb8vwdQ5UMHlFSbfbcseId3IZe9y7wbY71R2MyIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIxVARxz;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BA7606A68F
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 15:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4BA7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIxVARxz
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1706819f8f.1
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 07:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223915; x=1796828715; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
        b=aIxVARxzzxH6d3SLLv3d8gTkrBTKJ13eOR8KhqxmQjudypB3C2hJ18PpGsQYvWftAg
         aUQAFLeLOw+8SyIqrj83KJaQ9FXFHbssXnO2/fvw1bgzMK2HesMHJIn73fhaOQowbvEn
         XrSylXfw1n8MYdtd4ZVzyQZW8wKSLd4pp7HXrS0uPzDmhjQr2BIlKtgJ9qDoLuusboTg
         396Qsaonf4UplBGBZOf/bPjJbYMxtUj6teAYo3VqqNXFrQaajcZGuAhzDyGo4dikFM38
         N3l6C6w1cn+oQa4058Sd/VZikWBZNc60s2J+IMSakLeWjXcuKv0rNel+deHlv668TFTn
         oaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223915; x=1796828715;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B73SxD44/9IL3ddbs8iwRRtSbJXlkJjn0m/PR8HZLIk=;
        b=o8Mw+oYnyCDrCym4G2Wph+SuTGKsp/Y5AAksYAkZ4CVKuSwxUye4RJQn3h5T5nWqGM
         lC2tbjrhAQB3hc4msHxtlhERPXkrphRRKBcyKKqMvk3kPLXiFz2QOT70ToXtLip4wayB
         AfplYLqTiopQRp6eyU1gC6g9XwAYn8twTZUrE8EON7KN7FJSlBJSOmcrpHSOuO1dgmAr
         +D3X8fHlCJIjo3TG0IJTB2Ugt0ITRQ6S1FMpKZXlpNhugYx8Vs0CKaikhdAptAdeg32U
         owb3yAipu9HgoBpDfRY4ddO0gQiLseV/97eVVxcGrFSz/txIIh4gVOjFWAOm7KcC6ngk
         xvtQ==
X-Forwarded-Encrypted: i=1; AL+hErEhaQ4AO7CBMJ/Lv2WjzyYYiyGfRrReRE/M6H/rX2AhiVI/OVBfrj3UvbZlhMikwqZTfHuCDYr+rsaLYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+9XHS8Fp/nDe7d+zS2Fruop8CzmlJ8aE1nq5HdWlvei2IFPTpK
	5vfdzDqRnhhoSeQYY8kzoRSlGLXtTVzfkR3ojhHn5snYkYqkQBiFaJDN8JIZrWs5u9qyV+l7
X-Gm-Gg: AZFdTZdoYg1QLE13koR8qLVVqroSpg8U6vV5cVV8fWA0AclhVcoB1K6sUVIyj4BvO7j
	u4twSeVQAEYHVPib0GpNV18Bw8Udy9+dU749ZCf+a5W+Bt+Jc2+gRoe0kisgZ/qPrzFqrziOEQj
	dBZfmUge2+Yp3NVRNccQkPVqZIVCBEu8uXzvHBdlPfxZPhKOZIx0q5ARAVZjBBjH18s/HYq2Gxg
	31PL64HFCziVn9NUbO/XA6wKcIiHGpZU/YgOFG8Zl3UlEML4JNodM0jHkLbQNk16ivFuz/gUsrf
	82vd8b4Gl7AqbVRmsL0OzrXWYRwzL3jhzSjWuitlv9hfHm+Duvt+2qKc1GuVr7BijkeghnzvxpR
	eUa41ZiO6QTdx8ukePP1H2q81ZcO++XiH+T00W66UHA/MFy4FiFNJPyenJjqrTTvQDQkCgFAwOu
	RIgMaLQwdP2ZvFNG3MCYBZKrHvxVVOjA2AYM0odLyydEf+REkKL4vyObNSCUyTZR9ydoLNWLurM
	rKHrMa4ujhiW048Uv3dRLUFk6/OwcKdgB75vZCGsMSHUPQD6z5TurOOtcu9wmCiT8QCeOTuedOc
	rLFXwlxpKbVpeHI9pVhNs7MIb6TpcGEOgg0Je+O9+UZu837MNwPWPEMAs0eZ5Lr54pfAwfPaY7q
	7Ewj2Wk4/n9m40NiDERX/4NiQTHzMVapMVNwr6dJbLPW7UMnxCsAFHf46b/ppYt6a7A==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr79847205f8f.28.1796223915179;
        Wed, 02 Dec 2026 07:05:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm77762945f8f.10.2026.12.02.07.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:05:14 -0800 (PST)
Date: Wed, 2 Dec 2026 18:05:11 +0300
From: Dan Carpenter <error27@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
Message-ID: <axAzp_ANsU0bbCqv@stanley.mountain>
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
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
In-Reply-To: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>

On Wed, Dec 02, 2026 at 08:25:43PM +0530, himanshu bakshi wrote:
> From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> 
> Add a hardware-accelerated function for color imageblit and dispatch
> imageblit operations to the monochrome or color implementation based
> on the source image depth.
> 
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> ---

This feels like an AI fix where the prompt is find a TODO and implement
the code...  We're not accepting AI code in staging.

regards,
dan carpenter

