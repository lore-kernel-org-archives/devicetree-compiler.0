Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438940;
	b=L38Phg+j0ijXXMOzib4qc82vJZQEzNI36EHl96sGwkh7wCrdK+clHbsgfLLgLmCV75LM
	 SsbPvK3MOeV8rQiR2H17ygJd0ycuyaH3KjUGYXU6prQkao9AdK7FQuJsfJ0cNk4+WbD7y
	 LzkJsfEY4cZC9+H1Xw0L4GRJKE0ZthaBGCXF387isQ4gLZfIp++fHPaPTxiKpgUqqNyAm
	 rsf+RvoX+bCyjTeG7EgaleisLa7+zPJjdRD7IoPNCCaHxYEUnU2txBiWvfnS1CO0HJesb
	 pZW8d8XQ0w3D0Rew77Y/IusNkQyAJyENGXM6tXv0kSJA1SVniUXEuOzcPZ1DCt0gCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438940;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=cR0vBu604hVsM+ynE3DGCiBx4mtbuSiITcBEM4OJmIo=;
	b=DBMRvDcFq8+VJU+g1R35tcRjgexYkd4qRSFv2dr+BWYJhMtUErz6pwRfVoxhfzfDj7kT
	 8GTDk3jl7TEqq7Bxed+v5TwLpTnvoTiayYog5IFLBc3mcZPNZNvhNtElqoxfvJxhIsIHc
	 FG/rVhIloZebHaLjxJlqpI0Lc0S29FnygJ7+Ee1GnUhyYTr6T9exiN+pHe02voxkGmcKZ
	 eWAztdRYBrgyX18YHJQn+4XR2upwVbkMkM30H3pw9Paao4No0/RolysLVk9WdVJQyI2aE
	 Ks2d8HFY95VTiWc1mTrJ4DnLvYSqUaGn3+qKgWZeg30lNarYRzfTkTUILNKW24D5CXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jXvUfBYu;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CE8606A32F;
	Wed, 16 Dec 2026 16:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jXvUfBYu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DF1FE4E419E3;
	Wed, 16 Dec 2026 16:35:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A2A7260887;
	Wed, 16 Dec 2026 16:35:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 98A6F103C1F71;
	Wed, 16 Dec 2026 17:35:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797438931; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=cR0vBu604hVsM+ynE3DGCiBx4mtbuSiITcBEM4OJmIo=;
	b=jXvUfBYu813Ja+cb12dT+57+cpTEBLNONlOzuf5EPtxbMmguT8ojNclgY6h+VGyoMRn/xa
	rhpVqEl9ZBvESW+VPQiLMJbIyKXdphqNY+CPuoaooRV+BKDAxICnvWoLZN5DU6QAWd9zBi
	CVFIsY/msze3XVq07SNloiUAFc36te2u46MzKzzswsLn167uv+19YzenYzghxV2nTSoiIG
	yqKCUuq1ZQRLpRXShZUzEtq/bdFkEm/bYIpe99YtjfORy0IHSXsUnHn1gn5kRkbdh7eDoT
	tI+EF7yEXPa4aVAveU6mxDSZZxM2jAdcDwZPuZN1B53slsv+YZ9Z5ByRYQwglg==
Date: Wed, 16 Dec 2026 17:35:22 +0100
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
Subject: Re: [PATCH v4 05/22] tests: dtbs_equal_ordered: Add --noskip-nop
 option
Message-ID: <20261216173522.03d311bf@bootlin.com>
In-Reply-To: <ayDYJS-mh-bXtefN@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
	<20261126112239.636284-6-herve.codina@bootlin.com>
	<ayDYJS-mh-bXtefN@gractus.seuss>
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

On Tue, 15 Dec 2026 17:03:33 +1100
David Gibson <david@gibson.dropbear.id.au> wrote:

> On Thu, Nov 26, 2026 at 12:22:22PM +0100, Herve Codina wrote:
> > dtbs_equal_ordered skips FDT_NOP tags by default when it compares dtbs.
> > 
> > Add an option to override this behavior and take into account FDT_NOP
> > tags in dtbs comparison.  
> 
> Logic looks fine, but "no skip nop" is an awkward double-negative (or
> triple, if you could the "no" in "no-op").
> 
> I'd suggest --compare-nops or --cmp-nops instead.

Ok, will change to --cmp-nops in the next iteration.

Best regards,
Hervé
