Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797095064;
	b=4DI56mBRsE7TtnNVPJ6ky9Xo6ZDPDdo+TGWQ/feefPXbf9sMHOr7MZJ79t8qWb11tvRY
	 aYGAjAAIHHc01QZQqCfFwk4ZLs/qS3oM8+UH1LOEkFJqCuQtFgJ+EH3md24HalxvbvMm8
	 uXqfgzIb4ZzkYaqQnTCTdlljWuMEczq9vIp4ETQ9Xy+x0jEs4r5C8kWlBgqXl8a0pqCF3
	 XBBia9aAE0KpEzPViaB1J5QJhy+fZGrbiSkdfOO4fBQoLq1PHnZfrjaB2RKo34B0SNm1m
	 Tc4T5dHvYWm3GUpZqvM0X9osyyIT5nn/Y+nEetFEcYY7YwaJ9fQOxGgRJwwEnr0aPPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
	b=LINzIuJydKeMk43qGlfveGCiv8RkmqZ4fbe3GseHd6FQAPq8vJZ7Dx3JITPIKsp6IG47
	 dGidZwXTJRejslFpGkepl6dxTDHZvIfBfyl8UKM3EtcFHhxCkkWYIVxo4a5fg7hcR2OQm
	 mnIQA3VD+eDJ3I5CXLxzGUi5+aXS/MLt0nlY/AecM2oVQNVq7pFEbxJAc845Y9sZuqnEN
	 5ylj/izkIgtpR48Mz+ZccP0yr1xYkxE4vc9DergxBhN8nA7mRGrT0MKwAhWZzFDFLyB74
	 aVKKy1cTBtfR8zhdwpqAlB4JLLhOPSA0EO/IWa0mvpsgloVKMjz0dRegejHPutETIkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3COmBcr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746D8606A31A
	for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 17:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3COmBcr
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b76a7ecf59so9965287b3.2
        for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 09:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797095063; cv=none;
        d=google.com; s=arc-20260327;
        b=X/dD0SREM0SL5w9+dHaxz5PvoZzbZ8AQbkoX03RRejg+QV4G/qxf/y2QOLnTZV7/r+
         zIYBTdE30NHO0xmfW8ADRHzQdk8kM3LodKWYh4eTNR3vlIkyWXM9R9UWK06ViQh+iZet
         EWPfy7aKsLQWnAtDpQ4G4C7wAPBNd/kxoGJASnd+8XAqx6in76HAP+Wiv9bCVNSdkxQU
         Y5+w4FJCSY0RNBWTkiCIHEsNcpm+9lT2WwUOFwB4B74NNSNjMVZgEJ/rPEKfF+FEW7Wr
         7C6rsJo65QOF9oWonJBnQjc1/Z+MP4tbVI2e3CXWTCt2RJRcA8eqeSS6TggIrSyNyXLm
         bwNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
        fh=G1OyUXCfTPMik32NhWQcbIy0tQfdFB3M2c142IZfrVA=;
        b=Y9sRYxjuUhYkP9YaA7fAX2yVDKQpWGKhkvJRqF0nILy4xwdobewlIE9waEl5dOt0SI
         xepOvxEQxTVsP85288EfZtUs43LLrZEiCnbn7uqTEYOPiwIMZDynoU6lNJFzPrT2+teY
         Z/6ti8DqCYCegFOrBHnlP14LBv+RIYNaPCXBF0c8m9Gu6KWr11LUc5/PtPncMpL3V15n
         LYtSu6m+NvF5wcr8xK6jCsCBYOS+/aKPRaf8/k2GWcGGUYwAJ1EBe1MajKdpzbYA7zT/
         57YPaAP/QUHc6M6CGivtZZJy/78CRDtjLrbq1uMhBMFwEMEIZ9r6girYulxcT1EDjc08
         gypQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797095063; x=1797699863; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
        b=K3COmBcrxOsj1bTxF095ciWEJdmQxc/A4AQjtT4pwl3dQkm2PrCTKAg+aGUV83u+em
         38Z4pEpUVNC/bC/89Xp9ENzKuZM9Is9ICBKXSHwiPBA9bC5v/uA+tPCSB8i+QpzpJowb
         h7KhXQv2Xgq2aMJzPs/Xu6TECJsTmgCG/9dH29FiZnr9LmANjWFVIQlhPdPEyvIwGMv6
         NolDbcHEbUIGIZ65ieQC/KVLunX+mmZjprq8943mLDGFKSMS2m8QGlbNEsFq7sQPxu+E
         8XWhPQ6NHWd4MU9HrUEPMXBR9/uOonvDL2S/CE7WqA1ELhCPBLCUI2SXXwEvK85DqWDi
         aeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797095063; x=1797699863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AZcphyINtzZfibbWudiMtCwhjRnPiz8+DiOAOUpPoKg=;
        b=Rp3SxbAZglUmKhb+CleAocHw15xfhC4HWFVoK934g/JueEG21sk0QrDnZkWRXAr/d6
         Y8DKk8TR8vvK/pSZJ7j507SC4sFx+b8YicAPJbILDyJUBw3EluLZNAlUOIVwIWVjcijy
         M0hqNbSzvxXi/uC3+WcTnqgvK9PbqyZLxmorlJwrL2rZATqr7NW0aBLhGfnY+t6cBcho
         R/JvS1CFj+is7rSB5TXm8pYkI1yjvuz73uvJReVEt/6PmNQ9crbOL0Vgybxs4FZNont+
         hHWV2iaJIuikY5sTkUWvpIB8bjzsU2mBoqJ+PHHUlqCZdKOVlV2PV+FfhdOExFXduRlO
         +1oQ==
X-Forwarded-Encrypted: i=1; AL+hErEbZ0C7ioUbd7iXRuhcjat9rUT5eLnZ03O/5nNAXz7Y8uI0rnCVxyvfQCc2CgjeMJqbSWXDxzLLhCUAww==@vger.kernel.org
X-Gm-Message-State: AB4q+uEB2jXtFShUc1wozrk8k9zzFolk2vjnNi6HOV7ggzr0ZJzUiazz
	aLVRPyyyS1bb8XJvCv8tywxeJ0DN8VW85zmxyMBKCBJSI5vr/OREeQPJQ07N0OaTeKAajMPYrKl
	XIjs9yvfSENv1CAfsJFONObMNiv9p9vs=
X-Gm-Gg: AZFdTZeeDG8oyJQsn33jpbWVu1QlwbeMt9DNAdT9rI0CrQI2HjxJ82WHeuzk0X63PK2
	v7RdjjDwNr8CxRJuf3RHnDJIF7rH5i5fcEyYC7xoOEuGrNn2ugTmhw1S+UchkBL6TtOZ35MAcwj
	RX8OvOTpfULPj/QHZzqTyvWUJhGLbpthCHyS0M5GiC8rO/X+uFqqhbHDfvZ3eI02ogzZaooevmA
	ot7V/MaWBvSYpvaTx4fTofhsprwgeNHK4L8YpjM6etOAempjQ8bNyBBS7slkCaUAEID5zs0A/KG
	AAMDUjLfqLa5yysse5AQAQjv4idhrZGLSCBAObmPJVXPOBMzHkSCkKkuE64AiKYpdhcqKbQvtZ5
	gbpOZeCKFjv72BYzYNPuLpO+iThAgHj3WN7agY86hHJh+htd9UMpZB61gTG3oJbZfFup7dg==
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr180030d50.122.1797095063286; Sat, 12 Dec 2026
 09:04:23 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212140701.156692-1-kanishkasolanki456s@gmail.com> <2026121252-corned-deluxe-21ab@gregkh>
In-Reply-To: <2026121252-corned-deluxe-21ab@gregkh>
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
Date: Sat, 12 Dec 2026 22:34:12 +0530
X-Gm-Features: Aa3M54pxRRYJTTc0PS6CB0ZqVeV5Jz02SsJNBxyt5wO7gr8P0oAaxWFjrYvIrg0
Message-ID: <CA+khhQu88sRDYQa1W4o2_KtvMDJdY3Fy3B-gqLtwoRa-4pKk_A@mail.gmail.com>
Subject: Re: [PATCH] staging: sm750fb: remove redundant assignment to info->screen_size
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>, Teddy Wang <teddy.wang@siliconmotion.com>, 
	linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec, 2026, 21:40 Greg Kroah-Hartman,
<gregkh@linuxfoundation.org> wrote:
>
> On Sat, Dec 12, 2026 at 07:37:01PM +0530, Kanishka Solanki wrote:
> > In lynxfb_set_fbinfo(), info->screen_size is assigned
> > line_length * var->yres_virtual and then unconditionally overwritten
> > with fix->smem_len a few lines later without being read in between.
> >
> > Remove the redundant initial assignment.
> >
> > Signed-off-by: Kanishka Solanki <kanishkasolanki456s@gmail.com>
> > ---
> >  drivers/staging/sm750fb/sm750.c | 1 -
> >  1 file changed, 1 deletion(-)
>
> How was this found and tested?

It was found by manual code inspection while reading through
lynxfb_set_fbinfo().

It was compile-tested only on x86_64 with CONFIG_FB_SM750=m;
I do not have the hardware to test it on a device.

Thanks,
Kanishka
