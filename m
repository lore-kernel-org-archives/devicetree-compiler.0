Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=uebVXYW2rg5b8wSL3TfDJxxYQgLX3VTEAmGp6vyCGusLSEmDMTGKpRJO83GW1FwjcLdk
	 bAA3G3Omc16+7yFkAhxr9ndJBz9rczt7tuKV8uAcuF252RL/PJ+i1nReWBzeo0DBEBS8s
	 9htS+zs1b7MI1rBIrID2Wne14/BRdBcCQDvu2qhb0h3nZLbf9+sRaKQor48Itxs1c14al
	 K12ZXH7Q9CYQ0VaHnOfboly4GbvfUQ6tbc4helIYv1KCsJMa6yWKM4VzRRKMwp8ECvt03
	 WAjLW/dakmNtjUtvwGXv6SHRLTqA+QSXU72JpqdFIJV7huBJ08DfJucJwPJTXrqXyAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=aSXfo0qKbO+rgj6lrc5NclpYD8GeC+OS7ccjepJw4kIoyZPb6wG14zQwbASZWWk4Bpq5
	 AkqSk+9l0L7mcVAN2eWrRs4+kriHMyO3qtfWssz8EpPvpca8THK3HYYLJZZnj+HStmmCC
	 Y08200POgqgFZmDJjjsaSTg3lAiVjhlMqQzhzEGcSXPP7Bi+zmSwfZkX7ggvINj/tA/Sk
	 yq5bR8krNr056t4r8/JM6lB3HAYrwHz18w7ZrkF/sWXdZGwpmnieAbaXUgsKeesrOq4pJ
	 IEYCu+XNbW2e2uRNTCd7+7UKpoP9zCp1un86j5vRTnkVHhXVs5zfPv71pI7nQ6hpR2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E468606A331
	for <Devicetree-compiler@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E468606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3088015a12.0
        for <Devicetree-compiler@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=r1io6HCU791b3NShjIZiLOYFlr7RkofU4Aw78p/b+Iizm/JVq17bQ1rXeNh/Lsql2n
         0DRnuibITJnz9TQfjBfRiF72kqM+4PQ01MY+Nz1T+fnCSarfiNiLv4B5xZHvH4PHaK2j
         Zr/PS6k2zhnPCubs1PSIv2ep9jnfifodwy+tmQtf2/pTAKXdkYE4s9O0dekaDnYHEdIP
         QFeEpL+MmQyEMPdz5ZvytSMMuTiIVmPlcAkDJozp50l3sMczUDxFT2BcU7Z+wL/w1m9K
         249prGLqOoyAhkQzt0YvpGSuYs3y9T9YzH6rVtMD1/chUnrHRUfLLtZeVSDwatRQ175i
         LbMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=oE1ig9Hi3ZLYwFez2Tyc+n+hOQExIRnpFipsaDUXXUU=;
        b=dFsV9ShSUC/TsIL9HYvGEc8yXgzzj7+e5/tFNv+EZNL8I4ADTPedjpvn0AjMGpKdfM
         K68PtBZNZQZoiz0czWpz6LDzK3/IHHo+YOQGnxWByJmfpfmHW68L+ETMEtoQXK9wkAGC
         C63JfWosXkr+hzXwWHuYJRCNW5m0iQKel254Sh4Zt6gRA4338UU5Of5vMMrwcIDF+BA2
         vub8aoPiFdkaYNPUv7IUaPR4L9f0ZDEqzoZq27AjHfZUdYcMwXzRqx2Y4521vS02tHHl
         IaCyppzBqyXlx2m0ZGc3AJJURKLJmoq8rkZ9aFdzGvUMCxc9rpHPDYZvTgDCw11rLllK
         ck9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=MdYlXCHW9MoQtt7jnGg+lmLLb7VeJEvfHv2wY9/E8GUpOXnpvI0wJ5Lg7lT4zpqoUv
         ULfmH4cMattVXQm30BvSDsYi/JRRuDJOdMq5llJv+9GghvL8ruQDNVuZWQGkxjNhqIX3
         pURa6c4cRjrMv+Y+0hEvNPweH4yEtL6kaEqE6Avff44spOR8ujIDus7loYpPShqaUaaF
         jJeYhOQqTax+PTJ0QxCG0gPPdOJ4OQxoR6SxUIo6+rHjwCsOn8egG3DLr6WLKYtg7FRJ
         p/Y0qf405u1rI4bR6GuZZvP8AxcUBrgnUznLNpGnUZANi9nVuXjMKCrxBfLozWyPzCCO
         Bsqw==
X-Gm-Message-State: AB4q+uFYQzopuPxgDl4Yqx1/aFWUtO2iM+mlw1BqmziDmGkNssoyZFyh
	o2ChebfBUCnsjZf4A0uBxUXVEjba5mS1q7ujFpZGc+x921BHm6rYMJVFYBIzZ+MhXGJx25TxlUG
	dxLh1uDMA/LVkcBevgETXo729cR6gHZ4MQFYgOyAO
X-Gm-Gg: AZFdTZelXNwhmIZoEnVX1tY0WxrSds0V4IWIVL8foU06jPe8JyVPkq9bb+MUageDzgm
	XLqf0dyaQmOSf+wY8Vj9IG/3JEBlXgcGtcrSr6AS/oA4wVEeUQzaAY/rA5RduhyNwiBzpuM/S4r
	Lm8iA745d/YGioUF4TkyuSEWQIkcgypHlf1QXYXcqplBiYNKmpzEw00ED4AETBXvrw6uxdW9jqu
	a+zE5nmqaWfmg0JP+I6D7tseCRH3gJezsTRNrDMggPTSVHj+ew3CwqP4MteY3ctq65osM3rSoUX
	P0byUOk30nl23XOXNqf4AukD2hf2jltJPeBdO91RiWF6ko8vdBDtMweJuRQ6uraWa740GvAAC48
	Yk5Ool9/+W6Pkkl/7YzwGzSBtH//uGOx4FMPP2prvRxuH7t8aSlVoSr2Fm2TV3PPu/3ICLrt4vs
	OzFvAX6xXDiq3/yjJs
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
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
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
