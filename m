Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768739;
	b=Gsv3LnRKITqw4BA4zeS06N2JNQSIFwogmJE8NoHYPPTBLrXpWD0/4f/xhJ2kmtcR058k
	 72BsVnzw98fDnoJuRLv5mBM0nM14NzZo8QUMkZBGxjth/mDJ6mo8PMyvtNtAOH6BnUSsm
	 rqsbQm4GTDeV3oQeOd2uiffpPzV0Uf6IMiZyV3lTy807SrVoF/5u8ztffs1mxNr/mT2q3
	 sIfJaI32TbfrjJs368+khcjWlnsQmmm0SeO1hA8ayhHVlFfmm4IfUOQ/dlsz76pKLyoEj
	 k5v44XJN4gj4D/AlqdSXmZIlmpl0au5tuLjSEQppR7bLf4WerkW2omasBZsvA2OaLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768739;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=9J8YxF7yvCI4Vw4mE/I1SZMSKRPuT6HEYlyMsu9rSKU=;
	b=086KrTsMiQkvrO8Gsxoc1H/e+SGL15yWC+Z3BIostN68lZzwhlPZC9ZIMcNqX5IMHh3B
	 3YD/r6wuEIMorNVx/2KblDkOUtUB8tgQ5yd70XPMDeKzSwqwFge8ryjIDvC1UETCB/Np1
	 gCIozvbHZpJfdQY3ALl3O+5+VuvwSv+uHBOAHj8I8BH91lEkJ2UUvKH2aj93on5SxJ3gP
	 f2Fc9BH0cSQ0za93iXkUprS1PbpQu5PR0nkJf70XuNfFBSUyjSX9Yj9GvvLkGZ/nzchuk
	 pxlCfpqowpRr5jFC0BvhWefh9vUweX6shG0dirb6Hh0X9hpLjsP18RqlIrN7Z2JBuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=kSjrlKU9;
	arc=none smtp.remote-ip=198.177.127.220
Received: from out-utut-a220.jellyfish.systems (out-utut-a220.jellyfish.systems [198.177.127.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0672D606A325
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 12:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0672D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=kSjrlKU9
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgHZ2mcqz2x98;
	Sun, 20 Dec 2026 12:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797768731;
	bh=9J8YxF7yvCI4Vw4mE/I1SZMSKRPuT6HEYlyMsu9rSKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kSjrlKU9lpoFhLiNXa8Qv+k7cwh00rF5BrS+9L1fIUSkLEc2qPw8VWkQybNlShh1I
	 UMXsL2eck3mAw+fl/nynP+mhwRXGQsUwa9OQA9ZhTzx/FZdGNkd0RpxtUm+TOgn9D3
	 q+CAHa25hxjs9k9v3SRVYmxjDiBFRnHl9C9I6lR5xl6/ZCnVI1MuAYAvy26fsxygja
	 CkcgqmWW03FNflI97yGCwifrRQar6vwqLED6L02u8e5MOg/+Iel3IgNPEkedogu+re
	 +AKoMJATS0WKs6EzFQ6iqxYqqUwJuK+RK4dVtCeu+bHvA9va3T4G2myjIfWIYfm5Ua
	 i0sdO9bakRoyw==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-omap@vger.kernel.org
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured lengths
Date: Sun, 20 Dec 2026 13:11:58 +0100
Message-ID: <20261220121158.10516-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: github@ilyasm.dev

On 12/20/26 11:41, Helge Deller wrote:
> has this been runtime tested?

No. It has not been booted or run on OMAP hardware, and I don't have a
board. What I did: built the touched objects with W=1 on linux-next
and on your for-next, including omap2plus_defconfig with FB_OMAP2=y and
DRM_OMAP=n (clang 21.1.8), with empty diagnostics. A full kernel link
and any boot were not done.

I also compiled the old and new omapdss_omapify_node() in a host
program with stubbed OF and allocation calls. Both give the same
installed compatible property for "panel", "panel\0encoder" and
"panel\0", and both leave an already prefixed "omapdss,panel" alone.
The new code installs nothing for an empty property or a NULL value, or
when either allocation or of_update_property() fails, and frees both
allocations. That checks the logic, not behaviour on real hardware. I
can hold this patch until someone with OMAP hardware has tested it, or
drop it if you prefer. Patches 2 to 4 touch other files.

Ilyas
