Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927736;
	b=LWrqJ0MtMJhOhb0zIvHXPRl1hpemRF+s8gdopLmTGOYW06MIPOzwniLmWEmmh5lf/q7L
	 W+P+TubPBYwCFENaoKRme4qA5K5HU2rkh2QLq50ghtIGLmlh51T4rAYl34fYeP1v2t9k+
	 /Ijt6LfWOSwWXSyxfgiWweq1R10Eym9FANQXa6aK0FubMdybZpzkLf2hiifZ6DcR8EfiA
	 6nOG5hD4QeWlcXDxt46VwGhtqWENQ71rLwvCGc9sCfeyqa72u29eOUlyp/JIq3RXpLySX
	 4DoZtwj7dguMmvhmJNrh9VdZ8B3wFGzGdm5p33JXavy67UoB0FJUG42LgmmqrCcNMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927736;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=1shaWlZBVkQQAQcJmtICCBXino6hDHHgb7/Ksl1Xk5w=;
	b=sB4XEnkcdDTlfGOu/SIGovbvGs9bMq2WRQy8wWDvR3c9bLenpj73zS0TbX2JAUqGm86I
	 sPqiTTD+/90xenJFMj/F1RJDO9WRt+TTQ0RMt1Z981+7mJUdUzRs9VlPaxexTVJrR2bvO
	 dd4e680z+iqTo8dSImHkF/r64ELFcaCrXrU30OOhkizm4DcSOpj3xzEsq4u6190EvAPpP
	 ol2ZPsqL18naMkVEl2Z5NpqoPvTfxTzuUGjJVMp+wp0AdhV6uQFhpNKIi8Dto1tUB9Zlb
	 88hZRdvZ8C1IcfAPgf/H8et7Rn3AZ5/YDm/CbZ0Sm4ztB27PqXxTawkPJU8erW526rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=MRRc2y4N;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508F2606A31A;
	Thu, 10 Dec 2026 18:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 508F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=MRRc2y4N
Received: from monstersaurus.ideasonboard.com (cpc89244-aztw30-2-0-cust6594.18-1.cable.virginm.net [86.31.185.195])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 96907270;
	Thu, 10 Dec 2026 19:32:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796927561;
	bh=d9TdufR4H2+H96B40gc9jD+83ThGAMRMWDy6jnFMEXM=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=MRRc2y4NUuxstXnUX7RgMtUCAr22+Jhp2MrlG6we9+IYTUMS1faD9+rKsgWXOJetH
	 2wO3k2X0OPsBKxIRpCwnshq/tavUlfPZGhqJDBVZ80R4UNVjOurlvG9vYbzCJdrCaY
	 65HczglmlKLLoYAbmecGQbHD9U5k4fgHi79LG+2E=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261210183801.247a46d1@bootlin.com>
References: <20260826094950.1088288-1-herve.codina@bootlin.com> <20261210164033.645863-1-r.mereu.kernel@arduino.cc> <20261210183801.247a46d1@bootlin.com>
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
From: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>, Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven <geert@linux-m68k.org>, Hui Pu <hui.pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org, devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
To: David Gibson <david@gibson.dropbear.id.au>, Herve Codina <herve.codina@bootlin.com>, Riccardo Mereu <r.mereu.kernel@arduino.cc>
Date: Thu, 10 Dec 2026 18:35:23 +0000
Message-ID: <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
User-Agent: alot/0.9.1

Hi All,

Quoting Herve Codina (2026-12-10 17:38:01)
> Hi Riccardo, Kieran, David,
>=20
> +To Kieran
>=20
> On Thu, 10 Dec 2026 17:40:31 +0100
> Riccardo Mereu <r.mereu.kernel@arduino.cc> wrote:
>=20
> > Hi Herve, all,
> >=20
> > A data point from a user of this series.
> >=20
> > We use addons for camera modules on two Arduino boards, the UNO Q
> > (QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
> > that adds its camera connectors to the stock mainline dtb and exports
> > the same symbols for every connector: connector, conn_i2c, conn_csi,
> > conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
> > IMX577, IMX296, OV9281) then applies to any connector of either board
> > with fdtaddon -t /<connector>. This works on both boards.
>=20
> Realy nice!
>=20
> Kieran, "The future" you said when talking about addons at ELCE.

This is the future I want :-)


> Hum, even if the "future" is not fully completed, it has started :)

We're on our way!

Well - I guess I should share what I have worked on too.

 - https://git.ideasonboard.com/camera/dt-overlays/pulls/25

I got stuck for a while with things not compiling, but that pr now has a
compiling dt-addon for the imx708, but I haven't got as far as testing
on hardware or applying yet.

I was going to try to integrate more module examples and try out on a
combination of boards.

Looks like Riccardo has beaten me to doing the UnoQ ones!

But that's very interesting. I have an UnoQ in my board farm so I can
test and support on there too.

Riccardo, I'd love to see your work in progress and build with you
instead of in parallel!

Is it public ?

--
Kieran



>=20
> >=20
> > The one piece missing was carrying /export/ symbols through
> > fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
> > so the exports of the connectors overlay never reached the merged
> > tree. I added that on top of RFC v2 (2 commits, with a test that runs
> > fdtoverlay and then fdtaddon):
> >=20
> >   https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e440915=
7b08d883
> >=20
> > I know v3 will change the implementation a lot; I'm happy to port this
> > on top of it and to test v3 on these boards.
>=20
> Yes indeed, I am working on the v3.
>=20
> Once done and sent, I will be happy to help you in rebasing your modifica=
tions
> on top of the v3 if you need it.
>=20
> Thanks a lot for this feedback and your tests with cameras.
>=20
> David, I think Riccardo's use case makes sense in overlays and will be=20
> probably a must have feature when support for addon is available in libfd=
/dtc.
>=20
> Best regards,
> Herv=C3=A9
