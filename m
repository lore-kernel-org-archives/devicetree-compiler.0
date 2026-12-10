Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920847;
	b=upMC/P9nP8bH/cIr1lVw0fpHQRMdfRoSmfadiy1cXrF0Vg7e98B1uz22mjn3QLPt08bu
	 oOugERYiIH7AmICxehJTNs1HFd4E2u+t026cnWVmWEh69Jyab6B705/OtpfOiQ1nOTAjP
	 i7Dt9AVr0oEDhhh0UxUyVwsh9em8F0XoIO809+YJUnpTLvevm2ERhwcfLvETQr+8DLb3m
	 e0iwsKvRF2CIhr8EUw7qanXgLXCDgFYVgYvG0UFJYVnjqmMlhUZv1Wh7PiI66DCfqAIDr
	 GKl22T13oVHpGA4LgRFmDEitcKxaLgLXRBo9GjyFQuaSYuc/cBwoHHodpiQYhkfasFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
	b=QyDJd/hwjfCxzhEw2xyFqBaF/lybnMzHHnmBjqXnD3ncwdZaazLY2moIB9p58ZrMnlIq
	 kqh5lsu3UsV89+w0vqO48uH1Cew0wWJkKzegYCB1cSDnWSpzHAhLIA5Mt8WD8OtvDHGrS
	 QaZ+eg8UavGpW8Y/hnVXV25qJlfPRdxzMfA1r/J4Zv21P/Ynwkde1naIoAfI/hGhEZzgP
	 W9bY2tP1YVErT0GY50Dz0BPDvub3DE2UiqzhuZivobhcT+I9RJLnc/WTKll14emQCJ/Nb
	 wUvvWFeHHpFI1o+B2BnLOQY3/vF6C1QXS6tZ6CRbEblEzbCgCV/yjIWg15afoREeLcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EED606A325
	for <devicetree-compiler@vger.kernel.org>; Thu, 10 Dec 2026 16:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EED606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so17886805e9.2
        for <devicetree-compiler@vger.kernel.org>; Thu, 10 Dec 2026 08:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796920845; x=1797525645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=RTEvZZ1XH45tCTY9wnvI94nsoXO1rEHwX8SXET8JPCvvMZY5pFGD1na/QfY3hrzapK
         tkeDDuhA2JgD90MBIJAaGcWHXn+FnbjOt0ESWcywVZ6k4d4NEaC8f6p8/DJw6KMKURBf
         TMxkRz1vetMIQGF1OsCfbnKnBEj/Ze7MLRpj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920845; x=1797525645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=CZdGX9Z1oGCkRmEg7W0NYrOPxkNptcB8da5w8q1xZZ0FNIJAD5ZjO1JCO7AUuuyNIg
         CplhtXX/S2PufXiUnyFL6eZltV5tyPYJ+e1yfrfsmZ3fBJUG+XZPAU0ryG5fcJtlznPH
         iZOSo07f4FBe+lelaWRjAp1mMly8HkI6rQq6whKqpIRMCgcDHdTekF0hSFxZIINVzzPm
         vh2KMme1iO2e8n+H2qnYivGi1IMy4C9QAlIP1664kMiRHSXts+Vpk2kvB0LQEFOYXMOq
         6OSL9Kr+b76AJjxdPJp9Yk+gcfLNaxBl3yKq37SXxXJUQSxyV/urnNQ2X7CIKor8uuBh
         YDWg==
X-Forwarded-Encrypted: i=1; AL+hErGHkp1r5AIGByAMZL2bLqtCciNfi5apP5aQ9HbJRxcHCaoeVDtLN8iYloT4EQd9J6KsCA2wcQW9fSsPlikFzh1aajwl@vger.kernel.org
X-Gm-Message-State: APuU4Z/WCfBysJhwZBVH3BWn5MDQh+UtuZcdTfN4MxgQ/vaZeKz1X+du
	gjY3x5E8dBTnlTYoqKqNL8QLXUkkRI6NGiD2gROzral6Jkczhb7IrNwqJt0VCeqi0Io=
X-Gm-Gg: AZFdTZcXcETklqax3AWyFDYA8rVrgO0FAE6pfh6d+jQxxE52nAr0IdFz0zrBIXvxTHx
	8ka2z1ofau4/8ZBF77ZGYzO4V8OwDaCsPAItdjs5G8jZsctP3FOBoj8zyMB5JOwGim9Eb4Y5/L5
	09BIqe9me8MuSXSLEMgyDd1gjn4q4PLl1xy+5ib9oJmHwOlPFjUBt5+cn/gO0XIAQHGdcMmscl3
	a34GHfKAVh5ODubMxZg69pPcsLP+STIRSdU1l2R4leFcsqNSd4S30HVKqpBmmYwN9S49Kd6UybU
	zpOzLPexJoqZ64NuecePmtEcc/d/Z90ZQAyhkf9wx/+Y8cv+Xg0Jkyj80Sg2ocxp8lfFLCFqToc
	plN8mx20JevWLofuTEhY54Z5DyWQJR63f6e8knDp1I+jbcDk2GhMagGjxdDDbMTQnQ/dDoPA94/
	qhiIGzdRaVaHlah99nK+InJMxvg9uyzsf7Faxm+72hsz2rw82kw3jYpHRolpvi9LlhUbtntCl4c
	vaOUTHDy04owv9lMHV/e7USd7Hxxl65SdBiH43dFXwbbe8PJ67tSbzO7E/xtsFS7L2rawc2zmG7
	RawibJL/e7GlaZuaWQwCC7bBsJAQMd/HIN6MSziFXxLkiwwWrU9Pk1mL7gBI3sY=
X-Received: by 2002:a05:600c:c167:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc0ed48430mr115311085e9.14.1796920844728;
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2729944dsm1124515e9.5.2026.12.10.08.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	l.rinaldi@arduino.cc,
	David Gibson <david@gibson.dropbear.id.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	David Lechner <dlechner@baylibre.com>,
	Ayush Singh <ayush@beagleboard.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Hui Pu <hui.pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	devicetree-compiler@vger.kernel.org,
	devicetree@vger.kernel.org,
	devicetree-spec@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
Date: Thu, 10 Dec 2026 17:40:31 +0100
Message-ID: <20261210164033.645863-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260826094950.1088288-1-herve.codina@bootlin.com>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Herve, all,

A data point from a user of this series.

We use addons for camera modules on two Arduino boards, the UNO Q
(QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
that adds its camera connectors to the stock mainline dtb and exports
the same symbols for every connector: connector, conn_i2c, conn_csi,
conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
IMX577, IMX296, OV9281) then applies to any connector of either board
with fdtaddon -t /<connector>. This works on both boards.

The one piece missing was carrying /export/ symbols through
fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
so the exports of the connectors overlay never reached the merged
tree. I added that on top of RFC v2 (2 commits, with a test that runs
fdtoverlay and then fdtaddon):

  https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883

I know v3 will change the implementation a lot; I'm happy to port this
on top of it and to test v3 on these boards.

Thanks,
Riccardo
