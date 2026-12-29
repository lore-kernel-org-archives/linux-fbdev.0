Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529383;
	b=F+J5I4QrET1jzGleIeby5mnAJDUC51kjsfbIBzRKI4hCg1eOlEvu0tCydymN22ic+ddI
	 Q3NLUt+jWCItUQHnsyQ6yNUo0sdz6ziJb4hXmjR1gCcoWRiexNEL7BE5M+fBsxUKiwSIV
	 cptaDbCghVunVOQc37LzAnJ9Te+1QtLVeRRJ8IRlACSUEzHKnEAn2wIZneZSHbw9+tdNq
	 L1RvEZsolzK9UrXzP/0fwP8HGoOQrvaza/di97S3lH2d4Bvl+Z0cxOgHCCwx3XfeKCAA2
	 PRtFZm5AurcM8w05QKV6f7TEaDttdhL2TfEDu+Mih0uU4OCGvnJvYsCbuo2TDDh86sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Subject:Message-ID:In-Reply-To:References:Cc:
	 MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
	b=twAULqpHLEQvropBRKrbSGp4wAjJf6ujbLxAIriXw9S1yWfB6WdrRXTiY+r5olU1mpHG
	 uzALB6fs3ukm5ftGeMqNmCllWSarY8hMK3HEpDKzeB+J7tZ22Z3uz20EkXzoTNG4e7sU0
	 wXvPeQcqCj2a2o93vXs7obQ9AxQGQpw34C2wUW9jm9nH+DUYQkneUpr7J6WICVWWEniJF
	 oOGfvAQ7m7uQYaUnGISqQPqD+S/5xYmoznpZgwI0A8py6fqTDXkxevdVNDP6fXXFWPBtj
	 FMD4NFXlu+z+/+T8cLbRw1t3axUvx1lu8QfxgF+9rHqF+CAHUZadSAxXVQt3zgW002Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o0E3/g6E";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ED6606A330
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 07:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ED6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0E3/g6E
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3196685a12.3
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 23:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798529382; x=1799134182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:cc
         :references:in-reply-to:message-id:subject:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
        b=o0E3/g6ENAWPw6kJdemYpjcpRefKbPx1i2igc7L4qsuRA6fHiZuFYRKLeD8HNEWyto
         D19RVMGs/5mb1fM1Hw+Abha9KIKUIpzwzOKZm40Qp2uhzEKssxVDw41JkPX5hlTtiO5F
         QAXbyPg5yE1F97yAXlAgHLQNchhsJKblszbMcO5mTG9+GfRCnN1BsfP3soFNlUsByc4j
         Fi5eIZu2oFRnO6SiPBRCW5LVUA+P2lag/Mwhm7ih/sXfQLfaXQpIXhtb+l2MOFWmugJg
         BK0x9/vGdRIpSEkPzLhfzzcVA7AbtbCAeKEqa3XkevA4tdUykAIpZ0OidKQNAk5eeWl5
         2P1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529382; x=1799134182;
        h=content-transfer-encoding:content-type:date:mime-version:cc
         :references:in-reply-to:message-id:subject:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
        b=bScGqtqETK71y+2XWRYQ/Bp9D060xoFBY6nWtAIjdTot0XjuRblXr9V6Xx+6ADEP8E
         EQ++gj7eLoyxJqG+vhSOYF6F6LW6eMDHBJpnubSmoxHw12lR5TrXjapcRfRmM9cQJZxl
         HMZPsaaaN1qpbDLcsK0ES9W9l/VzeMWqj5c7faT58LvXw1SNWrWvyGTJWVIytKwisRFl
         XBv6slob6FUEIOHoRqhX6ipdmXgNSuKNkwr49I/8ERdZBvXvg2pnnBFj6dUgopdAVbzj
         zWLTmvqW1hchAnGydJ86nlDzzU/ekqTAoey9jGDIGYFLp9EpVz2U2abnlg6hmMzQEXgC
         YUCg==
X-Forwarded-Encrypted: i=1; AL+hErFVFy2JnKTnuH9o9LhYH4VR1mrvPeJVfnbIbjCl/5jD82082oZ4v9fR+8B6YvSZHc/3vtdMe9Rx8j8iKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfgCFEJvDl1o7OA+rlj/JJPheMP/plYKMd4oaiDSsQn2pEiPLm
	NQ2+4/heprhC9JxqQVWQzes1gnKfNI9BWSPO7v4VH0XGux0d2cyL4AouLFDCwiUgPcE=
X-Gm-Gg: AZFdTZdxrf+aHw4+LnaD8d+BV46CtTwDHwItxIJJRO6jdn9Vzxqyy1WLaxONc7P14Lz
	LvzPzrb4G1fGZvVTR86grAM+fBAjoV4ZbH3aepKyewyfyHvScoZhiZZszJ5MxiNWc3MiFSeb+rD
	YXKDkBzSnDoRx4IBlrz63Y/L4KaaHOlOx+r25lsIca3R9OrbTwMwvx7uRSXzXK2fpA+HJ+nUL3L
	333/qIRln1lwvXYFGYHycCwyOmMDi6ZnnrBm5NkB9R6x7iuCBEqpZ0I+3YkgsPPIRvhtrJZNg9z
	kNB8hlDhI1cc0Dddd2Nx0VaANMGDIoVAx6eyqmPLy1QSDJV+ionOvXDzpoCFfYMqu4TK6f0PDlv
	1uhLtblNV0Ky/7yl0LyDh0JQmzoLdi/DHSsEs9GRDjNLcUIXv65+3WsPJb5tQzDIJ5GupiJCSmv
	gld9cPbYxqHdpYsrue7REmH5jVp3jvLE0y5R+uU5/LKas1xaeJ8wseu6HJUQFYOSbcQN9VR8K+X
	6fnuaYhsP+koW+8Biqd9adubuwI8oRlCPX8z8GNxcYzlnWm34BgzgTRVfY43h9vNHk+0A0Jjayx
	3UYlXgxYDVTwE7aJPegVS5QfxN6pda+ig5NPXR6+vhd7bptNWXoteYkHBgCt6Z8NjNHYXHw7TMU
	Al4lVujAz5mmycYMYv2dudzSv9jS+bd+A1Z8VLK59l9OKP/MZCA684wl9uA==
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr17117062a91.27.1798529382306;
        Mon, 28 Dec 2026 23:29:42 -0800 (PST)
Received: from [127.0.0.1] (n58-110-95-24.mas4.nsw.optusnet.com.au. [58.110.95.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm51979049a91.10.2026.12.28.23.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:29:41 -0800 (PST)
Sender: James Poulos <jamespoulos113@gmail.com>
From: "James Poulos" <supernitsuasnowpee@gmail.com>
To: "Helge Deller" <deller@gmx.de>
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS
 and VENC
Message-ID: <reply-e7fad24f3c9cc939-1798529290.742245@gmail.com>
In-Reply-To: <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
 <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
 <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
 <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
Cc: "James Poulos" <jamespoulos113@gmail.com>, tzimmermann@suse.de, linux-fbdev@vger.kernel.org, linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:29:24 +0000
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

On 12/29/26 00:10, Helge Deller wrote:
> QEMU is fine, but I doubt that QEMU emulates those graphic cards.

You're right for this one. QEMU used to model the OMAP2 display
hardware for the n800/n810 machines, but that was removed in 9.2.

So please don't apply this patch unless someone on linux-omap can
test it on a real board.

For the rest of the TODO item, I'll stick to drivers whose hardware
QEMU does emulate, test them there before sending, and describe the
testing in the changelog.

Thanks,
James

