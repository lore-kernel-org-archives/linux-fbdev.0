Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880300;
	b=hkU+nGuZXuQsLTtmivJzzRocIpzOca4y26PkB5k+GBgfUgIxvKRHwwjhTgQ7ZFMer1pM
	 8bwG/j8fzAmeUKEJFmwCVGByiepGOMga7zuggmvx1P7QCpx+Gxw3XawZwvSEl5RFk4jJI
	 qvCpv15GVEqCjhjy7mxBVQkm7iXJTjO7Uf2ePyrw4SdzMdyWfJ8XWdgP4E7NyMSf4/CRY
	 cL8jVIY8pSjZG7xewdyjugC1Y5kF8yMIQc7G9bgWASaqT4XLy/kvNtPCH0/Defx53S1/S
	 Mh6TuAZIGR2l5O+BXwU+clwxIdp+aXNpDhGfenBuJOHmdEXLRRXx3nUzleSgzLsSCmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880300;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=f28mMK773vaxNkTjEjczJR4oSUvPFv4f4DqcE6cVzcs=;
	b=QXEhcPjTtrWdjsWeRh7s23Vt+eIaHI+ahOZY43o/GGsfklYklhjYA5eKUBl41Eo0argE
	 0ACl4i/uqvZcyNJtalOrZcGBGhFjf4yFC3wyGLyiq8/stXS3qU623iNUIoJmPjyob1x/9
	 WXRI8YVtyeQA2KLF7NP68kTPjr/zU/2Ezk7LuNwVtIyY7Y5UAJ6KWFdIdH2aKKVd2f0Nf
	 bD2qbgAJecGyz4CvOROAa/w6T46rVf0w4lA9SBNlaAaI7THf2nRivIbyFTTSzskKb9XF9
	 KUIkIKtIl1yIUiDdInn3hiP4D+7MUN1qMcx1rLSIsAHcQkw+nG7qtPppDYWGfPn0c+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VmCPhhb/";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA118606A31F
	for <linux-fbdev@vger.kernel.org>; Sat,  2 Jan 2027 08:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA118606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VmCPhhb/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798880299; x=1830416299;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=f28mMK773vaxNkTjEjczJR4oSUvPFv4f4DqcE6cVzcs=;
  b=VmCPhhb/hDjqBxph29uG7uDKkj4JLV5I5tWU9rwy2/2T0UFZcF0uH07Q
   7vlbNH3JZeVuTqeRKvrviGQPA/NIBhk/95rKx0XqdrDz7Jr5mpDuVdtQu
   BYvVBTyfGpj4OGOuJpU4YbeKJzNQJalR/tTTv0RXyNGk8ZUfvrPU6RA5g
   vM0oiG9QqlXVh6MthwfhIMsQK/hh1yIJanI8B3hr/ZKGsAUQNs6Yd8r1u
   QwzLRDrD0so+Mq7RHdqGW2qnaLQyDt5bgg1DoTZJTc/F6Hn+sdKLi0eOB
   B3cX90kPNbLobQ+TfQGolyu0nfWzEPtmtjy0uBQe7fOJZycYNiQfnCoSb
   w==;
X-CSE-ConnectionGUID: V8ZeofpDRsKSZeGEDIXvpQ==
X-CSE-MsgGUID: CurfwfQMTTOZ3ALoZFYBrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7659734"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7659734"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:58:18 -0800
X-CSE-ConnectionGUID: xR0jRXO7QQ2VmX470BrTjg==
X-CSE-MsgGUID: amU4aj7KQrOasejgDLFpNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21036199"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.210])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:58:16 -0800
Date: Sat, 2 Jan 2027 10:58:14 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH 3/3] staging: fbtft: small style and delay cleanups
Message-ID: <azi8Jn9uMUspslF0@ashevche-desk.local>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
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
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Jan 01, 2027 at 07:57:02PM +0100, Aditya Dhruva Bhaskara wrote:
> This series contains three small cleanups in drivers/staging/fbtft/
> found with scripts/checkpatch.pl --strict:
> 
> - Fix continuation-line alignment in fb_tinylcd.c.
> - Replace busy-wait udelay() calls with usleep_range() in process
>   context in fb_ra8875.c and fb_upd161704.c.
> 
> Note: These patches passed checkpatch.pl --strict.

Please, start participating in the community works to understand why this all
three changes easy to find, but all wrong. Especially when there is no HW to
test. This driver requires HW testing (for patches 2 and 3).

-- 
With Best Regards,
Andy Shevchenko


