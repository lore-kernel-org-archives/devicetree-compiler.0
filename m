Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976124;
	b=wtM4C/vXxC22hcLOiAKOg7UXI83NKVmvCSl3McsDvuJHckucsriwkkMELww+3um0Dr6L
	 JrF0OJ7pJm5kL92GZA+mKWCbhMIwBuV+9MCLE2C6AZ3PFvBFgeXbNBVT9QWxspLZiMJqk
	 Ptd+5r4TphNGm/mZqtHQMmxWFRpMH2aD9ShvX7fsYYSIogHqc5jnyJIP36ziigVZx7EDf
	 Kx6420ewfZSwAtv52wzuaygSkY3lA79eCOD9n2X25d4BdAE0iZWNLDvdBd/G8w81bNpYW
	 59hef5b/yqSGrcvPwXyjTyBYTMqRdXRGVZKm5pNWMkeAPlOpbAo5svaDbhcps2GI6sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
	b=ZAmHgnjz2i6sqGEGYelD13GNpI8k6EfSMg6usUCrJ+7QTKgi+v8aNtmsLjE4C0rY1F8p
	 XLivfMYYUgYuExl9xjBrKKCFBApfPnTpKl5LXTSzkmcCWoMn1zZZf2HnDNo4Qx8biyom8
	 WE9Evvw4/AiL6eYGN+1MOz9SHXlGH+GCsPjcTLc0oyFXPReCbknwhElsuu4yjLdLRJ1pn
	 Z6JXHTiechKr0nRqn2pG5npLy0af1iWMfdLVwNWFLaJQodyaNPxXWgpOu8kFnaCQny8Nn
	 fzMjgelVtskoy+HGhYbSFZxF6FxbcQ1g0VSM8FuHyqWvxE7i3a/4QOw2AURNVq+Qx2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECBB606A31D
	for <devicetree-compiler@vger.kernel.org>; Fri, 11 Dec 2026 08:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso568597e87.3
        for <devicetree-compiler@vger.kernel.org>; Fri, 11 Dec 2026 00:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976121; cv=none;
        d=google.com; s=arc-20260327;
        b=NfIOC8xDZTOG70TdWcj6HhkSuAbjdccEdHaW8R7/c3s+AVRpziXPX4OD56tSeC8f24
         n58ggpxJpt5PvAOlul0Z4wlQl1CC9zd9WHOWl5ZUjMTRzhgdiQiWKjHF3FaVcO94/3jC
         DCZuHZstvn9mpZ5F+dMDUpREZWChrPnLi6U1a5qYlTMFbxmkTfd2KwWWCqvfYy+/1AUK
         ZJ8ErCkqNHiSui4t90AHCIQbESebmiNFKfkbuvcz2Up3iRGAGMBF0wYmFRSQyBES2tVc
         OCMOcOU4W6BGBCmQoPWHH+fNxcGGZY8vCoNHktKYoi0fOKUOKWuGauLM3fEq/JMJcpos
         yUFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        fh=/SXDI6PTVm33WV9jOVou8js3fHoj6zpa6o74z+SQrQ8=;
        b=IMfq1VlqHpi54jyM+1fIPJJCh6aV7IFaep1xPSPn14kHJRCTndLEAfQmlqKF+r9fRF
         XD4UkookgrJK97BxrwBA2Nkxc0kfYROR1J/6f4aBdK5ciQ0dYkor+Qn6DZHvZvmBw9ij
         WWfJYjq6iDw/VcyqmGJ96UMogHGuCpHmHgXoWwQVU9aC3oqAfs9coVAZhRaneGUo8pYb
         RpHb+iM9IY9No1DqzmL5Im+VehcOqXfeiW+MYQL1FDb2yUSer1FJG2RmaEbCW5JbgPD2
         y9codVuMKPThLmr/DTA4TYPcPGAF9lgeJzJI1QVVzUIFEH46qFsWTdS2pn58sq+Vlcxy
         Stbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796976121; x=1797580921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=Cuif6kQLslr9uS3VPLl/MoNgeci037tYhzv1RF3+x8mrHbmsqLEJD393A0Cc/CF51h
         Qzv75Gnu4aVAvO/zCQ/z4wnXscKe8L6ERw5V9PEJB0xolXjicgOAvceLQ+1fUieyH51S
         5qrBxtisP+pa8gTCXp5Xn/ZqhJp63abJkkNuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976121; x=1797580921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=PVZ91K5NTCC2cenIf0dM1f+KNUOUdATMA/mRmJdeSvDfw+yxSGOgyw0MC6Y9GmIsFD
         mXo76sRGgBthJdI3BXwGlFcmBM4qxnWQ/k6o3ELDYm9lit89M8pdFdiEE1OguGB1ehsI
         I3gvT72es93Zydl3xXznsyGbNlXJXDN60WzzLvNyd9pzOy92LRZkr9kbXso+6oEop8bb
         7438SCCoZrZzJk+jBxKqtR/IF2F7s5LyErH8m2cqNo/U54CsqapT7sgLNVmmzxUKSvTS
         vNWMY6B0R1bSXfLJo2e0lbecXURFEUoYuOUkWIP5ehk5XnYTxIyJteaCb9cq6WLEn/+W
         lRzg==
X-Forwarded-Encrypted: i=1; AL+hErFyYvpkcAJlGlOsOofUf8RiCLOn6mD26izFUG4lU/TAVdi3QfE5DAt++aYLFKGahAnrHh073AAswDAM66hi1lpxtfus@vger.kernel.org
X-Gm-Message-State: AB4q+uHxf1ltsx9rA0E5JPU+rgDX4VHIrFf4acEK9oCrETV3jJAzKaIs
	styno7NrIiTK+RNS2NGPveHf+7w62K6Nz3cJckh3PGH0E5C8AkU/ZS010fs8jct16EB+aaMoOwi
	332b1FimIahWO33WNLEdhRAX5Rydk4GSh6iJfqGL6uQ==
X-Gm-Gg: AZFdTZdrH0KiS98LbUcORd9IcaELaKN2EuhMgGyqMxk9czfHZ4bCpb8eh1+rtQpqs1l
	8Poz3PyD8T2SZrUputfXyNB2JGKeK3ZNeXjDDMOTnfVkopk4M+oQ27zHoA2wxGyx9cF4k36rTq8
	76f224N+gL51DWBuZOmtnFOWgGQQNFecZvcB6TlHCinnOx9SqmF+k5wqME023FgGZ0M+V2hR/is
	fRYr5VIqcu18X1CaFCbxLTl8cQDkhI+D9+Bvy5f4KNa4vhK4NZxtjS4VdrjTh0xQu/y1FIPqJ6y
	55nPFWPFhPLcoXO45FjQHjWn0wQSR/7pVhjqIqOSCb2za+qbc0rZqCglqwzR7EiaCEpyELivJWI
	jE8IJwvlgVg5MN4nyos17QXkhNnTdr0bNv2gZ
X-Received: by 2002:a05:6512:131d:b0:5c3:3614:c404 with SMTP id
 2adb3069b0e04-5c50556bf08mr426264e87.60.1796976121017; Fri, 11 Dec 2026
 00:02:01 -0800 (PST)
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
 <20261210164033.645863-1-r.mereu.kernel@arduino.cc> <20261210183801.247a46d1@bootlin.com>
 <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
In-Reply-To: <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
From: Riccardo Mereu Linux Kernel <r.mereu.kernel@arduino.cc>
Date: Fri, 11 Dec 2026 09:01:49 +0100
X-Gm-Features: Aa3M54rcO84gxf-PjC_wnKnAwwQDX2U2XYwKn9YBgnxvGf_hkZ_wcqCZdV2fw6c
Message-ID: <CAKA1JhbeyJ=fV4jEFQ+vBvmhLFpYgSUdQRkN4X7MeK79rOpr_w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: David Gibson <david@gibson.dropbear.id.au>, Herve Codina <herve.codina@bootlin.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>, 
	Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Hui Pu <hui.pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org, 
	devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
>
> Well - I guess I should share what I have worked on too.
>
>  - https://git.ideasonboard.com/camera/dt-overlays/pulls/25
>
> I got stuck for a while with things not compiling, but that pr now has a
> compiling dt-addon for the imx708, but I haven't got as far as testing
> on hardware or applying yet.
>
> I was going to try to integrate more module examples and try out on a
> combination of boards.
>
> Looks like Riccardo has beaten me to doing the UnoQ ones!
>
> But that's very interesting. I have an UnoQ in my board farm so I can
> test and support on there too.
>
> Riccardo, I'd love to see your work in progress and build with you
> instead of in parallel!
>
> Is it public ?

HI Kieran!
Warning! It's still a work in progress.
Here my repos
https://github.com/arduino/arduino-device-tree-overlays/tree/addons
https://github.com/SuMere/dtc/commits/overlay-exports-gh

feel free to send PRs.

> Kieran

[...]
