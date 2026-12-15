Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314890;
	b=Fp13QEXsnEGR55ik/ad6EUbe8zOex2XWlV/f1NQZl9+0VmhSOr03UZOpn9c5txNanYhY
	 aDzNBE+noaB2SaVPQKHPmCJR0a2g8r7Q99J5ukPuUdAsV+WEjd0H2ayPezX1OtOMks8Jh
	 cfWou71EYHcPUk9v3gTzQN77DF35qIuMHu+mgOYQz3raDgFIPYDATWtS3er45EXPhKT86
	 DhL4uxcucNIMkRTl0AhCUM+6HVS0QQycRe2y0qMEn5n3l8jEsrJvPestychiGlO0k1x4D
	 gqqsAmEGugxSMJtOg+km6rRvnxxPIoWSiW9vCQMQueslhWu87FO1L0LtxwO/eh+Z9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314890;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hV+9EKUATcwhsGmzG1sZoUUVs984Iq8KkYxiUdXy79Y=;
	b=U4PoDGMXvmipdPQNstoZts0LYGwCnLdbyRPMq6xYPdMj6/DQ9/eayr9SlUE/i6eqvoCk
	 HgBJBm0kqPApBNo/LzjoZNKXw96UK5vjIhI+F5Ck6pqghB2VEUgErl6K4rxLBGS5z2f3b
	 Ok9CzhAhgPZcIzc+ytiRFlPotLU5NSDiSo7p70fsC8gnrRif5lBaovMH93rcnMNIDjfCW
	 lKZpi8h4XIoDRoZL2Va07EgdPnf4xGwPLkd2FSBmmMtWcf68ylKClEReLiw2h83V3rqrD
	 8vJ3FN4v/vJkPPAT/HHtNvu11IyeMixHDBH7BtPan41L+n/YCv+w9GGZoo8KWgbzJ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=pXGhitTC;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821CE606A6A5;
	Tue, 15 Dec 2026 06:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821CE606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=pXGhitTC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797314881;
	bh=hV+9EKUATcwhsGmzG1sZoUUVs984Iq8KkYxiUdXy79Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=pXGhitTC8dXJKra2FMyBS89AFmk5mLXb8zDu7AQOJN2O/mEhqP3E+jE3WSXq6MiDE
	 kNRA1f+QJ6lohvrY2ndnXktqOwY0MseQrD1XGBMtG1fdsrjwo85L0V9FOxsSYtOBRX
	 RfjUdjShDDP8mono9wEdWCb9ZsbQxjIucSVB1x63pSbXquz7XEDySVWeeGha4lKU+J
	 b49u5vgSV/9jOqV68X/EIWWJNcdMXDU4cvZbf0HxN5IqKtMRtSenZvS4SrpEe9YYY7
	 Btvxr05XdJxO0koO0qPpC/uSNy29Y1+BaMBr+gyChh6UxWSwKbyHWpJUVOPLsXKNzE
	 ACEjX9zcqvrBA==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpRRj6msBz4wJL; Tue, 15 Dec 2026 17:08:01 +1100 (AEDT)
Date: Tue, 15 Dec 2026 17:07:57 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Frank Li <Frank.Li@nxp.com>, David Lechner <dlechner@baylibre.com>,
	Ayush Singh <ayush@beagleboard.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree-spec@vger.kernel.org,
	Hui Pu <hui.pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v4 09/22] util.h: Add missing <stdio.h>
Message-ID: <ayDZPLBQVICzVPgY@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-10-herve.codina@bootlin.com>
X-Mailing-List: devicetree-compiler@vger.kernel.org
List-Id: <devicetree-compiler.vger.kernel.org>
List-Post: <mailto:devicetree-compiler@vger.kernel.org>
List-Help: <mailto:devicetree-compiler+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-compiler+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-compiler+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-compiler+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="G5RXF63m/HH6Ywpf"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-10-herve.codina@bootlin.com>

--G5RXF63m/HH6Ywpf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:26PM +0100, Herve Codina wrote:
> util.h defines static inline functions which use fprintf() and similar
> functions.
>=20
> In order to include util.h without the need to include stdio.h before
> util.h, add the missing stdio.h directly to util.h.
>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>

Sensible independent of the rest of the series, so I've applied it.

> ---
>  util.h | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/util.h b/util.h
> index 800f2e2c..3e2ebaab 100644
> --- a/util.h
> +++ b/util.h
> @@ -6,6 +6,7 @@
>  #include <stdarg.h>
>  #include <stdbool.h>
>  #include <getopt.h>
> +#include <stdio.h>
> =20
>  /*
>   * Copyright 2011 The Chromium Authors, All Rights Reserved.
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--G5RXF63m/HH6Ywpf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsg2TwACgkQzQJF27ox
2GcR1g//c+KncUgyMHAe3Cm9mgA91M4H6wB/mtTCUB9biLhkZSD4JgtxiqU9yJ0c
OEXeDfsu17eD+bLLFnGu0M6j7Fbv0J8IaWrZxZzDM9l+GREEg+ePssxNAeT7wxyH
ImYe081H+Vox7g3mWii0085BkNmrTc/KNhrsokaTb/BQulkZ451SrD8uAXcX4mmi
Hwxj2Rgwje6J9y5FvPzhrtBnkkeEE0OQltH8F6rL6u4yN5cdzS/piXcliVcs80az
8MHl3jlA/+8Xz8wjpB5EBT1vD/K2GBhDq8c9t3fbxqr2HQTcMW/r1h4A4SxPviyU
mnDA80qhJZi5Yvmc3PaxNlHsfKwHxJxrCPgx7jSQx65sDDmh6FOJwTGrE6HH1o6J
fVoz/C0mqnn0AZ7sLQojdzJCRjB+eswpYgPvJQEbNMiz5ejn9PndayNS8FRsBOSM
49Gwwt/J/T+/ClS0rq51TkK6nOHElTFiyhiiEgmred/tAJf46JFcm6ugjYErG3Ly
t+HipGTkuBSGAUUkpc2BwxtlYr2HRH04gTeFK6ybc5JZZg3gl8aIMn60N6OJVIl2
FxQbqLcXQAo2qjolojbTppM4JLJ64/kggPtK5MGP9cNIr0Tqn++O4sLkPq+Z2rNE
PvPq7n/c1MeAzxJHFyY/TgM4ynsRc6wkYZZoy9VXsyMKoFmM+3I=
=a84U
-----END PGP SIGNATURE-----

--G5RXF63m/HH6Ywpf--
