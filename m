Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078916;
	b=Zubal7FjyVB4ouXwuvfaMMyMmmLVHDf0co7QmqwbSc8rPpHZtqT6v51eQm49WM+LsMFj
	 qSR+zBtRGk8YJfxqHr/WM1QsT/xINq6cQ3/gR8r9b+B/4DkSkWctqAIxZliWWzeIi2d2R
	 oUcVXD3dVtfHPGRamfoFnjHfvc8xlR2XFEEae5slu27Hs0VfWMSXRIfU48hQ7LCsov8y+
	 dh/BIqVyCQP7naicgNwNzw+DvThrhaDeZwf683Saau3Nc+HOLYLdbYpY4ixrLmufFhBBg
	 XvDDpvd8eJEPhuFHMj54MoYCoLH4dpWNVtEUFtAHWYgT/kzdurrYniGZb4x/rE/OK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
	b=xerwFTXFM2zgtTlAQXfGcTFrK8gz2DB5iHen0GKvGLEb0vTSFtJDOClE+BcK8aX+0COj
	 5Fk09gIlChP+Wba2AuoSJVP14M3cOgo4ftDZdl4M8g3de6/v53weD88/ByQh2kEk9sU1/
	 diWf3zxM/GlVNa+wQqaVHjnamjCvk6xo29UfS+VvfqD1X8rsEzx18mm79QWCYFespW0VZ
	 pAsz0J3n/pO+CvC3XpaZkvqiFBeFj+NwoixzNJpcpW2z6DJfy+pbHYIxHd375e/E6xlNR
	 PTq//S2v3aBs2ASlPwoNHcotqLmBTQlwjAA3AvL+eZaTmBNMJZ06Zs6CrNNPPewcLNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EktCZAkQ;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754DF606A31A
	for <Devicetree-compiler@vger.kernel.org>; Mon, 30 Nov 2026 22:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EktCZAkQ
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2022391066b.1
        for <Devicetree-compiler@vger.kernel.org>; Mon, 30 Nov 2026 14:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796078915; x=1796683715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=EktCZAkQDpbLBiKzAn4QIWVePcOrmTboZI7izAUI7SZ9u74kLVmsWSU/11M/sobnPz
         JxoejDbx1hHpFhSYk/1UcKdt5nJtCrwDpzlTI9j9MXqdOiJ3qUQ0N4MEMQyLARYbYBAe
         ppgDBrBHkQm6DI98478pfksogscaOXZLKY0J4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078915; x=1796683715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=ugjhuX+KG0NJMk6hI22zzBvL41n/uScBHNQIk1Z/mK45qDnq1sVjmReGr/LhlFXBjb
         VarFzim14e10fXWCfb1xpYTv/btIXOiVGUSwxQfLCr/EaqfzQymknwv4jLHlpnd9IbGX
         KgkGc+7bwQz6AgVhFKKjZyKJYO1+euChzlh0VBtNn7RWziO3lbDX3+N3Yps5PJ1ii4P9
         t4hTOY6o1x3rDAd9IcOg2MKQ88S5YiEyXIFJI6mH8AmyhlnASy1GXuMYKgYEGBrt2Dfu
         YlFxTnzSBzQPPDLryse9o8CdkRsezZrMGIwdVXS72PucTZFb4zIExmFm0hquJsdIyRSF
         jg+A==
X-Gm-Message-State: APuU4Z/lacbvGk/2X5Dgvz+mrZKwCEWama9UrUgBbKwP24YQUOBzoNuX
	2m8jjbDNea6OETBBHDu3oW3LGICazE5VHOHRx564/UCs9++hLMuqE/EANx4NRDciLe+pzF/ePRm
	HSf/iraN7
X-Gm-Gg: AZFdTZcbDvY/6dsol5jPDm/gGGfUEWJAxhZv2GibWr/3DgvpDiB8S4mWAlCrP7ANHLZ
	KkVnlHiHojBJL9p6/TyrJIJoT50xKHcTqBlSZ1s5Cibl/WcLqE4PmpKb/p4US7i2oEAKKX/Y0bo
	GdXVwT55RmVd/Ulv4tX9FY9Y2GTylZm03mTqu66GEvGaszZ4IoAc1d9yhJxUUEUI9He4XWDdWuw
	A9ZMm1hE9imBG95JtKdskpZDsTnyAPRE4i4yULzFwoVT0G2idBbk38nP4Cg1zyvnzsv6IuaOgMd
	s51kB+LCRGpXdBVnu5IgNND1xseuUw6iYNw5eZkfpH6BFm7sfLXK0iCIdDiptHCWpkr0YjjrBpm
	zAwGiHpetyqfjJBajn1nTrku8VLmco7yTK5+os4Gj23njg8bknBTTflJw4toezvKV07/lWSeF71
	/k9FBe65yjZoLbpvVnx3kjG2lVcxZEheWWnW0gzR6xf09GSFw0U+MQ9skvgRRFOjOBxmrN4xrNC
	+I5aCIHDd+FBIexFASRjV9sXc+UZlxImiGxhAHEzV7UZddo18ivfjs+M8UepM7VmG6El1sWyJYs
	+GJ5KyrwYQj4vcV6SbWGBVeNOTSdwn8FfQgp/MV0hCs4nupCVvMYhBZWQr0buLSfrQRE
X-Received: by 2002:a17:907:3dac:b0:c51:9b3f:454 with SMTP id a640c23a62f3a-c519b3f096bmr1639823366b.18.1796078914895;
        Mon, 30 Nov 2026 14:48:34 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00232sm1226110766b.12.2026.11.30.14.48.32
        for <Devicetree-compiler@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:48:33 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-490d59c3edaso7590327f8f.1
        for <Devicetree-compiler@vger.kernel.org>; Mon, 30 Nov 2026 14:48:32 -0800 (PST)
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr87878471f8f.27.1796078911753; Mon, 30 Nov 2026
 14:48:31 -0800 (PST)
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
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid> <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
In-Reply-To: <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:48:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
X-Gm-Features: Aa3M54oVtwFpV1BjmhnosWdZKgkOLNAKOr7D5qThX-H3WY7nrZl05pl_ud2TjQU
Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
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

Konrad,

On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> > Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> > SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> > FIT image to be built with:
> >
> >   make \
> >     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >     FIT_COMPRESSION=3Dlz4 \
> >     FIT_FACTOR_DTBS=3D1 \
> >     image.fit
> >
> > Having an in-tree `.fitconfig` configuration file for Trogdor produces =
a
> > FIT image matching what downstream ChromeOS build scripts
> > programmatically generate, makes it easy to use `fdtfactor` on the
> > Trogdor kernel image, serves as a template for future Chromebooks (whic=
h
> > could encode board/SKU matching metadata in configuration match subnode=
s
> > rather than combinatorial `compatible` strings), and helps community
> > users building upstream kernels for `sc7180-trogdor` devices.
> >
> > Signed-off-by: Douglas Anderson <dianders@chromium.org>
> > ---
>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for the Ack! One thing I just realized is that I messed up and
totally disregarded Michal's feedback from v1 [1], where he said:

> I would consider in this case to put it to any folder. There are a lot of
> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO b=
etter
> structure.

I don't have a strong opinion either way. Do you? If I put it in a
sub-folder, do you have an opinion of what you'd like it called?

Thanks!


[1] https://lore.kernel.org/r/fed9a5f3-8da5-4755-b75f-5f9ef22b4388@amd.com/
