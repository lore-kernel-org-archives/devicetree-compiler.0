Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521316;
	b=l5jQVMcIS+pRPpmoYruOJQGtyjSYX7X7N1fx31OBN3oY40Fm8yT8/q8kt8mkJ4QNuzlw
	 kiRDDaNTzeqLPJUGNWbbSJ8yVXfh0Yfov7etkMluiiwcMQ+QhmRg3prCaDoA1DSR/yLzn
	 wPIyoZ63mcBzuhVF1ZYSqFYOgDArTmMsZks2DUELPk8VBSRIGj9uwPmQbQiZXLrFDPlel
	 xkzrgAA9k27gExG08/jV8H03pFZuJzNDRGMe3HubnTCw4T1rXPbUr/04YGvEWaUu7JT0T
	 DTE68BWfJPvpCYZgpW7BeCb2cznzRMc2SHAtK8zHQPVtU6698bEjEyEppuvsgYu8M6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
	b=vJ9gpf+FU5wyj1l45cjmAK6JmkO0/P6AtgvYwd3JH6hq+R69jUrGXamzBCJ4YxbiNBsa
	 lFuAcjcRFy+GuWQiLQvtSUDW7BR7hsrVnFSnPHmNJjDM87zGUAiGyWcKe69HpghPZICTL
	 CLVCa1CqdRUYlXlSu2bpC3cT6YlI/7w/Qq6vO/RbdNSFm6HTd6eMC+6sk8wdzj+UnM4zR
	 85Not4Fbz2gsRf8WmTvrmWwTeVATbci/QjX9MztbSi4SXW6ONWU/QRUE9LXC/FAN1cF9a
	 2Hkd9eQvRyY2C1Y8dIm82UTCpZxQQb3pj1JZpd+3SX7F7ALU1123FUzMSBJ6zpX4riA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GmmPNiqK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2535606A32F
	for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 15:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2535606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=GmmPNiqK
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-89d6bd67045so413034b3a.0
        for <Devicetree-compiler@vger.kernel.org>; Thu, 17 Dec 2026 07:28:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521315; cv=none;
        d=google.com; s=arc-20260327;
        b=ELzZtSCKBOWcVYm2XqxDXJPy+R5UGnFmYfVTyPoZpHEmq0WhehSRG6+/8MUOH/4Pn3
         k8JVbZ7gWJ6lxJNQeITkbuMorY9SmbV25oFceuSTWLt5yItj2nqnq/AOc6/FbL/jlXJr
         4lL7aIXebrTD1XfeDb9vdpjM46cxRDRrWSRe5dgeYzZDNfwNfTlrxA548yk6Fm/LHZSN
         zCFcd94gs0gTyhHlBFsFCAMzkvA5KPc2zLk9mKFc7bWMJHZeNfpIGQtzPjXwNwfB0Qrf
         OBSxNRgcn+LIuL3SEogfQgEX8evQ+jO0S0m55DASB4waBmGHQbTukHxZ30BkpLZc5FHd
         /tcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        fh=+lTa2Mn8eBk9a1EVqShtBsAjNAQWqSaKKo+3pzHzQYM=;
        b=WU5W+SAqo2W2TAEaEuZBuNet1H5BOGj/DKh/qUhcV0LkkwG93HapDVYxossogmiJ95
         O/kquDY9ueXqKfoETLnJv072R4N4/EiEsNVY0PPP9gSJiaLo3USqX+dacatDM8WTvWqf
         HNYQiyKxl504Mq2oOgRbyQoamGjEt6aNkziEwLHjmz64vbZsWD1B+ztI6w56Mp/yKnfG
         c1TPCkFh+leNZVRfzIHIs1KpxNDZZrc1EFvQmjwjCWJVEEH4Kfq983TMtzQjCCqLY0eu
         KAlpGp3wiULxFfard55rKqlh/w/RnTrk96d12ykkl9tBzFDtLvqA1S4j8s4k95hUm8L5
         XxKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521315; x=1798126115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        b=GmmPNiqKorr/7dNLSyGuW8JeA6aOk2V5CiH4VnlRocQS4q/eniFovK6X3O2eTD2PEJ
         ycItvEDOdcwCZenfzjnGm9xFfeM+d7w/W9It1rNROZZSqd2ni+tXeXP3WIrXzA5Eo0d9
         mVmtIWdjbivT2D54VmvjS2urrrDvkw1oagWVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521315; x=1798126115;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p60A3V2xbA+nx90JZq9WcBDZ/12U5rzA3XZIGfgqxAE=;
        b=fAoHAeAVdHT1TgZD0yTz2Lo+bD71hIHSQ9vPW1OITemh0mKrrsUop1SR1+YxgdwiEj
         xJHxZlUr2aeAuik6G0UQK3oSrb0cRc2FA4DjcQVSGS0UkAsfCEylNBEGHdssSxEd/g8b
         S9hCiISaIxKIwbAXJqC+obMEHA5atJKpuCpZ5SOQrY/sVJmtSrYtM2QlzxFaQc9wBLsD
         l3s8KWw9Doagvu/oZXgm0SSpW55thqML6JLmJPQ/dCVp+mKy/g9D3qguZoSWXUvLGEtt
         AmEGnlWJ/loCdBYJqWbkNgy8MPy0tLrjKf8Rj6V/HjgHE5wfUaOSD9fNS5a0POcz+BJY
         A4zw==
X-Gm-Message-State: AB4q+uHR0ZI+ipNwdYFm4y52znhLLwrKtI9M/BHJ5BdoZn/7X5oqt9iR
	W31ohPKJrTfm2sQFixmLzgGobCfiNiQwgKm5GiPLc6E490PAHVKO1kW1EN7n6GfAkinqzHt+1tL
	5isHUUngfYQmsI7YXniLFu63Ve3FL2WndPufFB7EZ
X-Gm-Gg: AZFdTZd+hq9QQiK3Tul37ld7w4PzRdtfttRrjUfnDsu4D17Gz0n7sVzCGdQ5V29LQ5i
	EAVCIRk0D759Z8JZ4ykZiz04HvzhgMmcip/QLrn/qjRrFVgJ1S2FPUcg8auak7nEN97YszmPj7f
	cQArea07S72YwbD1tL/uZGtLduO1H60KOKM6DTw4ZTC8i6arq51vkmlmKLtxeRvJNeyCk1ezr0c
	oStGgeo+2GWESpegV2/n6a0coOJNtocGWowWLUfN+e4n3TGxZqoiyy6aC1p/6+OtRJMqepvVSn7
	/dv5g58/VyVPu3j+Q8eC6ipSZy41xt64RfhkIc+SyqwoHHYZxk65Y8gxW/sI+5YuSPQADMXNIvK
	EYgUI19uFet4N7ZJmdZe+lpL9cUxn/e21sGQ8UNWEGBEmMuRXa06TrmdnlfaTTcxJaSTTDcJB4p
	KEJJJAmGXUAw2Eh3cB
X-Received: by 2002:a05:6a00:66e7:b0:8f2:2638:b7ad with SMTP id
 d2e1a72fcca58-8f22638bad2mr21922b3a.14.1797521315256; Thu, 17 Dec 2026
 07:28:35 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:31 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:30 -0800
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-9-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-9-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:31 -0800
X-Gm-Features: Aa3M54q6EWQHbtOsuePIZY5XO-sa8N6MuG-0sRp9-lh_PGpNlcDg9TCSvoMq_XU
Message-ID: <CAFLszTiVSpJKYhfXe6Nw_DcQ_PwG6Xjqsme_CY0NGAVVTA_ePw@mail.gmail.com>
Subject: Re: [PATCH v5 8/8] fdtfactor: Parallelize blob compression and decompression
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> fdtfactor: Parallelize blob compression and decompression
>
> When factoring dozens or hundreds of compressed DTBs (either standalone
> with `-C` or inside a compiled FIT with `-F`), running `gzip`, `lzma`,
> `xz`, or external `lz4` processes sequentially spends several seconds
> compressing and decompressing blobs one at a time.
>
> Because Python's `zlib` and `_lzma` C extensions and `subprocess.run()`
> for `lz4` all release the GIL, add a small `_map_blobs()` helper using
> `concurrent.futures.ThreadPoolExecutor` to decompress input blobs and
> compress output base/overlay blobs across worker threads in
> deterministic input order whenever multiple compressed blobs are
> processed. Now that `factor_dtb_files()` also reads and decompresses
> input blobs up front, drop the unused `fdt is None` path from
> `ParsedDtb.__init__()` and make `fdt` a required argument.
>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  fdtfactor | 149 ++++++++++++++++++++++++++++++++++++++++++++------------------
>  1 file changed, 107 insertions(+), 42 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
