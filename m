Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276858;
	b=WxMMgMO7TT1ceC9KBG3+qD4V9kXKO2sgICvGVAdD5i7MWVKNS9AQUY7Gjw1JG4hfXQS3
	 OH3O7V4cMZBsFn4/7icn2S8/7CXqgns1Jlop38SdIN9Ap/9bca6aBELataLf21B15SPMX
	 e/V1fG33oJxjJFzEP17A/ywmN8kl5UjXVCx+jNobcZ1OpCmQVFiiDGs46YNbWQy4MHLg5
	 Hq5k517su7gWBhY/6mA1NJRct7Gt0BqdhydULWl2zvfahAJlsSPFBBT9cQF/8OTUvnTmR
	 GgIXwvWIRf0Nkuk4DAsHfzb5KQg40QDaP5IWO9MXQwCEaFrdCtiE5O4S2g1g+8JUAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
	b=3fwnlJ0ZAkWVA/DmG5Tecm+jFLfg/7FYWPsQ/wPThUDVjZt/RudryTnkN6+kVPWjGW2E
	 7Dm0hJk1nuS1PlcH8grnLbkHLal/quZKWhZnDhkK6obBRe1U6uYSoAxa9saz8HFb2gX0r
	 7xAwcJtuWvJvsUCF3J0FhbR3UPKQt3LSiNKxCqHwN2dKVjbz5wDHXOJI3s87swmDXfrL1
	 2wACWcq4OTV3VzbK0XaG/ghlgES1j8qj+hy55PQcqqA775i9qMum24lS/Tyjg5seXxUi6
	 hYxWb97ZGnBzZGL12qsDvA5wN+MCJF5r1Dkd32Pn9ko077kTU6U/h1K3+9JfhseCgjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fuWCvYPI;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D2F606A31D
	for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 19:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=fuWCvYPI
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a574bffso629141366b.3
        for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 11:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276857; x=1797881657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=fuWCvYPI2ZxOZq9vANyzrRDfUqivHbJ7ZYxZCtL+1dnemNcj7BakoUlTOYdt5TNeYo
         eH7K5clJ/UXFx5fLQS0+MMiL2ZpOBMQUB9cMWDLl+MdXSxn7fr2cJssGSkSqmsG1QnHF
         RJ+2J7L3UV2BF8688iVgLty+uhUZaENo/yJUw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276857; x=1797881657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccgd3xeDU4sGa0BbGyvjmEdbBC/zDTHQvJvxV01zqwg=;
        b=vkpYbm8Lzd33Jn7SujsHjXCy4zofYSmNtrSOdpeyJCKkmVKNbpaLMVKRo2ZY2eaTKj
         a5qDCsXjR+nsDWNAbh6JWfJ3O+EG/HsKyXj6XJ0EKweigb1zAlAnj3y4i81sjt1/z1wa
         VkVOwwq+Re6j0VSCEg7NIAiSjAeKJL1zFZS+XkE6d6M48kTJetqn1QlcuGE6vO0L69KZ
         dhvGEZYdrBtMhhLeCZP6NZzD4Bz7wxAmpkGZJdmGI14ulMqwz04Av2I4YhKSNLeydQCT
         FRSsorjtmM3MxojYMk7YJ9vgI9Or19QoVZThHIi3S1zVjlAEV+vdOK/ouJ7olWgIsQF9
         6hpA==
X-Gm-Message-State: AB4q+uHIoWtF0u+9XAeEhDJEcRDdv3OJ1/6t1vqMDIkn7aRSYQ0MWsD4
	ihofbI6YVZynpJk/5C8HmFrQOODNbGs74TnuednL7GSNzWEF2pbk04t5phzRMJoSE/B2Go7OtlM
	35+B1/pl6
X-Gm-Gg: AZFdTZfTH2NC14MvulKMCBTTYfpu7ISEvMajc1DbumRw4IAzt3UpH0VrFEK93Yp5sIm
	YtiqreOAfage1MvoRtD3VfwS0YdH1jUDsJlzgMHJH4apJePimbhyPTn8MT6R6ZhlnjkpAGvJURW
	2LAUAL730ow5bAxX+aGzgtzYUJheiiyaVRbIorHnFwymvGjkjzqkk+Sq+pj+9/Y/gWhLH2Bd94s
	qfeodzkvnq98RbdoD0kGvK9PCwWN1S2W2PzDPWEuYCuZbQMpDYYNCuupP84Bl119L+5ZF6EiyAi
	m6xYPDN2gTleoT7DuFV29lbK4OAF1Los3fJEPgIx5dDbT3LMP5t9A5B6IsAUrUgK+taLnOiqAM4
	d1Mu0z4PWm1AVD+mIBVSc8SV6/KBaZCGxQwPf5VQqXkfloZWrS7RXThElyXLEIdIziKBothwvze
	spTLmrHeAxyQcdC9tLcIqf1yB6I7Z/Pt7lCCBhNJBj33nwRQgn+XE55DvPAA/L7IzxBKNJhhu3o
	HIbdOZCy2p11Rdku2G6R93/qlWR0eD/dbI/RjrDI4TFet7eVq4fYjuE7PNID0RXYMp+29Lu9gKL
	RPVuD7XS6RFFmje7HL2pHmSqy6cS7ZHC+0Zjm4IHCIBGkxEidbTY1BTzA6y4eX7iJ/h8hk1M/dW
	//mxv3mOVvx/BjYnGfKpSoDbouBItS5r6o1Q=
X-Received: by 2002:a17:906:730d:b0:c50:5275:fb97 with SMTP id a640c23a62f3a-c55f3a02c1cmr420692266b.47.1797276856643;
        Mon, 14 Dec 2026 11:34:16 -0800 (PST)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com. [209.85.128.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789332sm220217566b.21.2026.12.14.11.34.16
        for <Devicetree-compiler@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:34:16 -0800 (PST)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so24701385e9.2
        for <Devicetree-compiler@vger.kernel.org>; Mon, 14 Dec 2026 11:34:16 -0800 (PST)
X-Received: by 2002:a05:600c:3555:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bc368d7d8cmr133315315e9.33.1797276855513; Mon, 14 Dec 2026
 11:34:15 -0800 (PST)
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com> <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
In-Reply-To: <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:34:04 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
X-Gm-Features: Aa3M54qLFlXygDDfycul28r4LuP86Th__IWaoE5lGRQZ9LD0MItJYWt3pne2V-M
Message-ID: <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Dec 14, 2026 at 3:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:48 PM, Doug Anderson wrote:
> > Konrad,
> >
> > On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> >>
> >> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> >>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> >>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> >>> FIT image to be built with:
> >>>
> >>>   make \
> >>>     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >>>     FIT_COMPRESSION=3Dlz4 \
> >>>     FIT_FACTOR_DTBS=3D1 \
> >>>     image.fit
> >>>
> >>> Having an in-tree `.fitconfig` configuration file for Trogdor produce=
s a
> >>> FIT image matching what downstream ChromeOS build scripts
> >>> programmatically generate, makes it easy to use `fdtfactor` on the
> >>> Trogdor kernel image, serves as a template for future Chromebooks (wh=
ich
> >>> could encode board/SKU matching metadata in configuration match subno=
des
> >>> rather than combinatorial `compatible` strings), and helps community
> >>> users building upstream kernels for `sc7180-trogdor` devices.
> >>>
> >>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
> >>> ---
> >>
> >> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > Thanks for the Ack! One thing I just realized is that I messed up and
> > totally disregarded Michal's feedback from v1 [1], where he said:
> >
> >> I would consider in this case to put it to any folder. There are a lot=
 of
> >> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMH=
O better
> >> structure.
> >
> > I don't have a strong opinion either way. Do you? If I put it in a
> > sub-folder, do you have an opinion of what you'd like it called?
>
> I'm not quite sure what's the subfolder supposed to do here - just
> hold the ITS file?

I think so? Maybe Michal would want to clarify?

-Doug
