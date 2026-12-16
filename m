Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440149;
	b=g6GTh23s5ErtPDadYjo2Hw66FAq2RK0IjrZBAYTrCJBEG8wS//4bUAEWfatbhGPvUKEW
	 Ad5T0iJRW/uAxkx2Y/2i9i6MyxRFjcCGnzV6IBPxuRulCpbntp4Kmc79Ud9Cj+o9x/ZsL
	 vOrOIjIftXO/Xh19giRGkbBLG+YjHjA2U847aKnnr+40P9ZDjGAzzfs3lSAZG82AwFsQI
	 2TWfnH+4TEidfZabwzm5PVLBiggTL+aPhkf7BHJJo6DceHCreu8bMpnC9BgHB1boLywaH
	 zfbLLja9EaL419uJYYR4YtyZ1eBds30DcI0snG4tnUmzCxKBSiDLP+WJCSS89+WKV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440149;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Lk0fQYMT+t4xA6VhmygtMIhp/g9Hsw6H4+OeZ1NPx5s=;
	b=CujklbjNL1jb33vMjbyFzHhby7TDdycativ4TqzFjJwACm8Z2jsr67uwp05L6J3MFZXp
	 Z27D2AJEGtqwGFOEtwNQtnJEGmL+lX/J7rVTlzZ3fKZfzuAfwlERPu5sMhXZUsVckRl14
	 oZ46UuIBkzVY2HyUD8kllQJaXlVNY9BYvxAJqgeBzIcjq6gY/g8xJebR9bEEM6UoN0cXO
	 v3eWRxZmyLo03BFcHs4ZBS+E1XAwFbL+B41ePxHc/cAuecW0vxGBZkameSaBCP5FBEwfK
	 k5iLCx5U3wY2lcoURyYqFNAxnXEcqFTdvA0V/xvyWPo4bj8o7Z8YEij/5voww7NnJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=duiJWcxJ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F55606A327;
	Wed, 16 Dec 2026 16:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F55606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=duiJWcxJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 76A724E419EC;
	Wed, 16 Dec 2026 16:55:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48DF360887;
	Wed, 16 Dec 2026 16:55:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4BF5103C1CC6;
	Wed, 16 Dec 2026 17:55:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440142; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Lk0fQYMT+t4xA6VhmygtMIhp/g9Hsw6H4+OeZ1NPx5s=;
	b=duiJWcxJLvsn9sByPyWjls56vTZFhdijN/B8JgbQKAyiB2Ay/TFEd1t6PzwsL/DFx8fyAl
	IIHDD9oVyAb5rsBu9x3fS/b/W0BQI+aWfwMKtmtchELDClsGWQDV/skmcVhWKsAhf8fzFA
	dTxlMfemyL6Z+Y29OF+mIi67INcRnOSgVNXGr6lad3M+ExI3C410w5FQpsHzX+UBxqg72v
	PiDDY8KJCEagoMRnd3bsb/6KfcSnomMV3wpob04sn3D+T8kcBYfVdaj9nfiQHVLg5UF03w
	k9f+Gm4CevLA5v5eilbSul7maTig5rnwrScPtxHrUdJfsWnGl7Rs6nICS/T7vQ==
Date: Wed, 16 Dec 2026 17:55:33 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: David Gibson <david@gibson.dropbear.id.au>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Laurent Pinchart
 <laurent.pinchart@ideasonboard.com>, Kieran Bingham
 <kieran.bingham@ideasonboard.com>, Frank Li <Frank.Li@nxp.com>, David
 Lechner <dlechner@baylibre.com>, Ayush Singh <ayush@beagleboard.org>, Geert
 Uytterhoeven <geert@linux-m68k.org>, devicetree-compiler@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree-spec@vger.kernel.org, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray
 <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v4 06/22] dtc: Skip possible FDT_NOP before the root
 node and before FDT_END tag
Message-ID: <20261216175533.661a1b99@bootlin.com>
In-Reply-To: <ayDYtQFfs3CGWVs5@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
	<20261126112239.636284-7-herve.codina@bootlin.com>
	<ayDYtQFfs3CGWVs5@gractus.seuss>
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

Hi David,

On Tue, 15 Dec 2026 17:05:42 +1100
David Gibson <david@gibson.dropbear.id.au> wrote:

...

> > @@ -597,6 +597,11 @@ dtc_tests () {
> >      tree1_tests_rw dtc_tree1.test.dtb
> >      run_test dtbs_equal_ordered dtc_tree1.test.dtb test_tree1.dtb
> >  
> > +    # Check that FDT_NOP are well skipped and not present in the generated dtb  
> 
> Nit: either s/well/correctly/ or drop it entirely, "well skipped"
> reads strangely in English.

"well" will be dropped in the next iteration.

Best regards,
Hervé
