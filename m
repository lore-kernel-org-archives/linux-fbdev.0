Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421182;
	b=xid/BqbAJuVki+KRcAXpa/EVl/f04z9h8VT9x8GZtTYw593/7ey/krcveh9azEG+laN9
	 uuGxC0ZM/sny24ecKJyiyK2Z6Zu6qMEyPKZsuZ6lLftek6ejMwWZvWjpHnnkrd7mAS9l7
	 Zb1VLDDFbJzU6UWP1tW/aal1iy2sflhuMay6yxlNuPu2VBXPib4TTlLfMpr4Pc2a9Ropg
	 Yo3/Oe6hSnkYnpiwRQiHJj1QjV2Gw2OiVGfCZUL1NGKhbaCITRskAHNbYaBJPhW7SLXuB
	 Nv3CIAuv6/Apu8PKIhRvBP39UheFnyt3pO7pNlBkldrjas0kH0/Fm1PvGrW2nCVdyzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
	b=pf2MOJiPH1+lsNnyDRp+dl0rTufmLnOCJHRVir5JatXIAG2vgUkEYLkII4+E/A5pS/KE
	 /QiLt98IvUKrmQpmBABMwhUy59dVcFMh2AE9BHFEXZyu6/9OXQot+rQassjhs0vSA67io
	 nzyG5xFrme/UH1jPee6bzNjQ0Yx4BTkvDDlK5R22lUeYiMDm+o3wWTeeFBL/+1Jl4t6PO
	 3WrnZt4gmXKGhKJyBo4s/vDAHD8CUHtMo6kXiuUfg0ESkkjdxe0H+6oiVG14oUnDcDwap
	 E3EWBLfNV0dywefTl+Qr/oAUiuocFtUna2jo0D7W6rnruNKRGY9VTuYweHKadYucG/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcyLgUWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFy3k8r5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D330F606A320
	for <linux-fbdev@vger.kernel.org>; Wed, 16 Dec 2026 11:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D330F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcyLgUWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFy3k8r5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLhF258930
	for <linux-fbdev@vger.kernel.org>; Wed, 16 Dec 2026 11:39:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=; b=ZcyLgUWw9wmHQvNb
	AXMQp+1A5kk9mNsvzNqR9bdayGwixBn5IerRYnENtkxjVNBdVdoa+xrrWFB7alvN
	G9H8aeue/LqXiapJGwHcm6Q9nY+kiknFd2TZysQokWHnZzIcDa/tohuXuuKCQxxS
	sLDb0ijIyKjWGLOD+fHf2zTGkHUPyiWcVef+tq/NqLwTnJJburhgvCUu/gLs+hCP
	t5dYtTftsnkPhLfcfFmJ/0U1njVVYtkqrDHtRTOgd/Q0H2V8JEpd7wg3Mc7e7sGU
	GotQtenDOs2JQXRpOaL/eO26sBxsb+PE3AylQuSvzd8m/gqMDMvQesoLPD2cZBbb
	3wq8Sw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ghha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Wed, 16 Dec 2026 11:39:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b04f29e19so39033985a.3
        for <linux-fbdev@vger.kernel.org>; Wed, 16 Dec 2026 03:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421180; x=1798025980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
        b=ZFy3k8r5dxa1OgNUt2w1IznKz/4R7Lhg9csDU5S82uYwu2rdIDXKrP+dPOyeOgP94r
         Q3iPLd8Kn+2YakqQwRqQDiS52i1dh8PdElMfVOntEWgEWhybBmk6C7TTax2PLFSh8i+R
         z6/ir3bikLfdOJuCMmcezacN0pg/mgqTkpPHCshMpoUmY0TA/3DbqgD75l8ALfHMtx8I
         PNzoRgxwb7AvAqhre+RYQQDfdQDv+9YZtfGkz436qttmmmzEs+OXECsnqlk8rEpHPMrD
         3I5Fo8JlO2o3Rhh4JJ7bTUw8hdnNEemXb64eo+uuMdOfQ9YVnnukEDnOyS/TvsoTXabY
         cSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421180; x=1798025980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4SQr0OBJoyR6hGM+jQz+wtqoFlp9PfKapSTXcbRKJ0=;
        b=PaU3fOtUe5wcB2rVGqB1Cgq1/pR6M/nBN2rwuUMox276iDs0uCmXsHVl/ZsAy+2FUB
         DL9wl1SO48etagYrSwK7PuiCswQHbMeo8kez9J71KyUwZQKFZOiwnUMmXUfTPnOWK+FO
         atPNTYslkISA3R42GSTLUJ73o4xK0CddlBCW29O5NovZp9vyMAn+45whTMoE/rzfPdfp
         q3Xk4euCl8C9tEG0252jGIzzrJZmNIb24EYKP0IuXDH3PeupBl4QRAzKQvy89BGBimxB
         1624wxy+WCxIgLox/i7QPZkASOwENSTNwatatW2gV7Z79oT9tY9t1Yluoyv0+4iVisoT
         SQug==
X-Forwarded-Encrypted: i=1; AL+hErGvogXdJyajKhMi2J4nMcNSGtfy5naO3TI/KmgZWIOxtzaZqznxn6RXG01l02PaRpKrVQ1NrfrrXtAJHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8axeyexvZNTEyaxsQ2NOTOvk5BC6Ra3C2rhLUgp/CV1AI8eb5
	UPuKcv5VcVTTh/nFQiUumyu88oz3bzHBs7ydWdn8yzWPreEhZJmcxQh4IRAi8RJh83F+ENSB6ey
	jtcpze6bu748xD/kg/EBJafutgH/vby8IRPgr3mM5FCQjh+RmgVNf0e93dC89bRcn3A==
X-Gm-Gg: AZFdTZel+ZHK7aaRMBFxK2OAUIL8FB74JHsWW7aqrJc0gzk7h3ZcksWWAgVx2wtzqZf
	B19Z8WvGHLynCl4o/BMoZHcY20vITZN36L/Nhw/CuCUcl3IK179WtEwT8OeLn8mjeZcvv2RA/QE
	1H4GsDqIFwRkqXKHmNCQxSaet26nMS7FgZE0fecgDtqIJCtfzh0Mcnp5XGAKf7YTU1KiXaXpTnV
	JtnwsSmxm65pdnPvT3J+qdZ+k0RtV7MIZXtQabwYIs2cfwoMZDypj499MjO3eofBUC0OVviGmBh
	lhuTqne1rWUEWsHI60MoVc4lF/QRVy/xvm9XrbgDyQrGVPWgr251SXAg/w2aiUoupUwjilDOnWm
	4InfXUITO9EWgXNjizoBgi5mskELkOiEuSE85kyjSWVH8lJvrIIhJu+qXLEyvP6VJg6odwPrHBp
	8W+a44GQ==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58839531cf.3.1797421179895;
        Wed, 16 Dec 2026 03:39:39 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58839251cf.3.1797421179470;
        Wed, 16 Dec 2026 03:39:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1bd9sm71346766b.42.2026.12.16.03.39.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:39:38 -0800 (PST)
Message-ID: <2002607b-036e-451b-a53f-8579dad55e30@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:39:37 +0100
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
Subject: Re: [PATCH] backlight: qcom-wled: apply CABC config when strings
 match bootloader
To: devopenm@proton.me, Lee Jones <lee@kernel.org>,
        Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org
References: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-wled4-cabc-fix-v1-1-5ba88a2fd006@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eHeWR2kC1R8FXrIBYVZ37qHiFszxvQ97
X-Proofpoint-GUID: eHeWR2kC1R8FXrIBYVZ37qHiFszxvQ97
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22787c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=RxfGKH2TrToiC8y-SawA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX0qovp9zi28y4
 j6cx0yDAFqKcREYILC++jMk1vEfJrud7ezfZ3cTNXsiVSd+lh6bFeRpBCat7cLH3IePBiJF3L7V
 UN+DW7w0UhADfvl0FEqPt/O3fbuAuJA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXz26CznTqFCD4
 Gc/E7jib6k5ZiyjW2/kjfNi+Qp04FzuT8ZMqWfV7SiSvJgMZZWnMjxKXgWZplA0Bp1vxT2bXhCD
 D7vF/q+SatdG21XaGzBAXX/95h00mHx4Jb333wJ4AqaIkbRVaUTaprvHrl3y8v9qDHEK/XZXw7Y
 DFhzv0Ao/xv+RIDMSkJN1Y1wrsxwiIctVnQjMGphsbpSkaNzF/mdC/3LnsSHF3wnD6J/g3sAcYZ
 3/fsOJTt1A8cBJ8Ekjdau5Gs+M2+v/YqEHyoRjNAv1nvZ3R/x5cFDj6ktEwE/XG7hM1CMulksIB
 zuz/9QPaby/jKihRAvV1UpNoxL/QygDsythNvkE0dJbQOMxtCbWRGfFwag7JYERRCc44XF4fWRk
 nI9m1Uo7nSqq8cBg2oNWr23qV3Tdv31d4U96KDp+KC6a7wR2K9HDCbMv21NjB/frlMpMJGOXmOn
 hDUYqSB5T+LBYihMufw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/14/26 6:18 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> In wled4_setup(), when sink_cfg == sink_en (because the bootloader
> already enabled the same LED strings), the function returns early after
> wled_auto_detection_at_init() without calling wled4_cabc_config() or
> toggling the sync bit.
> 
> Call wled4_cabc_config(wled, wled->cfg.cabc) and
> wled->wled_sync_toggle(wled) before the early return so DT CABC
> configuration takes effect even when the bootloader pre-configured the
> same strings.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/video/backlight/qcom-wled.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
> index a95eb6736..e41102d56 100644
> --- a/drivers/video/backlight/qcom-wled.c
> +++ b/drivers/video/backlight/qcom-wled.c
> @@ -1063,6 +1063,14 @@ static int wled4_setup(struct wled *wled)
>  	}
>  
>  	if (sink_cfg == sink_en) {
> +		rc = wled4_cabc_config(wled, wled->cfg.cabc);
> +		if (rc < 0)
> +			return rc;

Is that OK to take place with WLED enabled? Other existing paths
only do it with REG_MOD_EN=0

I'm not sure who to ask.. perhaps +Kamal does?

Konrad
