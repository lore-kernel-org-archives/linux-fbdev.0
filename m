Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678800;
	b=dn42wLCT0BqP/vJ2fgF9z7u4STXUzLcEw4nySGvu/AVErOD8JaQJ9ecGPCIUvrZUmAVk
	 B3Au6G6nTk98bON8D1huNH5vmomQ7hEA2bO+wh9o/5TdSlcbMB0F2gY6GMxlunLAwUG5K
	 PzYngVQAK1QRISGJDqZC67d6vsIgyvnqiVnOgOUOVVBU1TheC2S0GAFjvPgt1/B8+OScD
	 79XljZfKhZzYRDDcJAFYW8H+4MZDewraExjXXiWrEjP3l94VVWMc+LjLrRtjzfkv6eV1D
	 fId8cKzS7n9fyqeeUpA93/S+lvYiXgbEstmQQE/OOfbENAhy4fhSvsNhmCcM1p4RK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=4gl9Ee3KhNZT9Kuw7AlrCNA2LjyrhZt0iM+XnNH2DGqcjzQBzfUiv6IrAStUYn5recKz
	 orwtKEjEeTpV3T/dMAcdnSAHY7ZGf1hXTpH9K5OM1LGH+ckAoQ9BjxkzelYmVMBSq/Xi4
	 TnVytkT6G/fdPqrKSD9Kk3vlbe6GHVqg7m+7pYY/wBtUXgIRkItFxHcJDp0VWRGP24smR
	 mR4eh9B6cjumFPQLubANIFlUWI1VmHnYMWGXckluus8wcY/LWxl9yhVO8XiRAohbM7fs7
	 vEHIWK8URRHWVE5Vn4wDznMpEGx5jGhUZ4tbOEf4GqV6Tgn3ou5ptceTZThoHn6OfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ok+jIe/Y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayOeWbXH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0B0606A696
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0B0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ok+jIe/Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ayOeWbXH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u0sd426279
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=Ok+jIe/YTuCcLJsA
	gXWM2upAofl05nKLMCv4eJPB+UGX6CTHvhpdsnq0pTzswirR50LG9ggKjmrgRsi6
	n8oWXoPV8L95CdNHFqNTLeXatdWLli7IaZOqxRVa5aCLgcReQZq9x8VdETl7zSJG
	EGsLp56BalAkKYnSj6NFKtkCiMsaxJZvy3mYziMoT+T9Opee4eAwRyx+SlG32abQ
	+rjZN1XuCmP1xK0N3IX1DwLK1LHYVsFMbsNSOOrQFRE2DLJnLYn6hXUbTlwLeu5u
	pf2eEViD7YRw9vfOi9vr3UE7SmRLZy1912PrOa6SUf17uUjlnFFxJN3LLioec0Gc
	V1WNYw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrry48-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:19 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so662582685a.1
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 03:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678798; x=1798283598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=ayOeWbXHYm21FPQZ4a2uM+R+oRjCIQXFFYDTuds8vLV+Kfhr4yc4bkLYsj8f6Ys38+
         43Uv8K0a8TjJnVe+PkoPLIzLx6Ak52a/pNck6Bv/fNKJbZUnC63/T+gry7+km5Nraj7k
         ApVKh4EnUxjIcV3E4yJuqSpFjnVvfSX5H639I+s6Ti2Nvo1FUOxVIX25imSrJZ7zm3bn
         0tPQfJ8HHGJM1F0HHt8VKLzQabArJncTJ+P8nG8ZoqwBISD8dDcikzIS4rH/i1xECVRz
         vb3yQVFF5RDpOm57nKEA8zjIr50S2ND4rWhjFW6hu0U6YR6tmX1ACYkHMvvNuj4b+kVX
         RVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678798; x=1798283598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=bzDttHqUGnS7WYkpYcRkQ0tGLuVj/UebTPXckoXSWGwYyI+HuggWBce8WGSTF/MydI
         YDupp+n2hf4j6rE3t6IkkjN4jAtoFkPVyIAeQ6an5L+5lKro/wZgWtqshXd7u40p9zPR
         xUUjobw1MJkvAP/ynHCFBUsHfnF0whA+wm7XfwzcV88NqiftRSxmKp0IlrMqh/eDJXYU
         pqpfBpkvMrqFpIdL74jl0Ko10GZw1OxvqAIZRAP2v6NSKc31SKNdr56DjvuA4A8/Irna
         AjDgGsrHKMjd5dF2sErBWH44/K64PPZnqZVrVrBEUwZLiXyaEhKWVrfaEejSwrZsyqxt
         Qoyw==
X-Forwarded-Encrypted: i=1; AL+hErF+0IgFf5oBwuBz4jPEos0Eh2MEQbntfeNrto1qLFdCtEWs6BEk5Cws/aRlpb175LeYndNSIJyYid5soQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENBcBbs4Vc9rLjozXA7dvA/QXNUeaoazSoBHD2F+iKPk2HPgXo
	BbwtLxk6wr+iyxA0i4HnXMr5hfHsBzy2yR5nd60eVOPS8XW2bo+rJLe/A2hPBw54cHmTY/SIFyH
	3fJv2bIoSXAdJXRa1jc4/ug4qw/j7IQ+msMHLdG7qgkoi5JuaGjffuI+CPadtHgPY0w==
X-Gm-Gg: AZFdTZfVR95Mu6b2lJm6SigmVqH3xEFLji1lO3hFXsVI4KYaZNwO+8Y2deLUkXpmihG
	o2tMeaV32XtPf6zW3a8rym7ihK78fIvQi7ChE6QNGRQlKI6weDhSnGBDviPR8uxSG9Cby7s1ffk
	M9Abc/QEZJsE6Nin0sU1uUjRq0BdjOa2Pa8rmd64R6R2HLtCaeTLTYhjvyFOZOOQwHNMMRyB8Te
	V1rijUqnAg6H5hJ/yNGKD5Ji6zQ9aVawk+KbnDNa8/Z255iS+IaEiZGV1gheaGAUG52bZGe5ZIZ
	ehVlRQBnOOlbl9btzVxvGrlfQKltjJAIWo8FXkokKMTVCtg0RQBGxMy9/ArJ7ZFOabrdOOHMljW
	8Oa+vBwG044XpLpNlAeqdFNKKllnF4jq30p45QeHRG4HEv7BMyhuMaASUnbj6xDSzHt+XEoO4pr
	vxBisKkQvh1iCFBEL0EAM8m4L9xhFkfb0FjL22JvjWTah2zxAHH6O0OleLDlUXofGllHItwakb
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150361785a.71.1797678798068;
        Sat, 19 Dec 2026 03:13:18 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150357985a.71.1797678797583;
        Sat, 19 Dec 2026 03:13:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:01 +0200
Subject: [PATCH v4 5/6] arm64: dts: qcom: sm8150: add MDSS reset
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-5-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2h5tMY25nVsWrjrOtqebcYv3TZ+DR/rD2Dnkcx++a
 8l6+GFLJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmIuPJ/j9ioqPI6QQ2Nftf
 T6yiV2s7XHljxvcg+1jCfRUud/fyKIu+G0kzDa+9DF2quX7xQYmlrF0Flq9vTPNn11uqeLCO5dq
 q+aovQx6kh6TfX7IrVPw+kx3/v/tct356LFFhS9PznmCh9pZ19sd1nBPXBYkkax49sFwswkymtL
 UiL9A51pJPWyBiBrOUuPDHDPvjf2LCMhaF3BXc1Ft0ro9LS0950zfZY9I5JSozr35I9NtqUbRjc
 vppBz5fn6gLzypTF88z945x7bp4TOR4ycx7ri/3cHVPPv7XN+7SD78lESfiRKKq49a+XqJ8W3/p
 XqYz6u5hgYx8gjqhbtGGn12XTn9deaVQ5ZblzmORrf91AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyrx4viCWNupZ
 D7vN99P0T0rzsMEWp/ymAyTdxhMPrBCnxxVDS7FdT1iPks44MgcNqKZGld6X3Hd1Y/GmpnSPUF0
 m6EPShd4zvj21GroDAEmFko9FXg5gxKhRLcArHRM3Iuzq55GGq+mFUhLMFiN5Xs97LjDIAc96HW
 OMkiOHzTtLVo/uaT2mUXMDY+zPSkvOslDxndFlIaMBQOXwf93MLKw9fYh9aqNhbco9yPW3FN2fl
 rgwd8d+aBF13o0KBUt1sCDr1O/2l6+j6jHWzVGPzwAPG57CeWPi68evuJHsXAwIDcIEbaNFYkCu
 5syZhlRKvTjXl7lOjCwwsWT4VHUiS3hK3r6kU5ddhfaoHtb7vx1XU77O8lm8JbLk5cAahWVdsp1
 uchtWC8uhvwuX95XzXgDk2gO5JSJRXtXskcunHre9nB/PODZePSpSWQnZGgAohwt0dQyg//t/WN
 Z4BtHmj4jZS9rYM70oA==
X-Proofpoint-GUID: T-9LRNERKadgmJPOuzcRtvwjXTBNNQpG
X-Proofpoint-ORIG-GUID: T-9LRNERKadgmJPOuzcRtvwjXTBNNQpG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6o2I9GKbHZ9E
 I2XMtw3kt8KDhmITGSoBl1qYkEAHO+9CQxaIt+VcunF3BoRiIklnDPYjwGeiR6GAz1WvfmbdsIb
 Oh4RSrtfe+TOQCl/5e0kDKxC/pP0ul0=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b2666cf cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

