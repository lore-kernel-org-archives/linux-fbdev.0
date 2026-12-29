Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570006;
	b=CiyRYtY+vAXaMi3IuuaZo9thg4E1foR0e9hXPVdL1QmAuPGFjX2gYuDmbrmUpEPLu/+B
	 KDPJSJOekrX21aJFIJ3rX8tXpCwyvrhHpbped4LFscRiIDieGfFDn72OpPuRRaHlopUUA
	 g4Q4xTvxx5HmVi+kHfP0jeeJ/rPgvRfp3CyqhFBp0Tej7TwL0OHPp2r5vOoB6eoHSYZTX
	 +QjI3i4/7clN3x1TRkDQUigXpbJQCuzI3wT040fbf4EaXegO+WhCHU0lOAcMv1v/fpXts
	 DRMK2KhV56nCNvJJ3hSZ2ArJ1PlLz/tpgHJIPskePlCEpSM/z58EQGUGIl05NaVs8DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
	b=nSPi71bkCYtvkaEEBqJDZXfqX0rxUZFEOfQCIJeq/4iMu1dXqmTbgHYrZlnuM17LRTPh
	 2oIWjB2dvPWQ2mC9KamNIgk8oxcxsrssfPR2d4wiCC2YEQP+F+nbxzpBXA8hYUASdVC9P
	 LegFJ3fUvYH1stxsUFDs5dLlxKiCGJ1f5gvHnz+1CBLgY4Yr0J0D6LwSZIocI8DjNSg9u
	 bID/zuyHst03gtcdjzAzGwo8SPpwhIY00H6lgxkE7s8/3KeNeINA/B/nAjEIODt0LhrEV
	 de+ZtOcRbmv0q2BZ+6P3aFXT2SunZ6A49R3gha2nz4yeJzNzU51kRr/8MYx/39ZmeGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWCVGhqs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E464D606A687
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 18:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E464D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWCVGhqs
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681fb6eadedso4082722d50.2
        for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 10:46:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798570005; cv=none;
        d=google.com; s=arc-20260327;
        b=LqgHwujL9/h0lveTFhX5nwZoUh2V4CoGVwvlcMW4BkTdnttPIBn5ARNykBlv9IeisT
         REjbCIarjwKqmUjOlL8eYysK/PREORezeDMul7FSmuFNN93Fnk+EJp+6sVWjxTNXKm0w
         BGvJ1MSWQVrtlSqwFxuY5zdcY2bJFVFqXPiz4Dy2hLsC8WWS6fE/4mfyeU5QHYJmD27i
         ZlVhwjriJLSmulIlfqYDw7NrINpXj21OEI4VsGy7QZVWdHf0utdlVD/t1NM16TUePIBu
         IYrLebn4U6YxMWe6Cv2jGqTRR+tYg5CEvY7mMDXrIKMphULaxDwKK/6Rao/hQ2PDZ0f/
         T/vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
        fh=13r3BfMbFCGK5FnUpVO6+/Yau1/9sZ8KyeKGtaH+d2U=;
        b=chNT21tSQ0Yx0k2uHRqlpRkQDRi/E42lVACpg9l/+E8Smia0vGAx0FdEfkMUYlieZC
         Urw9//xGMUAOkfhPpMoSs2/4S7fYSBPJFriDe06oeR5iiY4Nz0R3tkZwSNcCG6B6t7Dd
         d8vK1K8Xm4M+3F8jx5qdlDxwXWwZCWdqGiGJidtcNXik46ScCIa1QzwrfESqRxFEvUIZ
         gKQ/zVCTgARCHd7l2AuwB3v1slmaflz8xneBmhETHc/WnEuImFxZxCTt2gzL6t9UrSIu
         cfSC4R9TgqeoyHyCGazlUkZ/yIXGYA6ovK/Mkw8WsQcjgtfEGZKkgPkex5XReu9KKdxN
         faLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570005; x=1799174805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
        b=TWCVGhqsRmKng3zvp0fI8Y6I8qK+ajsgJ66udY+QGxrNLziaipzntrlYez3jFW73pe
         DVMHQ10t+L+NtbyUDcRwaUKVQReNn4m1wsurfcp55yAxTRC+Tl0Un52uQnl1e+OU6AZt
         3OiCBwFcw4GX0nxKPyG55AtxYvpjh0jLkOCKK3OlVxMMkI/C18RnS/I28MDWNNp3DxYR
         dw/9fJqYwBP967eP76seqF5X3PvAfnKw7rhm7ThsJAJ4owrJVT7+MgrMOYrxGQCt9s0H
         zgHqq2Mx8nFa6IxTJEUWnn8dXjF3NdCEnnVsgFLKZeBiJ7KTPHr2ENPmF5BIBWYx/FKu
         sI7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570005; x=1799174805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
        b=iwZPv3arFYQYyYAS9S+DtCknod/fORzIr3cCE4FAbacQq3L/ijRvmaMieUTnCP1wgq
         CXydgKVcM8H8Tj5ZLw0dt44Xl1ZciHjgT7j0IOF0o25uE3IOMQ7NhRWlryCbc/lkd5JE
         /VJOo9B4Z+kSnMGOfXBNsVxq3PnWaX+o0xlcPRG0/tHPFFEsUjvbg4ZwrdWnQYNuvSwF
         s9nlkO5n+rur+nqxSIgwu8KSVvFKRlXHMQhN/3tW2uSyFizY/+PrGhVFr5PHdzaUF/SZ
         l+vigfUNxFNc9mL85bw8WgdWsIMsNZPTJPA4HiPQeBtMLrwNtai67W2hhb0CwQVJVaFO
         9/4g==
X-Forwarded-Encrypted: i=1; AL+hErHwPJwzONv7ZGj1GoV2BWvgNIhn6B0R+98aooUPKetYPNdqmHH/GacB6TsdqmrdXVCkKc4iUYGoP8qh6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwDLkFxP5LqSbVP3AhqIvFeTXMq82ifrLMYsjx19nQWYyn3fvS
	dqiYGORV0tp6/spYH2uiprXRDDHDUggFWqBpxuNAcSWRiFeEioYI7eBL/1duz4H9mNT+WW1w5u/
	qeOc1mS4wCAi6JY5MP1G/MswmxbUALWU=
X-Gm-Gg: AZFdTZf0E+5P5s1F0k4qkPbTIYwoTfEsIp6L9wPiYKS8GrOmqnlS4gHELe0LcUaBuQy
	gRkXthsCVwkfAapAZ9SjB5BoGiaKvIjtL8/8HRm4TMp1J5ijbDbpeU46oUKI6sG35u7/nNbk2ao
	SYh2hGhSz20xh1JpnHjdVYCJQHXPilaYZ+gA13TxyV882cijVBdFVZfrxSXpULBlh5DygyLvYKY
	DzSqNMkOR5b7Rzr+RVo1Uicu8sVswOPfhvGbkzajtQZE/rzSjLGJg5Kupnh8go8eaXoPun8qzBR
	rgC1AUlpf/0mxGz+MAVkTLlbcB8SNdD2S6b9XXYIHK++yG9dSnuwrtEhLnaqr710qcn250iQnmM
	57T9hRiGMBN1dqeAlQ7XycWZG835BX5KPVemdlZhkDnXHX/srxrgXo0A3SZOjIlghjeV/IiMx29
	KSQJE5Erc2u6WziQu7bfPDoaJXQisFA/4TzYZZOYCmDzSftPqKgmwJc6B3tbrV1LI50RcqPrg/U
	5VpWA+eroa6uAe+bf5aiRXsA7F8sAUHI90iPDpGTEfhjRm8plgha6k8nQw2j5/5267ttMmr7zi4
	BfL1mJWo
X-Received: by 2002:a05:690e:b8a:b0:67b:ffed:e1c9 with SMTP id
 956f58d0204a3-6820eb22068mr7879893d50.37.1798570004981; Tue, 29 Dec 2026
 10:46:44 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163630.17610-1-teganjain527@gmail.com>
In-Reply-To: <20261229163630.17610-1-teganjain527@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 29 Dec 2026 20:46:08 +0200
X-Gm-Features: Aa3M54ppCfqTTo6cT2spNL0HPjGBK6mwBZSSiLOMx5QfX5YQgPaF4TTs3HujIks
Message-ID: <CAHp75VfXFAwvYTbSrZdPUb9HDH4soXyahcB7MNeCEv7ekmm2CA@mail.gmail.com>
Subject: Re: [PATCH v2] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
To: Tegan Jain <teganjain527@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
	dri-devel@lists.freedesktop.org, linux-staging@lists.linux.dev, 
	linux-fbdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 6:37=E2=80=AFPM Tegan Jain <teganjain527@gmail.com>=
 wrote:
>
> Fix two missing backslashes and one missing newline in dev_err() messages=
.
> Reduce an extra exclamation point in one of the messages.

Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
