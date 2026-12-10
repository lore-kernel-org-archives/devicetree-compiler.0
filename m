Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924294;
	b=nZYJVzVxxSwzCDK1RU18vii+RT/QtVo0+tTm3Pbt55BUKW1Yt7lurGLg+G29fGmEMg8+
	 udvkXTw41JXpXG4yzNcFY50d7PTm6gIAM6Q4aiNe88YI78wi+vFFRd+xNPTNIYtCxwgu6
	 crruH3+ELeFnQp8E93dL9tA6AIgmtEtv6agAox7Rq+cLpKhqH9BAmA9oH1BNJor5f4HAi
	 47G7FEI5mgRWWTu9e7vsToO2JQCwbHvNzrBf1VWltxxmr9AV/HHxmSmOAAey0NtHMTSW1
	 pd+DSkrFQpbOcubl3x/4haNxa9kHrxXPf30xIi0keVkP97HzNj0j1+R3cUt4opV+RUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924294;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FcehTf7Gih+XF4uEg55siEzubR7QoryfAYdzOKwlHwY=;
	b=jbZgG4/JIxyvtHjXyIEC6nzZAjWz+ttQV+aYPo9cQvZfGc3SfFf3GLqgOAIzMxnvr8mv
	 +l7PGf3fO3fcmq2FHo7Y1vtLsSuQBaSpXdSVRzDWAgbqhv1KZDkjv8Iu+8RZypXdyf12N
	 3O+pCM4b1OCsiCBBn4xbfrBZVk5myNG6SC7Q9D2DQOZIWe19WzihrAoWJeonRR5JrW3so
	 iE8v+L3QkMbUYyO55XZkMxJmdhf79ii2CzwLfXkU1BUBYlOUGX8kZUII/NZtgarH3q3fI
	 9jyASxmAfz3pIkI8QE+K7DbcqeD5THaCr4gW8kTRn679uEh49claD5a63oAhabB00eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cxNRsKPM;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140C5606A31A;
	Thu, 10 Dec 2026 17:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cxNRsKPM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 93B584E41959;
	Thu, 10 Dec 2026 17:38:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5498460861;
	Thu, 10 Dec 2026 17:38:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 173BA11ED131A;
	Thu, 10 Dec 2026 18:38:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796924290; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FcehTf7Gih+XF4uEg55siEzubR7QoryfAYdzOKwlHwY=;
	b=cxNRsKPMeDrWcTq01nkZht9QoX6Js+jICK3SrjSCEPkEiF2S9bpGpaWzrQe3QlDxf3sLLB
	kn5ETzVCb73CZ8aARxKXwPEwzSIZ1Doh9pdy4ntqXhXkfnBUG5rBMRnQcS4D1JUQDfyqTR
	/oBKHrtfea8PRwDdY0jiUasuT6UTxbK7qnUv9NHjwjQbhZ1uDZEOZXovbdMwjw9SYbRrog
	9Z7u7yybAB1vuGMvTHW5FEostbnUiPPkklA6yT/UbgmpyBjdNhBAdnHpZYCXHzjINGP7/m
	Jubo2IQtXsfD6K8ZLDV1Smh6f9mkejZ18oNlDwEWrZjyBW28bcKAr5fa+omWoQ==
Date: Thu, 10 Dec 2026 18:38:01 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>, David Gibson
 <david@gibson.dropbear.id.au>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>,
 Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org,
 devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon
 device-trees
Message-ID: <20261210183801.247a46d1@bootlin.com>
In-Reply-To: <20261210164033.645863-1-r.mereu.kernel@arduino.cc>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
	<20261210164033.645863-1-r.mereu.kernel@arduino.cc>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Riccardo, Kieran, David,

+To Kieran

On Thu, 10 Dec 2026 17:40:31 +0100
Riccardo Mereu <r.mereu.kernel@arduino.cc> wrote:

> Hi Herve, all,
> 
> A data point from a user of this series.
> 
> We use addons for camera modules on two Arduino boards, the UNO Q
> (QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
> that adds its camera connectors to the stock mainline dtb and exports
> the same symbols for every connector: connector, conn_i2c, conn_csi,
> conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
> IMX577, IMX296, OV9281) then applies to any connector of either board
> with fdtaddon -t /<connector>. This works on both boards.

Realy nice!

Kieran, "The future" you said when talking about addons at ELCE.

Hum, even if the "future" is not fully completed, it has started :)

> 
> The one piece missing was carrying /export/ symbols through
> fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
> so the exports of the connectors overlay never reached the merged
> tree. I added that on top of RFC v2 (2 commits, with a test that runs
> fdtoverlay and then fdtaddon):
> 
>   https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883
> 
> I know v3 will change the implementation a lot; I'm happy to port this
> on top of it and to test v3 on these boards.

Yes indeed, I am working on the v3.

Once done and sent, I will be happy to help you in rebasing your modifications
on top of the v3 if you need it.

Thanks a lot for this feedback and your tests with cameras.

David, I think Riccardo's use case makes sense in overlays and will be 
probably a must have feature when support for addon is available in libfd/dtc.

Best regards,
Hervé
