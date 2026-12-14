Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246824;
	b=uZFpAcNdPaW/GInCChGH//czp+tPuSbF+fWt3NXIoBwHAPOqSKawVTuFXMRo62zKM1BI
	 WxiQicBIQc7QnpWSlIurg8rfp4MVaJ9jqb7zAWdX0jf8lk6p+GOTRi9tY6zgd0B0Cgmgl
	 nhqqOyvBtJzu5elcx3mGmP6qRIpTwZskBdqdOjzce2GSWQSqm+OQ4SOfQpaPdMHpDtUOv
	 jarfwK2KIEmZfi6I93qL2CQA865RmUxiNQhD8G+qC0WmRGZZvjmQg6+4L0+Fr9BBEb7Cm
	 FDP1cH0VhF31vXE19Y1B0+/fFqZJ2wMiWZxYymaN1f4jbSkqrjiCRV33dHYDl3DfA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
	b=LybiUffdmATbhcpbP8W01ZSgHveuaovQoo2CxT23Mj2ZfDSJV0HOSUwiAKyoQ+us7XvG
	 VxFFhiF5tLwbFiSTnsuvIPVg4heC2bP3V+LPWU7tqTFuha/rCY6tF+AeZAfVkkksPor8y
	 HvoWYsclCjq8Skp1BJXiPYVquxfVAA/W91e7OJNO3mIO1NYv63vpXW8vx9MbRzs7ApSK6
	 nsjG2eRtmUXGmKP6bhxRXmHuPhoJ43pHVFx1v6YJdkMjQtFn9GfxM7paGmKd5WXBCZKHd
	 Rlmm9yLcCeJ+V86SVn4cLwwoHrkQRmKsMwsOMMazdYXdR5EFbBRTZvsaHPrMn5FKnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIjVrMM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD10606A6A7
	for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD10606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kp9VZ8Ha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLIjVrMM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6i4726443
	for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 11:13:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=; b=kp9VZ8HabGxDZRuS
	CJ6kwK5YIZwTwAcnpSt6ToZeJ8B1MynaSX1wOgPpHbmbZPLZrl1tyHNE0ZP+hyBU
	sJ5tF7pEpv28pvr/6zbVITl+0dOJX/G6EiukmmQykyWo4eZncKs7eoCo3qysAWpk
	DtXDQhmf+2svW/Z3XfBxGybz39TojfGxnYFpkrzWmR3qsPWw8d0ktYzI802z7Rhr
	mWO6hOmCCxY8P86UmDFCs/ahDtTUsc+tUw0B1VGLn3eCZo2tdiPwL+rkGm9djOLS
	wKoYPNMLPaljC7uBBtNH6600EHd9swzH8UKagHyQ80LuBvLsM2C8X5sWZy+WxhKo
	Zv95RA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgksq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 11:13:40 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f039dba81eso52434e0c.1
        for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 03:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246820; x=1797851620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=OLIjVrMMbfKyHv2RX54dhaxS3KWnzy3S4+87jfhozvFWVavPgGCBorrlbiGR7YgM1G
         ZZ4AiFssoDDSkN97zbjKXdsj+8NmKKvazgzTHRIux/LhnKJPoRIq9NkyXLn/+Ya/ALa9
         J8SXgsacLoyCLkamQpB3p6lNbNnWw6JcZrSpc7HKMGjdFlbnBKDF8WIE8JyPqidzxwcD
         tXaMp0/zpew9syJakqjv0oUNsrQn+OI9TpL9ighy1t4UmLB+n/oBKHdA0cC/D7VhlnbC
         Ji3ahuGYkfUUq2/49nEgam7S+b2TDhzMFfAsHOZmDtmLrrjXeLEIPeMWcJb7Pp4+/wvd
         t5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246820; x=1797851620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr2D6hDT0Olo8ILy1egZLE+GSjMdgw6qtBJ3N5YK/A4=;
        b=N8LJRjAr0t+/YOlql4XsQuMubVk1s+41v+BjjOEXwvtQP1s1oLMeajiLf/cfRR98kU
         qrK+9b7b4aI4DTg1dLFyoa2C7yQmkliKg5JTcgpihhcRcvomANY+NrC7cPY1zc2EFXwL
         0E/7G/E5hTKSalgvDwmQeiEQ3n73f2QhEW74zZ9BtRfM3DE/LlNENWZzgfqNx7uRW662
         Y+ZXQXFjAGImha0xlyCuz0ZPnssQ3jY+zlg1bupystiak/LAMTWWP2u+BA6vMb9Nk46D
         MT7BrpGSaYEE4cXNZ/nUFea3YGOP3B0g/Mm7cwuAR4hWimW0lvzyDNt5ZVDnyjZ4oB0b
         TDYw==
X-Gm-Message-State: AB4q+uGIHysHK282/JLgRhWMFGqtUXtKzMX7mKKVqRnLPFXg5YgoA/R0
	SEbnivmQAnp7Tfb5nBih9AOIUq5kXndX4pz06XRYQHfnJ11TdyIeRNWVa4iLavX0kiskOhG8phV
	Wlhryujnb/3mcBG6/ZjYc6L6P5n9XIQ/jiUdJzd3BuSgQIacEu6KWV+wEGbVv2PDAUA3kRCEGha
	s4
X-Gm-Gg: AZFdTZciVww6WuyUXJMS4Cc8998sISa52JKd9Ovp5InbAiUQVjVOb+SI+NyDqW43eq7
	tjdsqo1hiy4p++RdkdlwZSUf8E43cOp/LGXFsLkEWnsGAGKb1t6Sh93GcLnaQ6x7wYNMGeEiIY9
	jUbdURHslvwuMnqkmvrSN6OL3PazYpL4xixGOonQ8shJK+8aoq1tOPoipWpvq6pUOf7oUWZqVXZ
	XyJ081VkzhGLzDy7b1gh6fHX/Az+ppSfOAa+x45JTnd048hP8cf794twKNsRFuKFamUMBzq4vwz
	zD+YuU2r0uFEI4k3nMPn+Lp8zTOXzGr20dz+Q/AlpCvJZm9CVMUiIz4S/mlpTlPC6QLHCus6E1Z
	1o9A7iNJKOXQtivcqDdyvaP0RY4zJ1GayUBhuo56ujbzClEcPiFJOguFBc93gwRSooX1mHC0=
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191112e0c.2.1797246820070;
        Mon, 14 Dec 2026 03:13:40 -0800 (PST)
X-Received: by 2002:a05:6122:c107:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f17c966a52mr3191093e0c.2.1797246819583;
        Mon, 14 Dec 2026 03:13:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm169988766b.52.2026.12.14.03.13.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:13:38 -0800 (PST)
Message-ID: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:13:36 +0100
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Doug Anderson <dianders@chromium.org>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX2oc2kmLGVqV+
 9YlpwMUUKVGq+ALEZ2ujocLVhueAnLvzteqdLVpACIyulbZzVZE2qiCJMpeJ0s4vkhoLjS58YY3
 hcq4GxJb6tHnTKS/hUu0zhI3TmHpqOL9HEM5+37/2r6B2drZZmvvtQVnl/zC5kAPxwGyj19Xavj
 iVjpVX5TUJeOLUmJ5UOZlkv4AbOKr/HI722VI2gV7HzHe9t5kigG5X51He6oAI+9YXp+ATM8FdG
 U1xcCPPn+JgUhZYmE/NrztxEcGFi/rKs+RIaj9oDko2jQQBgkHFqm4NF5/DDmJLjS1j39aG4y23
 tzE4BBp19HEQnASpHl5vTACvFZ0Bo9buPli5NmXzLn7ccnPc3fANH3nRZbSOYPc32KOYYP8UtX8
 IPTAm2bZA0EJbEP2gxCBlgfUhEzEhuibWTG/Vqw8WzROROnxLbAeZEqdMaeLL5Ud7QQag09TC24
 xLiGDTwwRM6xRffsi1Q==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fcf64 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=jDBUbZaDFEpTUDD5nVEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: S1-BPzkHql_V8r71elSZM2Tw7REHAJ-n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX6CHrxV52xjhF
 2c4kUA5TiOiiXRtUiPFzYDhOr940j0FNLWNntvDjLsUicV6PIfUrjTGahpbJyVd9Naq0qzpIDnA
 0FI+ICawUmyI9jNM/M5bc6rrXmqvbrY=
X-Proofpoint-GUID: S1-BPzkHql_V8r71elSZM2Tw7REHAJ-n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044

On 11/30/26 11:48 PM, Doug Anderson wrote:
> Konrad,
> 
> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>> FIT image to be built with:
>>>
>>>   make \
>>>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>     FIT_COMPRESSION=lz4 \
>>>     FIT_FACTOR_DTBS=1 \
>>>     image.fit
>>>
>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>> FIT image matching what downstream ChromeOS build scripts
>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>> could encode board/SKU matching metadata in configuration match subnodes
>>> rather than combinatorial `compatible` strings), and helps community
>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>
>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>> ---
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the Ack! One thing I just realized is that I messed up and
> totally disregarded Michal's feedback from v1 [1], where he said:
> 
>> I would consider in this case to put it to any folder. There are a lot of
>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>> structure.
> 
> I don't have a strong opinion either way. Do you? If I put it in a
> sub-folder, do you have an opinion of what you'd like it called?

I'm not quite sure what's the subfolder supposed to do here - just
hold the ITS file?

Konrad
