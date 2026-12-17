Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548055;
	b=HywLScCBvJLiUgQCOdKBqBLs98O27z1D1mHJ+rM6akKnj34rbhkMoQcfZCWZkofXjsJY
	 V25OVLWFhtCy+k5HNr1wliCIBEZ291ds8oy7tDKSzMP1eVhv1m7Yf6vCveGWh1Emm9kl/
	 V2FQD+zJ+yjLBLYXB+TcS7v5ICrkSkLFe1DDFtbDCyUNJ+U1TmTTKWJiJIpvk6g+zCZT1
	 ONf99TeBfQ9frBGY1bN5SpJr6TDAow34k2ZME4YCGfmyh7HXERpfXylAAotyV2+9pwJv6
	 u5/mDnRPDJVvuFC0X6bcfd5iAHtdDQ7zURGTrqoWrY6hLk8qOa8EApVdNtaJfGFhgWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
	b=iwdlN3Oz+7rTLEB7EJemuvvKbm8rGwg3pLIK1nQUz4S9c3U7uPVzgLwS5etwACVtXX5s
	 yWghxC2qEeogT6a5YVcLQ7el+Kon9bYk9B7ZoUOhYNhJVF3H3JRbjB45ivK1NcnSL2nHA
	 rDjRRMq7b+HxTDI7ZgPGTyHNbcGeRQH3pbHF92hTEInjRMd7r039nOCnXiRrEk2G+ifmj
	 KNCj+BrUlsbkmA4J/lWio/M4/Qqc2VfzVlcSZjhHtCEZ9Uk24LO3gJWojPWtbp6uZLVqj
	 BKUwReLM2CYYVVLg3p7N292GieMQJQZA380bGjWsf+VuXKY4ttD+YHb5sQmz0GPFmRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC399606A334
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC399606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kzALZpww
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso1832967a12.3
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 14:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548053; cv=none;
        d=google.com; s=arc-20260327;
        b=P3NikTsFjNFB9ggr0pkLmwNYNGDcIplvSQI/vODu3VrmjdXrxC30Q7XuIv3tAETobs
         TT7oxUiel1UgyvR9HufJHOVuSjYjIf67V99sIrerLEQm6i7S4STz/9zKWriQI9QZNVsl
         ZdVxLk7LdzgoB7fbj/IVU2CTtut+qHjzg8n+MCnf4DUOm5LpLFeROX89L3OXsm+fre6b
         izYAgvt78aLsnlalBgGgw9PS0s1q/plgOnk5+jpfi1UuxjVdk+qIFmSEC0lLcr1aK86D
         +O7KdWSgRQZRpMsqWzK6+p/0ZpVjVXbfDuQum1BfLHzNbwZGZFQwMqqaDza8F+x2szTH
         Y6Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        fh=38LFRjacn6+bbujwcdqaNoBb/dQJWldqHKQQLC2Hu4U=;
        b=eReo2pmJe0N+3g3pEuGfDafyK/aBHKUZCvhFC/Mia9KmN6/Iv8JSyG7m57n5Q2d24E
         qm8/bKRIktA4cFIJvJd2oHPlIPzj/qjwWgGp2by3eYotS5WXevZHicn35fpgFFOCeLbk
         1nySVcscSBzykheuQ3exeiG1fX+U2omr24HmQY+b82Crwvwa2CTiMm4NdwMQf9MEKBnk
         Atg3booiRpSYfuOn1UpaoaaNjJldKo/6nyzACd5BgVojNaRgo4KLs/KORmb0RgXApor9
         jtqja71Fv2GXsjG3nPstZrNlZRqaySmEmKTGr8U1JbuBanwT3pmFFshxghVAwoHyefmr
         JsVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548053; x=1798152853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=kzALZpwwX2igAdhmegk95uU/kbEZK4jB+c+aHgu6eBW/EgD5CHFZ82oZQK1yEeSiBw
         /k+WLySBsVXw+EUCWzm1wUWMqehXlGEQKL2OwbgzkQf5UF65EKldg561mWi41ozitFJj
         WW76zoAbUjR44NECFYB03nK2y96bwsn/L/nQ0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548053; x=1798152853;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vf5ilQtCEfGCKktnFGUc1lwFyJC8IhbDi/cGu1sSCEQ=;
        b=fVfUQJqI+UH4oHm+1Arof2UrcGaC5qzPegWAKUWqKf2g0taiFboAdYgZ+AcIFvEL+s
         AY+ZmiLbVt9/uy9JwCXDBgtyJ+5EhgcKuL8Hy/TWghfHkPNAX4AVadEb9v/CRQGEIYLG
         gtqYZrKUzkaGMkLlX9JkhPKeZ6QSzk3ewmPqN4yjfQDh1Q3Ajg8OzGQC9N5Vzje+A3bf
         GcleDtdbcccG9GVCn41clZt2R/ihz3x3GQBBoCrQgfVjC1K+crYeV87ovhIAs/2eqmiO
         jzmiNDy03lug1onMNtCBzssnCWVn34SSagWl+UPdpOIyZJT+Q2mWqeG0wS/LyZoQqEs8
         YF7w==
X-Gm-Message-State: AB4q+uGUrr7Ok2OSXO0f3hcv7Eo5xXmDYt1PvyHn/YAWEPby+HJCwsJf
	Qaw23xxD6eNODBMxv8T9OD24x5EVZPMVjz2t3eOAELCbcKBnYyyZt0oBuXW3rlPqrDdemyw7D5t
	DRZ1aFymSoBja/HfnxN5vBXHzMOpUfzV/O+n9SUK1
X-Gm-Gg: AZFdTZfyXai/gf0qGMAl5IwPin7NyIvLy7GU2q64mKrLlBCcndamPojMof98AS2dI0v
	7WLukMp715TTgtf+RWCNlaDknxHpwYQtek/tg68eAaAQXxfBWGjTT0o4ew9synPtSQrewWbd7x4
	EAvalA/AjeRyuKAoKxlxY1z0JvKVwrs+Ebmdm/m9HvJaNWLLnMguRsazCnun0AIfIGDbQKasQ2E
	5uPF8aZoF0naGDx9P99AaK57Ja/cXE8UgNE4UjLvV3ahO0QUlugSFRmrBDsRR+4aJNNsc/smfeI
	JlGWIjf2djFD5Yn8TFW3JgPysHCeKHtL1UUZHwQ1gPcx1mslQMKZajGzASshI2Oy2m7Z5Gh7AS7
	0jlQ+koEj5uqHZQlWQq1YJqlTbHSL+q80smoc693tapy1i7+EbC72mhY5zWBnC6cAaTKDfRzuVs
	AzQfeZN28Y2p+ldINIlg==
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr1511266a12.22.1797548053191; Thu, 17 Dec 2026
 14:54:13 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:54:12 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:21 -0600
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.1.Ic9a4337a7740a76d78fb68d3763d36a35a3231a0@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 14:54:11 -0800
X-Gm-Features: Aa3M54pJZCC0ag0hyH4iy9iVosEW507lPr8ue9MK0YEuFj0Kc-FnAlynzA6OmNU
Message-ID: <CAFLszThFiowUkcT+oxF_jjMVYcEhjBWqqea1YspBaGAQi42Pjw@mail.gmail.com>
Subject: Re: [RFC PATCH v2 1/5] kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	David Sterba <dsterba@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	Nick Terrell <terrelln@fb.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Document FIT_COMPRESSION and FIT_DECOMPOSE_DTBS
>
> `FIT_COMPRESSION` and `FIT_DECOMPOSE_DTBS` can be passed on the `make`
> command line when building `image.fit` (see `cmd_fit` in
> `scripts/Makefile.lib`), but neither variable was documented in
> `Documentation/kbuild/kbuild.rst` or mentioned in
> `arch/arm64/Makefile`'s `make help` output.
>
> Document both variables before adding new FIT Kbuild variables.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst | 12 ++++++++++++
>  arch/arm64/Makefile             |  1 +
>  2 files changed, 13 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
