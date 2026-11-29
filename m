Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958064;
	b=ecRsX3U3TYf0JG7g7isLtyzowtSGrTACauKRBqayOixDmiMDIrdQMC/EOpHafj/vEVds
	 qc7l09FnN2a7KCFKMRKN+AqaH19QsfbVobUyQb6pTR6g3E1fSLZCSVpGLxSDdyOHSXUvk
	 YLI6CEeEFFSljujF2Ri6sUbUbD1CokUqM7iKMEG6LKxYR6fem7YzTFhg7y5JueXrjgf9D
	 wYy2CT5gJ9Wa7IboshSRn4oView1h0E9YznSB6GIEI1XbT+Gxx/2S0L7BgzuPknkp5APv
	 jN06fMA4VcIKkWWDoo+Eu4ziGMMriOmzlFhPR9D0NFiPoYsQ26HktR2GoyX1u3tseaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
	b=dpJks2+K0E8Te0TM35uDj3Jq2yB0YYnHaO862rR4AdHj7lnZD4pCZ/J6D0SfxvgTltog
	 X/LA6ayhikDrWwJVZQlNMVMXzdAVNPpTtRlqm7xCDp+AwXavcsGvqVEF2bN43d3BQmE4v
	 tRgvb/vcY6VqpPEH4xvOEvS9ATm8pT3Mv02Y/uCkGQiRDsGbSAMYRVhbSWxe/DSHkvYfR
	 E4vJSCE9xLE870SjD0Ingi/RlAS1OIHU9Gm7WwzbiNT1yj5K+Ewz7Mc/1yiCGuWrNTkdR
	 +u93VEnR9b0gT2DHelxy2vzjuybnAQPDdpC8WYkBZjWeZ/n3Y0vktW4WeDPD+esN+oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0Kl6T3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD09606A325
	for <linux-fbdev@vger.kernel.org>; Sun, 29 Nov 2026 13:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD09606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0Kl6T3u
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-85ac281604dso4859352a34.0
        for <linux-fbdev@vger.kernel.org>; Sun, 29 Nov 2026 05:14:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795958063; cv=none;
        d=google.com; s=arc-20260327;
        b=m5YHQDxrC3z+Stivr1r2Xe0nTeHVrFmdn9ube2w+XhxlbANQwnnTssbI9s3RoalpdL
         L4ggykhyLsK7FC3uK0/VD5lh3sMH8ZKctk2GUKmQAOFXYLkXnwwSte/uIMyqkYB/hXO1
         zJv91C486VAxqLNjr/oJ7rr3NPlLb2dWEZVO556vFsKGit5XRV3mwgQQqSm5iWF165Zj
         aRvqSrdUnEV0y+73/SdcJQ0dCmpOt+szEI4P14ciiFkRoNGevKKXP+dnlq14ZNyYDIPE
         0RJRHyPAD68IWk3jQE4AHRi/GcR6vwOpnM+PYgi7MmALOO86cpXYN+81K8UzRuTvZMPB
         6Ttg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        fh=ofLrG0drTz7d7rF4eCgRnzvs83hOB5YDiuYtAoXVVTA=;
        b=qzExoqWsa8rbdUtDAnMejjEgHZ6RrHBEK6AEBw+PkCgeQZ+Rnij8VxvKcLYS/WRLLp
         1IaBNEP0KJCg6bKt+l/ZfrIiHjgta15Ij3rPxiBCuhWstZuA7jLIH571OFhkIO2AzQQr
         8d5Je+kkwY5oCCxT05o1O/ucLY0UdAi0mu9f1+Jcyi1FZV55s/qAze4fqmyGGh3hWF27
         /GAKobdU+c85zmnUSMU+whzO+xD6OxGkvfCn0Rt7+hGMjOGe1rveaedlkaejnDu/fz/R
         x9uCxXdugItBcukBp0UzpuoSKdkjIwhP0t2y62Ijvbt8e7KknXn+MvsJBWo1iNapq0Ul
         SAxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958063; x=1796562863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        b=X0Kl6T3uoBqdW/fL1ZBWMev4bXKdz2S0iKdevDE8HJ+tkqu3NPZCznzpf7jrIu7J3E
         7nVJhBYUPToxPSBEkywRlzDioPwoG5ASE/mr8WgTs8AsCErt1OE3gWV+Ei8EVjP3xV6N
         il+ahiuQMr68r+P/Gi8Lo2MGFTeINFC1k1UL+as5vD970yi2bt11LCCOf+W6YxiRwKU2
         FTtV8s6kQmZSIq/x1B7+J01DXzJM6qepUiRQHz2QWpWKDM6c8c8QrzOva20U9zKOXgZf
         XZr6E1Dhs9sEZXjU5k9lVSLkKwTMxCwnyZzyeHYfy5yv2rCNsQagc4vhh4VzPfiAYRjD
         bqdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958063; x=1796562863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        b=jOFmb64ysIXcN59a1aFHIztur2D7znkcgQ1ofwNi17aTwSYigR4Y81pAIn3tx/LLrR
         LAaZdL5ojqjrZ7nRPQfLibNBGHFstF5AaAFEiP6bNu0i/jZ882E7nXCiDpoV0rU+JPbn
         ZNefLo6+x1TKfd97Nx8lx3UIly/fu0HIH0yADCA5im3mlpKpdkla9o8A5VuIRT8gogDV
         D9ImexemVpHxDNy9v1rB9yNR5HxWkXBu+Czc/Lkej4IK4QvnZyIfdi0srbQuIBHSQd0I
         CqXXAGgaBDdbWmwpyWqUYMoP8nPQXWxmYDNb/OT5Yri1or6ZC76Vd7xxf5cWlqaTkrsM
         8z5w==
X-Forwarded-Encrypted: i=1; AL+hErHfcRooQtAtRRqIhPgXrUp4q7ORVvLuSt6I4awM1gMR3vjXU9Ulh44VeM/SFwlR6PW1NO1L4argLFI3YQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xjiOOIpqBvfBSdzbeKtzm4SInlO7IbYgTJ4HKJZ7cjHIpLhqK
	zJr58RL66ranVFrjsI5vOVubfiwVHN4dGnSXW55qw4PYiu53UcCNVxS3XZWwpc0NqhDKXE1JebR
	aa9S1nN1mshRyfkgkbrBL/GbfTfV0r8hM1+FnmDFRiw==
X-Gm-Gg: AZFdTZdrrCwV3epxcd6AZvx+y46gL5r3ERMkboffMPQ+A8MNl9wUzjpPHUpTpzY2vna
	6RuwZx38mm2OnDJL9J+mDrs55yndHbUfgn8l1Fad+oYF2ekDoTA9HZxTO8aLYnRmsZz6BL7Oh6s
	uO7KSLNPNpRVpK8yam8wGTpAssDfCoRu9BJelbvhzd2YyRzQrqvihceLbk64L7G/ejzowikynlp
	BCREseBH9qrskOtYrmXF62MdbIOnKOsL8KdY3ZlqKB01moqN4cUvQnwIcKM3PykS3JLQP28O4iM
	mxSdJYD7LkhCmvjGne6fjyxhwDz4FUOLYWcRy/v44Q+fx+oOZ8JHLVryz2Ntwme4OIWYcr99yUi
	WwxZjzxugORtY9OsXRmVXmt9slWcp1EHhJxbCRwKuSEKm+HEmRtYNaoZgmKs=
X-Received: by 2002:a05:6830:25d0:b0:862:c685:84b9 with SMTP id
 46e09a7af769-863157cd1a0mr29652154a34.10.1795958063661; Sun, 29 Nov 2026
 05:14:23 -0800 (PST)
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
 <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com> <2026112955-revivable-unwelcome-6b95@gregkh>
In-Reply-To: <2026112955-revivable-unwelcome-6b95@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 18:44:10 +0530
X-Gm-Features: Aa3M54plQ3jr7uWCsKmgn0xy3gvCX0kTUILeCOMrRdqDd1RUXKMM4fm7rNuPYcg
Message-ID: <CAGLmz9Lq2xY1vgSN4=-pOC98j-1aDCj3PrKB8c27k3ZBrc259A@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

I've rebased the patch on staging-next and resent it as v5 in a
separate discussion.

Thanks and Regards,
Himanshu

On Sun, Nov 29, 2026 at 6:00=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Nov 29, 2026 at 12:09:38PM +0530, Himanshu Bakshi wrote:
> > On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
> > <himanshu.bakshi478@gmail.com> wrote:
> > > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > > Reviewed-by: Dan Carpenter <error27@gmail.com>
> > > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Hi Andy and Greg,
> >
> > Just a gentle ping on this patch, It received Reviewed-by tags from
> > Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
> > wanted to check if anything else is needed from my side before it can
> > applied.
>
> Odd, for some reason this isn't in my queue anymore, thanks for
> checking.  Can you rebase it and resend based on the staging-next
> branch?
>
> thanks,
>
> greg k-h
