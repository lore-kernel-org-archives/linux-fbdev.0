Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246555;
	b=zdSoOsGWAyxY/UgJJVe/d8vSxZNmASbGe0wh6JDg7R4r22iCdlm+7zmtyKWATuD2ok62
	 qOmWLvQTHFoD9fmg+At80uqBvTaJujd0LSwQLRx+83VM6QYNPKgaY/NQ8S4j7J39WK+ok
	 y5DyP90VC39XcGLXAFE7RY7ycERKfs1afBmGecLkqKWNA65OaOw9tNY7/h3nPa0KP4Dyl
	 4/8AO1L1iTfQvA0moKjnn7VZ7lgpuFyG/fHSiLhwMXyksz6hKPAmjVoFIT5StrBpgxdTS
	 IQSOYsELAmZWQMKB7u2yGGuWH37w6aSND+xRYPfpCxrpa5epTtBW1gXkRNVBxf88SaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Glv9doxD+9FXAIen+IrZFEe4P4Meqrch3fMEbkQRll0=;
	b=bgHECgLbFGBvjg2Xseu/ChP6VTWit4LZ624JJLddN4B7ALUrjZFo8aSiAOGatqrmfuj+
	 lLtWm/lXcaZuKux78k/y+LlQBLfTXaox/ByJ04t5zKMJ1JYflrZnZTjzJXzYVHLNMqcqs
	 7w4mJ82I3D4TWHAWiohD/5o+70GnpIS+vL1HH7aHVjUx6bbHzOpjQxC1iSD/2huyVGqKd
	 ye1dhXxw/gTSa3DIM9wzWLETn6M4pShOYoo3jkhp2/rEUoT2/EMFgx3X23aKjbJiaIS4b
	 Kf7aDO049WZ34rAl8fFoRR1srCeOb4GxX+MlWxaYFORqI2n62h/SH4WScSxmOOmc3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="SNVa/Lf6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQ0qHoPB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3526606BB40
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 11:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3526606BB40
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SNVa/Lf6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQ0qHoPB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh9vM3849007
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 11:09:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Glv9doxD+9FXAIen+IrZFEe4P4Meqrch3fMEbkQRll0=; b=SNVa/Lf6Sgzj7CpD
	a619ASwleDY+kXonrjgckE+lWbMeyK/v1B30nnFjPDS6/sXeKiSqgN6oxK7EcA+F
	dLrH7pLpnLN6dqKK5BFZrfKx97Vxp5432lZvYCQii4UFhjNKj7i8a9Gh1eo34Chv
	8ovUYGUpeINUyBig+gDHBUfRLlsm500lpV2LsCGtVqWULW0028S/NIBDCYaN1bHN
	PwEHnV9wN0NholkN6tVS4EPcPS/niJ4qHjY93YlhVgFz6WWuP+6m56yXZwc7KmGy
	5Ct9DDzClT5qeHMwbGOxMcitVTI4jvWLLepXiZaLlnoH7cobnIPqG1xS1o+uEbmV
	wHIhFA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg6nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 11:09:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so57225031cf.2
        for <linux-fbdev@vger.kernel.org>; Mon, 14 Dec 2026 03:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246552; x=1797851352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Glv9doxD+9FXAIen+IrZFEe4P4Meqrch3fMEbkQRll0=;
        b=fQ0qHoPB8vJSTsU38qBtN2N5N0tpK+t5VRgsx6TVfY/9brc0ueHXBxF3hDi1ugiDnB
         RY2tJlTuZkWKgsFdMUutoEhMmewq5kOPg2l/fwvlHURIEzFgMauAOMfGHZb2Ne3BBbeI
         X5thmGroZNbH7uY3ErFFRp/Y0k6rBEG03iFCT88VmIZQNXloCFGHHjHuvBdbMF1+6Ljh
         RACkIbA2dsainxovM7WJvQwNCUjRLl536baKhcoi3oRByOXT/TKFpRiNAVyS4D+z5EwN
         UwaBCYqK3j4gxqudrJQPIkfJJKwZnARPsEeW4F6Exo1O+XoqkaXHZqjD2eyUh0qfGxCj
         ET2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246552; x=1797851352;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Glv9doxD+9FXAIen+IrZFEe4P4Meqrch3fMEbkQRll0=;
        b=ue9WtqvT4Hq6Iehj7atEmxPkpOfbjPZkdbrwGukdyfHfoOpkAkJSESZUUxCNuyPFD9
         BT2pwf+0iPD61TqwT4GSUSY1syilbWRvSri0uuRrL5KNsVW4hmSRdP+MN1UhkIfhnqv1
         19HB6foJvSaPRv+mZAvhbvjJScbJqquWda4HgwB0ZDGlHLIPzNAFhc1qf0+0W8KuPhGA
         6tO8iWRQESvdV6SD4ON6i3Pg3+9vdpwTHCiT8xf1mcEEwZZKoJrrr/lhAWp52LBKdR5J
         G1J6yIEq/WBPLgVdrCWVWvEVIfQuOu4/HtFPzvxBcc21Dtnn8a+1Rhp4muk+13N+OBr0
         NulA==
X-Forwarded-Encrypted: i=1; AL+hErFoLrPQHFVlVfk+hDFxJymI++JRC1u8GSR/sNdjF2+97vrGCg3lB6LBmAuWzWHGDmpvqVAKUh5LRAtAvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+hc7p+ukkAUfCtrFM9a16fU6X1NrTjbCTz07Ii4vLPwyDBpOAv
	UTY+LjPXIdTTMuMJl0J5Gc7Tn5eq1s7d/nVRGbWwcIOw5LEOlLV1qbhOWM3rC30ospciv59x1gL
	0tfIBiAEmrxvEL5QDy02NlLSrCDqgkh2xHyiwwdVnCdctmvsk57OvbLNx6oupOUG18A==
X-Gm-Gg: AZFdTZcz3Ec7ntFZ0q3FLkC91AsS1IyMgk02m0pvu4s8a3ZJ7jqfwe1CSnJMrPYfuLR
	/kEYnoM8PnTnoXpShTu4OWb0zM3BvUHzJc5b794aO+oVbsoBYLKlv8uAA1ElWw0dTrEO5mfjKYV
	stP7xzTq82kfWf3juMr9D4RksxZ6BlAORufzsG23zmnY0SlOWs/iV+uEsBzkhnQMwkW0IdXPYHh
	vT+nFGN7iVHljlly6hECi6a/7gdy+7yhRlDsFhglElCRXklkZPbb/BNsIegA9vwKeRpbDG9vZ4c
	6C38SB/45qSl17Qt53hKvXwLTW0nzKdT1CGss8aacJiMtPooDwKrJWH8gAWrFRulRZ6iR2Tl/mo
	4P6SRFK/IRJraJ+oR2/qPRGJWUnlLHBIF0dkzgUOvTyDY4iv0bKPNjT2Sw1LaeVrTznBgGaebkr
	5cLF2qig==
X-Received: by 2002:ac8:5a46:0:b0:536:8f5a:632 with SMTP id d75a77b69052e-55eab5e29e2mr119917801cf.67.1797246551549;
        Mon, 14 Dec 2026 03:09:11 -0800 (PST)
X-Received: by 2002:ac8:5a46:0:b0:536:8f5a:632 with SMTP id d75a77b69052e-55eab5e29e2mr119917161cf.67.1797246550848;
        Mon, 14 Dec 2026 03:09:10 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm166719066b.10.2026.12.14.03.09.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:09:10 -0800 (PST)
Message-ID: <e97fd630-d745-40bb-aa0f-bc28484bcf3d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:09:09 +0100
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
Subject: Re: Plan to fix nvidia_wmi_ec backlight issues, help wanted
To: Daniel Dadap <ddadap@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
        linux-fbdev@vger.kernel.org, linux-acpi <linux-acpi@vger.kernel.org>,
        "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
References: <f10c039b-e9ef-4aae-8291-8f1e71074586@oss.qualcomm.com>
 <afoR5jUHLPXpYJ8a@ddadap-lakeline.nvidia.com>
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <afoR5jUHLPXpYJ8a@ddadap-lakeline.nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kAPGRqZtXsoY--ayF4ZCc8COi5Jlyh_J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXzsZX/6f7QDZs
 YurXpxy5fpavvXl+m8I9H1SS4ta1Vy3NYJMbWA8WFWdRHomdxAEFp7kx1TCyscgwR04AlVKtvJY
 agG2mnq0m/NRlsbA4/I99SI3S7y1t8Cjaq5aKyJJixhm2Sk4XsR3/yBosIBoSYzRJErs6blcJqp
 keJq20hrI7fKwOOCKvJ4wa+Nhp+hGQRD5Rr22k23Z/zbS1gXDuo8pqpwPZomQlK4KYhwi9yGYhE
 tdIyGMPwWBZqAzepkblBeYCjHtiDMwVrdccnjihGyEIIKEppVX3b0UGkE2jmtRxL0TEOGKazNuW
 NRT+WyvG32NGVV2jEBzRoJm9cgqkxB51DJAP+Llfgc2Cw90VUN1dMm+gpmRQ1bCEUvALZWLJsVg
 giBNdbvnkIoJ23fiIVOJxwKvU5mMj3ocCSO18txrb9/dzvy6a0WdtF0AKiiQCuTZoi1mGcykArI
 qf/stvYaeSp3psvjDwA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fce59 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=GHR8O2WEAAAA:20 a=e5mUnYsNAAAA:8 a=iox4zFpeAAAA:8
 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8 a=J4JRHBbd6DaSK7dgnO8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=Vxmtnl_E_bksehYqCbjh:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: kAPGRqZtXsoY--ayF4ZCc8COi5Jlyh_J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX8q7ff49lSWxC
 pgPfM2KLbWpsMlbfUzbTbvOM2Q9IE9w1anqKpYcWhdk+FcrTXjBqhYbCkg+/2SWysFjAhFrE8eH
 uOg19GT0kstNeHIGGCf5OxhINfp+xFc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1011 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044

Hi,

On 5-May-26 17:51, Daniel Dadap wrote:
> Thanks, Hans -

You're welcome and sorry for this late reply brought to you by the better
late then never department.

> On Tue, May 05, 2026 at 11:52:55AM +0200, Hans de Goede wrote:
>> <resend adding pdx86 list, sorry>
>>
>> Hi All,
>>
>> A while ago Nvidia introduced a new Nvidia specific firmware method
>> for controlling the backlight on laptops with runtime switchable
>> Nvidia hybrid graphics.
>>
>> This is supported through the nvidia-wmi-ec-backlight driver, but has
>> never worked 100%.
>>
>> The new WMI firmware interface has a method to ask the firmware if
>> the backlight is controlled though the EC and this the new WMI interface
>> should be used; or if it is directly controlled by the GPU and the GPU
>> driver's native backlight support should be used.
>>
>> There are several bugs in the implementation of this on various laptops:
>>
>> 1. The method to get the backlight control source sometimes does not
>> report the correct value.
>>
>> 2. On some laptop models which method (native-gpu vs nvidia-wmi) works
>> changes at runtime, e.g. when plugging in a charger.
>>
>> Known affected laptop models/bug reports about this:
>> - Acer Predator PH315-55: needs acpi_backlight=native
>> - Dell G15 5515 with RTX 3050: *needs* acpi_backlight=native
>> - Dell G15 5515 with RTX 3060: *breaks* with acpi_backlight=native
>> - Lenovo Legion Slim 7 2021
>> - https://bugzilla.kernel.org/show_bug.cgi?id=217026
>> - https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/work_items/784
>> - https://gitlab.freedesktop.org/drm/amd/-/issues/4512
>> - https://bugzilla.suse.com/show_bug.cgi?id=1217750
> 
> I believe there were also a couple of cases where different builds of the
> same notebook (as far as DMI quirks tables could detect) would be driven
> by different methods, exacerbating problem (1) because adding a quirtk to
> fix one notebook would break other versions of the "same" notebook. (Oh,
> maybe that's the two G15 5515 bugs linked above.)

Correct, and that is indeed the 2 G15 5515 bugs IIRC.

> 
>>
>> It turns out that under Windows both a WMI backlight driver and a GPU
>> native backlight driver get installed and Windows simply always calls
>> both when the backlight changes working around these kind of firmware
>> bugs.
>>
> 
> Yes, it's frustrating that so many notebooks have implementations of this
> interface that have bugs that get masked by Windows always using both of
> the interfaces. I wonder whether Windows behaves this way because bugs of
> this type are so prevalent, or if the bugs are prevalent because Windows
> always behaved that way so nobody noticed.

See Armin's reply.

>> When this first came up, about 2 years ago, I came up with the below
>> plan to fix this. Nvidia was supposed to work in implementing this,
>> but so far an implementation of this plan has not happened.
>>
>> Note I do not have time to work on this myself. I'm posting this here
>> in the hope that either Nvidia will pick this up after all; or that
>> someone else can make this happen.
>>
>> I'm more then happy to help answering any questions which may come up
>> while implementing this; and to review the resulting patches.
>>
> 
> Sorry about that - I totally forgot about this proposal. I'm still happy
> to help here, although if someone else is especially eager to implement
> these changes, I'm also happy to answer questions, test, review, and help
> in other ways as bandwidth allows. I have some clarifying questions about
> the plan - it's been some time since we talked about this, so I apologize
> if I've already asked these questions and you've already answered them.

As mentioned in your patch with special handling for some Asus laptops
for this. I still believe we should do this instead (see e.g. the Dell
G15 5515 case) and this should also fix the Asus case in a more generic
way.

So if you can make time to implement this that would be great.



>  
>>
>> The plan
>> ========
>>
>> 1. Modify the core backlight code to allow registering a backlight-device
>> for in kernel use only, disabling the registering of a class device under
>> /sys/class/backlight .
>>
>> 2. Add a new backlight-aggregate.c backlight driver, which exports a
>> devm_backlight_aggregate_register_or_add() function. Drivers can call
>> this passing in an existing backlight-device (with its sysfs interface
>> disabled). This either creates a singleton /sys/class/backlight/aggregate
>> device, or adds the passed in backlight to the existing singleton instance
>> if it already exists.
>>
>> This new driver always exposes a range of 0-255 to userspace. This acts
>> as a proxie for any backlight-devices registered to be part of
>> the aggregate, forwarding any brightness set calls to all backlights,
>> scaled to their actual range. For reads this will report the last set
>> brightness value (starting with the value of the first registered
>> backlight-device).
>>
>> 3. Add a new nvidia_wmi_ec_and_native type to drivers/acpi/video_detect.c
>> for both DMI quirks and commandline handling.
>>
> 
> So by default both the native and GPU drivers would register a "normal"
> backlight handler, and if the "both" quirk is set (or if requested via
> kernel command line) they'll register with the aggregate device?

Yes.

> Would it make sense to make this more generic, with a parameter which
> can be set via command line or quirks for which backlight devices to
> aggregate? And then maybe instead of a new "nvidia_wmi_ec_and_native"
> backlight type in video_detect.c, it could be called "aggregate" or
> something else along those lines, used in combination with the list of
> backlight types to aggregate.

Maybe, I think for now just nvidia_wmi_ec_and_native should be fine,
code wise the aggregrate device I have in mind should already be
generic.

The problem is how to make the glue code generic and I don't immediately
see a nice way to do this. If you want to take a shot at making this
more generic I certainly won't stop you though.

But if that turns out to be complicated I think we can just go with
nvidia_wmi_ec_and_native for now.


> Have we seen systems where both the iGPU and dGPU register their own
> native handlers?

Yes this is quite normal on hybrid GPU systems. Desktop environments,
e.g. GNOME even have special handling to detect which GPU is active
in this case. Native backlight devices use the internal panel
drm-connector as parent (IIRC) and GNOME picks the first native
backlight where the parent's drm-connector "status" sysfs property
reports "connected". This only works for static dGPU / iGPU selection
but under Linux that is the norm.

> I vaguely recall seeing such a system, but I do not
> keep careful notes about this sort of thing, so I'm not certain. If
> there are indeed such systems, then "native" might not be specific
> enough, and it may be necessary to explicitly name backlight drivers
> individually in order to aggregate them.

The idea would be to aggregate nvidia-wmi-ec + both native backlight
drivers into a single entity.

This is also necessary for the case where it seems that which GPU
is driving the display automatically switches when going from AC
<-> battery. Desktop environments seem to survive this by seeing
unplug of one eDP panel and plug-in of the other. Doing (reverse)
prime for sending rendered buffers to the GPU which now has
the panel, while keeping rendering on the GPU it was already on.

That is there was this one laptop which needed nvidia-wmi-ec when
on AC and native when on battery which I interpret as which GPU
drives the eDP panel automatically switching.

(I cannot find the exact bug report I'm afraid).

Either way I believe we've seen all cases of needing either
the iGPU and/or the dGPU the native driver even though
the nvidia-wmi-ec detection says it should be used, so I belive
we should just aggregate all 3.

> 
>>
>> 4. Modify acpi_video_backlight_use_native() to also return true if
>> the __acpi_video_get_backlight_type() call there returns the new
>> acpi_backlight_nvidia_wmi_ec_and_native.
> 
>> 5. Add a new devm_backlight_device_register_native() helper which
>> calls __acpi_video_get_backlight_type(true, NULL) and if that returns
>> the new nvidia_wmi_ec_and_native type then registers the passed in
>> backlight with the flag to not register a sysfs class interface and
>> then on success calls the new devm_backlight_aggregate_register_or_add()
>> with the just registered backlight device; and if the returned type
>> instead is acpi_backlight_native register the passed in backlight
>> normally through devm_backlight_device_register()
>>
>> 5. Modify the i915 and amdgpu drivers to use the new
>> devm_backlight_device_register_native() helper. Since this new helper
>> checks the backlight-type itself, drop acpi_video_backlight_use_native()
>> checks *if* the registration is the only thing guarded by that check.
>>
>> 6. drivers/platform/x86/nvidia-wmi-ec-backlight.c to not return
>> early from probe when acpi_video_get_backlight_type() returns
>> the new nvidia_wmi_ec_and_native type and for that type make it
>> registers its backlight with the flag to not register a sysfs class
>> interface and then on success calls the new
>> devm_backlight_aggregate_register_or_add().
>>
> 
> There still isn't anything tying a particular sysfs backlight interface
> node to a specific display panel, right?

There is in the form of the parent (for native backlights) see
how GNOME deals with having 2 native backlight providers on older
hybrid-gfx setups. There is no such thing for other backlight providers
though.

> Is there a plan to eventually
> support this? How would this interact with that plan? I'm just a little
> worried about designing ourselves into a corner that makes things harder
> to untangle individual devices later if the need arises.

Yes there is:

https://lore.kernel.org/dri-devel/20261119-superm1-backlight-property-v12-0-89d5217d3618@amd.com/

to add a property to control the backlight on the drm_connector object.

ATM this only deals with native backlight support, but the plan is to extend
this to also support older backlight methods like the acpi_video and
laptop vendor specific methods. See my reply to an older version:

https://lore.kernel.org/dri-devel/3566a1c5-c273-4928-9a07-56064c0936f0@oss.qualcomm.com/

Since we won't know if native backlight control will actually work in
the nvida-wmi-ec case, the plan would be for the drm-connector
property in this case to go through the aggregator backlight device
instead of it directly controlling the native backlight, so in that case
things should work fine as it is just another userspace API to get to
the aggregator backlight device.

Regards,

Hans

