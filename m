Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438312;
	b=SgRMcU5qPNrGojge2uftlFew3UrXw7cgiUAIdVgM4gyL1L/D4+Ctk4zWuypP71UoIDwT
	 gERT9dS7JVzF0MhrhDl6HAbPkjZebPoaj4atxeuQVDVkChsT69FOos8ytPgNVO/ti6avb
	 lS1Oa9hm5dmvMe5C+cE3BujG4ZI5XCND+MxlBfB+PvT/pn+oMHJDLtNz6CjcerW3MeW7C
	 mDa2QPBHQC0QLOEplisrk4W0eVWQyD9eSHMecJtfHslxC2Rpw+2VpgGlY5KbnRQFouf2u
	 yNIrya1zfnroia1gn5V5EGFzaXTQm/ga7s+2kRiNMy+GW907grfNsUlwC/Vm51yy61A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438312;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=A++w6MtGNZA748hnO+nTWWCznDZ/lTmbvnwqfaL8vNc=;
	b=idPV82EKZPejVVcTDZ3+m/+QDoOrbj3Pg9cnTi13bdw0WkDJCogIiCsc3O/8Sw1nW9GE
	 hxSdt+2pLE89XUPhr1iVvfWVQrZrykVCpyuMA7zhWlzD3+Bo2dW4djjtpz9eJGJIsiQy3
	 QlEnkKm+ciLSH465hyZhmL4pSFg4VIppFSE7F6nERuAMqaVKcGYMyuf4gNEdOXWHOYEzn
	 xtdbqPxdcauYw1c5KGhFR8E4zImOwApyXGpj2nIbBHYAONimPO17V4j/3hwuUcmwXY8Mi
	 j98fqjnbGHQh+BzbHxsOQh7/rguEnEujqp1P/K7tosfmrrhdPDja4Yfo3x5QYJbeVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qfAbEbPi;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77626606A320
	for <devicetree-compiler@vger.kernel.org>; Wed, 16 Dec 2026 16:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77626606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qfAbEbPi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0BEB6C07293;
	Wed, 16 Dec 2026 16:25:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF13660887;
	Wed, 16 Dec 2026 16:25:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 37F4A103C1F71;
	Wed, 16 Dec 2026 17:24:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797438301; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=A++w6MtGNZA748hnO+nTWWCznDZ/lTmbvnwqfaL8vNc=;
	b=qfAbEbPiOxQAOiVbwH2cR+O9a0rQoBm8PDibY4oVdlabratMoCuNe9uWYGfAmI072S4D+J
	NzyF/WKTR0ZyWR+pJq3/7XHCp33CkrqWHSLDPvwT4hjP4siFlZlWN6NSzFijm1c26AtPYE
	kHQQat76sozoINjXeiXRUGLtgjQleOxqzgGfr21EU7uSZ6+QWPRKEUcLHpxn5f/OkKiC3p
	tDG9KcfhafokZfSqaywmZtFVMqz7FB2WQ4gPXuDX2Dl25ECWKdi+TJmeXrWDbON7IdyuHY
	Y+gYlgH+FPGiq0BqINqlwivRIYEvPyytyqsnY2LWAZ7crHRMMe8R7SNsCLNjlA==
Date: Wed, 16 Dec 2026 17:24:56 +0100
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
Subject: Re: [PATCH v4 02/22] tests: Add a test for fdt_root_offset()
Message-ID: <20261216172456.4d0812a8@bootlin.com>
In-Reply-To: <ayDWirKCgxXvlJNW@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
	<20261126112239.636284-3-herve.codina@bootlin.com>
	<ayDWirKCgxXvlJNW@gractus.seuss>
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

On Tue, 15 Dec 2026 16:56:39 +1100
David Gibson <david@gibson.dropbear.id.au> wrote:

> On Thu, Nov 26, 2026 at 12:22:19PM +0100, Herve Codina wrote:
> > The fdt_root_offset() function has been recently introduced.
> > 
> > Add a specific test for this function.  
> 
> One nit noted below.  This can be folded into the first patch.

Ok, will be folded in the next iteration.

> 
> > 
> > Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> > ---
> >  tests/.gitignore     |  1 +
> >  tests/Makefile.tests |  4 ++--
> >  tests/meson.build    |  2 ++
> >  tests/root_offset.c  | 45 +++++++++++++++++++++++++++++++++++++++++
> >  tests/run_tests.sh   |  3 +++
> >  tests/treegen.c      | 48 ++++++++++++++++++++++++++++++++++++++++++++
> >  6 files changed, 101 insertions(+), 2 deletions(-)
> >  create mode 100644 tests/root_offset.c
> > 

...

> > +/* Tree with the root node at the offset 12 */
> > +static struct buf make_root_offset_12(void)
> > +{
> > +	struct buf b = buf_init();
> > +	size_t hdr;
> > +	size_t p_int, p_sn_int;
> > +
> > +	hdr = emit_fdt_header(&b);
> > +	emit_align(&b, 8);
> > +
> > +	emit_rsvmap_empty(&b, hdr);
> > +	emit_rsvmap_empty(&b, hdr);  
> 
> Why two calls to emit_rsvmap_empty()?

Oops, my mistake.

Will be fixed in the next iteration.

Best regards,
Hervé
