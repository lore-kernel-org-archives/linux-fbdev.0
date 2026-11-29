Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795934391;
	b=kyvv3yWeFnxlgaqj/Vmsh5U5YucYVZTcL9cfKXN2i5RbkpY/ZW1zydzuYWaYMjz9Nhhg
	 ud1cbmy+WnVwWspcVOkjOmi0CFv/yrscYT0ASJpc/KeHyzklKeN6W5Z+BKAnbSqZLmntc
	 FZ/MAjh5KtHzjhgjxXA5NWuWhX7tBNOzi4LD5i9BRoOfACYb7CuzJoT83UEKZts4BZtJm
	 fjSsLLx+uhPLfn49NojW0BXXoEX9TiUcAKqPtmJBAxbfEo22hok9g2d+/7eEu1/P2AK9N
	 GLLEJ6d6VqiDqiwYtPbgBZVBDiYppUJYnKoDJM7ZdJCMeKO0PaSvzhk/nxDpJB/v2ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
	b=pOrzyqvMATxZdNzsVbxV9ja8zfP79AOyvjSyEJQkcmZkjob9YYgNKs7oFcN1DiV8aCKA
	 WLevRpZymO40HOM3HVjUGVe3bK9mRpQ2HrCvGnIYow5graE6jMNRQa5q7SCxVpsCYpQ5n
	 a7plMS6/7clF0C71fPbOewxCwOTqtlBSyFH3U6SgyMLw2EWL7WW4b6aGH2vWRTk2v7r+t
	 Mtod1knZFtahvKuF1Ld/beUi4C539K6EReMfO5n+EOFNnQySY5UFFKQ0l7U8yC0WZOVH0
	 eBn9cHrP0+Rimy2O0XgS/7FJBhw+lHPRShe9WibPis8ijp7eaAUpr4Rfy6hbdK+YXnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucCUgZHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B9E606A323
	for <linux-fbdev@vger.kernel.org>; Sun, 29 Nov 2026 06:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B9E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucCUgZHh
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71aea92f666so6019018eaf.2
        for <linux-fbdev@vger.kernel.org>; Sat, 28 Nov 2026 22:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795934390; cv=none;
        d=google.com; s=arc-20260327;
        b=hQwdgLZDbyRu48cjbXdefsuCnmKEZJxJsFVblKmiaXOSY0n1ZtdUrbfr+viLbuMyZa
         lcb0OEGXYxwb8hZQqSdwxrevjsvrhM6x3EPalq7R+9OlYmqHNsJXmLyA5fkRChQYLetD
         AMOziDYOJ2mJKhzIlVoivF+ndpxFxuiY4S36a06Y0KF4PzSk7PHNC8fSQhLTzXlTbHS5
         Av+SSGTUQGDsXfcjxyXnQBUzzhmNtavE/l/yTBCq7vZmNqskng422NXq7sQCK4p7kU2S
         TUVicObSnrifBT10ZSY9I8iYS+2rRoaJWJnyTW4WzQ68ndwSD/xQ0jDCzbCFk5dbmg/4
         yrlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        fh=FvOXpmLMRrGoWy6Bgim5Itok9E/lCh8T2Si6NkFEX1Q=;
        b=IlPYThNwZOTvSwrTOYXUwTx0yugN/9Ipc1goEc5nxplgi0uefszpuV3tjwQ25IdQEv
         hkMsaHmY2RcYKVLPELcm5W7B7QFbOogOiGcniCQfUiTzqMn6ZXumWuXK8+vXDsEcTYTv
         uS+YTOqBmp6u8HA/9RG5Thcbj2VtVDCvnhpwabmM6e2i9PEG/9w+n80vsdbz6eD8YaaF
         X8fxHummNlstBTqUlv+bDRymCQTQno/sznpUjCHRFnq2mpZfcBT+0f2xxxngRCBh7hnB
         l39ObrJfLY3f5zup4mkQdfMvNnt7UZgmtql3DMvdsMXVBztDJ2KUGWUp8VEKURUa6AA4
         fo3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934390; x=1796539190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        b=ucCUgZHhVkDNgHDiBK4NF6pQ4QlHIS1FS02Z0cuhAMJ81TO+qzwb9Q8IAGFyoNudvs
         HgjUqgCXJycHqp6XXge3ohc3Pkg7YMyFjug0H/5odDgqw4SD/uOImq31Rll9+B8TltkB
         iAnAa5WFgC0oWDgBsoDd6kiCwRg7IDVMV2Zr0huCcuSuz3FK6nx6b3JVcZwkKJETi9JJ
         WDS6b4yI5gpej18KqPqncJman4Zt6D9OeYumeFDOf9pOE1TN4kEYJO6EJ0d3K3Cn9V6a
         5TLu8r8HctdJfodDeJUkL87+/TkvWI8H7BjeBUgLP9Yjbw8z8ge8meREE01BZUDqlVQ7
         wctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934390; x=1796539190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        b=alK99oC5m6HXWUGm+6Fxg7RS7TsUW3E77WpMPBoY40IuoV3jmWTQvfiSPgGzC7/nek
         dqwg1n8NHQLXiE1lJqLAtvCJv0JdS/O6FjowukBeWKl408a8zwlaKZFPRk55GMHeqlXy
         qT4rNTiHWAynyYvCQpL30S8PU+vVVA7FnmAUZffCNeR6MojmmUbFhRLaXEWVcy6jiDpB
         jEPdFibR5HoVI1JeSVMgnrO3Ix1+cjg9JbJtU+UlKa9mMcAuOOChV4amdLsdaNPzjmVO
         qhOGtQazwhcGgviItiiGxoUGLqr47Sa0StvkU+oJ4ONKgWfQwoDnHg10FGlFaGKEfhS7
         oqhw==
X-Forwarded-Encrypted: i=1; AL+hErGqxP6Gm3Sicf7qrck2rVF+YAUk6vhbBySAK0C/bVoNhOz1P4KkM8V/vjvE0Az/6xkCdej2GRWaOfNsjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ugcfB30wJajSw3xae9IXFSWGXLDGztxNsPyTIWcyj7iteOI1k
	FaJcyTNmSDNnk+9/Js5Z/30cORG4/BYN3W+/Gi46mt4sEohEFqPl4AYtIQVTOSsYJwe++FrMSb+
	mzeGF4SPZQU7WJ/zFOjdFOy+EaCjc14A=
X-Gm-Gg: AZFdTZcjEA8mIJTnAqk3xia+HYLsiAoJu1DYAq/YKWyEDmJYTqDS/SOwgOHoXJxh53l
	gL/m6UbUo3VBeIyoGghef6ltU0mu5ynuKSu4QkUJ8H2JjOg1Kv+pwpxOMt2Z0nw8AzBnCm5h5Wq
	zYfBmqfDRat7BhvSsxEPrAtRicrvklG+dPgH8dJUEap39zaHSPcnsUn2B+XtIbOpBSxsq6RtWuK
	K3WVdPAb9VNi+fpvnmqYdcmW53p49O5kO59J64s6CKlm10ntYG4uE8IXOp9SlgDQtdY18xLKhfp
	7RjzIE/toSJwHjjGpgymS2gBq9CcnUk7t+2NNWHUnhfDnc2M0jBysTpi2WiR3xhAio/MbisxETA
	esR2nPkvY6ZXnNSm6gceBQhRfTFExBZAQgUMwhA==
X-Received: by 2002:a05:6820:4185:b0:71a:fb4b:a990 with SMTP id
 006d021491bc7-71b395919c2mr21462582eaf.79.1795934390314; Sat, 28 Nov 2026
 22:39:50 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 12:09:38 +0530
X-Gm-Features: Aa3M54o0rRDRrWx3AHDaizIOfyHKpiD1YFZ-gvG2siEhrcSibJ4QQj74iUNWGEo
Message-ID: <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: gregkh@linuxfoundation.org
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
<himanshu.bakshi478@gmail.com> wrote:
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Reviewed-by: Dan Carpenter <error27@gmail.com>
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Hi Andy and Greg,

Just a gentle ping on this patch, It received Reviewed-by tags from
Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
wanted to check if anything else is needed from my side before it can
applied.

Thanks and Regards,
Himanshu Bakshi
