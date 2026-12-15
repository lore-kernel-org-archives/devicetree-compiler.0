Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314749;
	b=1VDdBwnsY40JBTSPwC5JQgBALugrocn/F6OkBvFZ9SkmUSCtt2pmBMmqXbV7IB7sKYc9
	 7od60/WzxU5X6mafXj4JPs/qTdFLAHQ9CdK+lQioS9kehYXL5tWVeylt/ReRN6xkfBmKc
	 5REBekPZpeJeGOYBHHsgT3WwmpHMik0A10nWgmW1bcvLVIi9FVBwmfmo8cAoD3urZ/UR0
	 WKyVs2TLVOWhJIF4oZAFyIcBBkU+AlrPJKAip4F1fFwRDHusPJqBgGWP/vSzZS0x6/Szs
	 7MsXgMXniEKzW1tg9iNHy6kUYGju2jnB3207Re5sIEc5+z9/C2zk8FJ99FYMPqpqWqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314749;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=e0KGtD8OFYAtNbsd30y0jGKz4Tsav+gGnuLWpXW3xi8=;
	b=UXwIuTb8rcFdKlmuz7sOvhwL+1G49jWUWcyj9fXnXzv3MMGgaD3EYOJK7tfaVvaCbJXf
	 x5JvcXkq+Bk1rdWgEqulYIiUWNEJ1sBdEVst3o0RbfD45yQ/owGsF7sT3s3HRmQ8G2KJC
	 lsnsCLyhGgS0KDWS06f/Q7L5RsyceDIqrQjjrKckR/k2ZiXJ8mL4ARLm4AnFmogoHzAry
	 H8BXDRicY+K5/SJNIR0MjFF3z9DFhyV/OGn5zZtog612suWqaswMN7JcoAKD0Y+XtrZ9h
	 3QhDkOk9t0HDmFIA7zzb40uRBo9dioH1zuyORrP4YQhk9xzHtyrTtrUjf6BASOmxfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=IwehCanK;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E393E606A31D;
	Tue, 15 Dec 2026 06:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E393E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=IwehCanK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797314746;
	bh=e0KGtD8OFYAtNbsd30y0jGKz4Tsav+gGnuLWpXW3xi8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IwehCanK/oO2vr9c6/EnzDFe12XkI+KeWt2r5q4rt10m8/McmHLSmQToS8xrz19ZI
	 7Pc7E2js7RmE7JBMPEFfsOcHvm2E0tOyWdO3vAH5niwmseIfl5WV73ZW9HgQqe2fsz
	 5TUr5aKrro8ng+9YzT50XIq8DUzI2QiZkxwGqMrAeL1dzWXMZgkrqdBKslUIpwinaX
	 fM1qr4dOfpFY5Kw+Sg/3AHDh8IusB1W5skhsSCwPoAKSg7rkJBW77U2cV/z5lIyXCi
	 Iqp2Jc2HkxZEHb0bwKhB1LktNze80v8hLvRJ8ju8UkMc3FlzP0cXeONcKWt50OWTAR
	 zYBdUKUaev4gA==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpRP62bYYz4wDm; Tue, 15 Dec 2026 17:05:46 +1100 (AEDT)
Date: Tue, 15 Dec 2026 17:03:33 +1100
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
Subject: Re: [PATCH v4 05/22] tests: dtbs_equal_ordered: Add --noskip-nop
 option
Message-ID: <ayDYJS-mh-bXtefN@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-6-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="GvLQLP+hYRkIpDno"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-6-herve.codina@bootlin.com>

--GvLQLP+hYRkIpDno
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:22PM +0100, Herve Codina wrote:
> dtbs_equal_ordered skips FDT_NOP tags by default when it compares dtbs.
>=20
> Add an option to override this behavior and take into account FDT_NOP
> tags in dtbs comparison.

Logic looks fine, but "no skip nop" is an awkward double-negative (or
triple, if you could the "no" in "no-op").

I'd suggest --compare-nops or --cmp-nops instead.

>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> ---
>  tests/dtbs_equal_ordered.c | 42 +++++++++++++++++++++++++++++---------
>  1 file changed, 32 insertions(+), 10 deletions(-)
>=20
> diff --git a/tests/dtbs_equal_ordered.c b/tests/dtbs_equal_ordered.c
> index 90c7344d..488e08b8 100644
> --- a/tests/dtbs_equal_ordered.c
> +++ b/tests/dtbs_equal_ordered.c
> @@ -16,6 +16,7 @@
>  #include "testdata.h"
> =20
>  static int notequal; /* =3D 0 */
> +static int ignore_nop =3D 1;
> =20
>  #define MISMATCH(fmt, ...)			\
>  	do { \
> @@ -76,11 +77,11 @@ static void compare_structure(const void *fdt1, const=
 void *fdt2)
>  		do {
>  			offset1 =3D nextoffset1;
>  			tag1 =3D fdt_next_tag(fdt1, offset1, &nextoffset1);
> -		} while (tag1 =3D=3D FDT_NOP);
> +		} while (ignore_nop && (tag1 =3D=3D FDT_NOP));
>  		do {
>  			offset2 =3D nextoffset2;
>  			tag2 =3D fdt_next_tag(fdt2, offset2, &nextoffset2);
> -		} while (tag2 =3D=3D FDT_NOP);
> +		} while (ignore_nop && (tag2 =3D=3D FDT_NOP));
> =20
>  		if (tag1 !=3D tag2)
>  			MISMATCH("Tag mismatch (%d !=3D %d) at (%d, %d)",
> @@ -126,26 +127,47 @@ static void compare_structure(const void *fdt1, con=
st void *fdt2)
>  					 offset1, offset2);
>  			break;
> =20
> +		case FDT_NOP:
> +			break;
> +
>  		case FDT_END:
>  			return;
>  		}
>  	}
>  }
> =20
> +static void badargs(char **argv)
> +{
> +	CONFIG("Usage: %s [-n] --noskip-nop <dtb file> <dtb file>", argv[0]);
> +}
> +
>  int main(int argc, char *argv[])
>  {
>  	void *fdt1, *fdt2;
>  	uint32_t cpuid1, cpuid2;
> +	char **args;
> +	int argsleft;
> =20
>  	test_init(argc, argv);
> -	if ((argc !=3D 3)
> -	    && ((argc !=3D 4) || !streq(argv[1], "-n")))
> -		CONFIG("Usage: %s [-n] <dtb file> <dtb file>", argv[0]);
> -	if (argc =3D=3D 4)
> -		notequal =3D 1;
> -
> -	fdt1 =3D load_blob(argv[argc-2]);
> -	fdt2 =3D load_blob(argv[argc-1]);
> +
> +	args =3D &argv[1];
> +	argsleft =3D argc - 1;
> +
> +	while (argsleft > 2) {
> +		if (streq(args[0], "-n"))
> +			notequal =3D 1;
> +		else if (streq(args[0], "--noskip-nop"))
> +			ignore_nop =3D 0;
> +		else
> +			badargs(argv);
> +		args++;
> +		argsleft--;
> +	}
> +	if (argsleft !=3D 2)
> +		badargs(argv);
> +
> +	fdt1 =3D load_blob(args[0]);
> +	fdt2 =3D load_blob(args[1]);
> =20
>  	compare_mem_rsv(fdt1, fdt2);
>  	compare_structure(fdt1, fdt2);
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--GvLQLP+hYRkIpDno
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsg2CUACgkQzQJF27ox
2GepGxAAphrULV/jSIEnYEbvwNUFUbdAidvYHXq2IK5Y+UvJwTlx1BQHMFowOVaf
ipWFzhYfznaoX5wrPPoiOvhJilZ/L2HbxwbZOCGyD+9ABNlbTVR3vWeylA4Cm6Go
x0E613adIOgIznlCiUn9f45shwZzzaI3HcDHHRAPaPzS8ACOp0mbJRcYzNHO5VAD
pLUxjO1sXDEoNNQ/e5KYKe0lZQf3U7Wzg7DY9fGyLSIBuwvjlPlKt8sAni6lp+1w
WXi85aRtLF1At2mneaVrm7AxkO47F2tZA2ERTcQwDEF2g8ruBCXoSFql/9/ZnGG0
bsR/Euboks1Zc5q43rFAPk73x2LhqaM57pE9uCkIIguUrbHrmKvDaICzdhR3aIpM
qw7vxP3P6gCa2YRvy55/wt0IpnLO83VptRvIJmszYmQO8k3F6XgPTmsmdKaU+kbg
SiLzwYS6fBrfcVzn23BJDWx0yGVnuwruvTBcUN2fQufgcQ49PZdAT19Osp40fvBb
q+8IKFQ1VDp17QrJPw1e1JFch7YhcndtHe4xkw5AdPbdRbKwn5dXK5qKJLsddp3b
5G/U3Vtw7s6wmvoIfY96meQ/YNMrHcOcI2fK2aKXHh0X8s7ARD/mfsQ29BmB0Z5N
u0ITevlql62UEpD8joKsy4eOEMP/Pxqy6VhFnk0cNO354Dc3V4Q=
=9+i3
-----END PGP SIGNATURE-----

--GvLQLP+hYRkIpDno--
