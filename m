Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534597;
	b=hdTd4riPhSdd/H4VRhRMi2HE8DwttMgQPdWPK87bhBHqyYK7NQdl58nPbOv766qOUIJT
	 OdsSKtAiKuK7wEAh8ZifhwAiDiPi0uU5XkTmNV57M9J+PXG6oJcYRNzwzGT/eyUF2e3BE
	 I1cREn2lDvgM7UmcVhxGg3chpQ98Miraf0zVGpQld7lzeiX9HoICxhF50ki93IUiQtQV6
	 PqrDGPFWAqlT63QQ/3MDk21Z3301EcofGz6G6mnLei/n1Vwa5tYSmqjhmdK8DI/aj2tCi
	 THbNLGvzOG7jJBYcrKIXqQl1MGZlfwEqhd8dH9RpaO0ORsJEIopYYf18/ccuuNL3k9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=fTk1WHH5gbdI/cY6rl6jR2a9X3vwIS+OebAi/acs3P4=;
	b=2qzvbTbBVn9z3Fnrjp8b8GgwH7XRc1mqhiJpxBs6HMahWs8BzZPAby7F2i21BX981ztY
	 i/xJ8lGdgxY4kDdf+y0wRp2TsHwv+TgQDRd5uhfOvlg2X3WS7s/QmsLloqsNnJEEsIXZf
	 iTlHGWtl96jxsc2wpKoEvKxPt5+JAPqzufXyoNf5JfzowuQsb6JJ0Rid5ZRFg/XCV4vXb
	 gHGuPp9nv4Chlird6VSlS1c0+qNLY0lqeHDWZ4qa0cBfi9jopvqmzjzPaY0Ed8S0MCuaF
	 M19xRlmI0l1oKZ8y3+18Q2Faxmx6BmL+KB8oQ9GHM2YqvetqecxoI07DdM8VKl2uCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DoyPHWpb;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0C1606A330
	for <linux-fbdev@vger.kernel.org>; Tue, 29 Dec 2026 08:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0C1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DoyPHWpb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798534597; x=1830070597;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fTk1WHH5gbdI/cY6rl6jR2a9X3vwIS+OebAi/acs3P4=;
  b=DoyPHWpbfrHBu7yfg7fWHw5DLtBPWV83AC+G7SoL4rioik5x0lNxilxq
   NXwnQcuDNd6l9MZvt5OdD1Ah9SlpvVIrbdCnYVeYSZAmRl04LpZxN5xgp
   JKCk/XVCwRvdj6X7IrZkUcUvdHAhcEEupR8W3UFqLy6R+nPT4SJAeZj9S
   H62kTp3X4AP4N1gGd8j7v8A2r7dg/DCf6RVa6sy+KinIDQOxxGYac9/oZ
   LCtB8hGjWuwZPihPGS/snJsm+I+FLraEbpF1gHyeOWK8LDSntxR7iadYp
   bxY4K3qiocXDVJyYyHRI2HnD5rMimSFrc5ms0fSU43k64sUXljkHpFKtz
   Q==;
X-CSE-ConnectionGUID: +fUOKxWDSYu/z1w2Jhcc2w==
X-CSE-MsgGUID: fAujC2EuRPqQvnP7C74DOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7526483"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7526483"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:56:36 -0800
X-CSE-ConnectionGUID: BVK9sYGKSoi9htEJHmcNjg==
X-CSE-MsgGUID: Vb88Pv/WTEiNZKj+mxR87g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="17232383"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 00:56:35 -0800
Date: Tue, 29 Dec 2026 10:56:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yash Dodia <yashdodia.work@gmail.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>, andy@kernel.org,
	gregkh@linuxfoundation.org, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <azN1v4dFV_YGLZt3@ashevche-desk.local>
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
 <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
 <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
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
In-Reply-To: <CAMB3tSmidmoHUT5es3Bu3og7sY05b2ewU01Q9BU90B6Uzg7ZZg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 28, 2026 at 04:39:56PM +0530, Yash Dodia wrote:
> 
> Sorry about that. The first mail was rejected by the staging and fbdev
> lists because it had HTML in it. I sent the same patch again in plain
> text so the lists would take it. There is no code change in the
> resend. I should have written this clearly in the resend mail.

Yes, and besides that your patch is mangled, so you need to use a better tools
or mail gateways. `b4 relay` is usually the way how to send mails to the LKML
without being mangled.

-- 
With Best Regards,
Andy Shevchenko


