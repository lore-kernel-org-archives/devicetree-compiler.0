Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314748;
	b=q96ZE7BAA5FL5vYPRl46z3FCS8ZJJ673ygTVOOxFc0t+8V4Y16WsbD5bz1vETgNPT3wh
	 WaouAJYYgpAgzw7iq/UnLiRnBKoPByXAoggHutucmKlvyMhUqHGm8VUlIPuwDPBOfZa/w
	 5Xoo4uIdnCSCui0efwOvp/PqAT/An/zeak4wxBcrtlPrm6WRLzMLbfe3UGe1RyXtHC2Y9
	 x3Ho+VtfKRgzu4TJ4Ryw8cwshJW1wF0ceSVNB5je5n39pt3ot12EJ4S6fuXPOmvWDxa36
	 NQ3cpA6M34GN2Ug5h5gbmZGQYraBTPncsBzDAw7E+SXKlNTiEJzZFr+y0v5/2iF+GyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314748;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3hPXbcbGa5HTi7VcsiFreANsdEavr1HonulEC4hWnZs=;
	b=gVksuqH2raNVd55ydxxOOKEBdqq4aiCzHUbaErBILFkrWBDRjq6fCY4Mbk8aUd3cCD+7
	 6IBXaHCAN67SmSd0s2d56bqqTGU0z+1w+DIDzluP1h/ZWUriYC2HRfXnKQbJqB2jc/Q04
	 y5jdtl7Kzes3sGfpQL45LCwSTYAq+HjjAD1z3/onlM4LMX3t47O585sZr1E1mFA+loI5d
	 KK8Ym45Ln7F4W+Vv6sjOOKmFrZn6s0CLPjQq+LYXue7aaqRw+63776wKd9HvioU9bmIVx
	 fWeg2zciLGmkirtil+LYhbl2aBnZTP0vkN5rIJNCTaOWqMfNAe8+Rlw/2mS4bIaxd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=OcH86xV4;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A08606A31F;
	Tue, 15 Dec 2026 06:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=OcH86xV4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797314746;
	bh=3hPXbcbGa5HTi7VcsiFreANsdEavr1HonulEC4hWnZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=OcH86xV4qA71J9POiY8vWvSA752wlEmHRl60onswZ4HpVbebnyG/Icd7mmxjmPmvR
	 Bd7I6pQIhbpmMiknB1Pds/rkKoCZT2phYbbPnCTzps59hvOqS9ZKiF80/NLJuPzdEC
	 32tBuNXO2NBpctS41ij2H3ToPuQsePEYRiU/FCCzrh6rUE9YxIDuglImDZvO00DFiQ
	 IhVDeLIJNhMUrqUQqtyFhJLVQTBT2gpAkQHEAFoymN4DsUjyl0rStx/PT4jk1J1qwY
	 vrgk8OPzePiVM6J+VyLwbaWIV1JeYSR3o8ez7oFcFOf16e/rKbqWVAgbM4wD4Gaplv
	 X7ifrCbFJbE3A==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpRP62hSNz4wC0; Tue, 15 Dec 2026 17:05:46 +1100 (AEDT)
Date: Tue, 15 Dec 2026 17:05:42 +1100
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
Subject: Re: [PATCH v4 06/22] dtc: Skip possible FDT_NOP before the root node
 and before FDT_END tag
Message-ID: <ayDYtQFfs3CGWVs5@gractus.seuss>
References: <20261126112239.636284-1-herve.codina@bootlin.com>
 <20261126112239.636284-7-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="fxg2H8PqcN8IBBqz"
Content-Disposition: inline
In-Reply-To: <20261126112239.636284-7-herve.codina@bootlin.com>

--fxg2H8PqcN8IBBqz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 12:22:23PM +0100, Herve Codina wrote:
> dtc assumes that the root offset (i.e. the first FDT_BEGIN_NODE tag) is
> present at offset 0 of the structure block.
>=20
> This assumption is not correct. FDT_NOP tags can be present at offset 0
> and this is a legitimate case.
>=20
> Also it assumes that the FDT_END tag is present right after the last
> FDT_END_NODE tag. Here also FDT_NOP tags can be present after the last
> FDT_END_NODE tag and before the FDT_END tag.
>=20
> Handle those possible FDT_NOP tags.
>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>

> ---
>  flattree.c         | 11 ++++++++---
>  tests/run_tests.sh |  5 +++++
>  2 files changed, 13 insertions(+), 3 deletions(-)
>=20
> diff --git a/flattree.c b/flattree.c
> index 14546f96..b7d81d60 100644
> --- a/flattree.c
> +++ b/flattree.c
> @@ -909,14 +909,19 @@ struct dt_info *dt_from_blob(const char *fname)
> =20
>  	reservelist =3D flat_read_mem_reserve(&memresvbuf);
> =20
> -	val =3D flat_read_word(&dtbuf);
> -
> +	/* Skip possible FDT_NOP available before the root node */
> +	do {
> +		val =3D flat_read_word(&dtbuf);
> +	} while (val =3D=3D FDT_NOP);
>  	if (val !=3D FDT_BEGIN_NODE)
>  		die("Device tree blob doesn't begin with FDT_BEGIN_NODE (begins with 0=
x%08x)\n", val);
> =20
>  	tree =3D unflatten_tree(&dtbuf, &strbuf, "", flags);
> =20
> -	val =3D flat_read_word(&dtbuf);
> +	/* Skip possible FDT_NOP available before FDT_END */
> +	do {
> +		val =3D flat_read_word(&dtbuf);
> +	} while (val =3D=3D FDT_NOP);
>  	if (val !=3D FDT_END)
>  		die("Device tree blob doesn't end with FDT_END\n");
> =20
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index 65ea5894..a9be92a9 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -597,6 +597,11 @@ dtc_tests () {
>      tree1_tests_rw dtc_tree1.test.dtb
>      run_test dtbs_equal_ordered dtc_tree1.test.dtb test_tree1.dtb
> =20
> +    # Check that FDT_NOP are well skipped and not present in the generat=
ed dtb

Nit: either s/well/correctly/ or drop it entirely, "well skipped"
reads strangely in English.

> +    run_test nopulate dtc_tree1.test.dtb
> +    run_dtc_test -I dtb -O dtb -o dtc_out_noppy.dtc_tree1.test.dtb  nopp=
y.dtc_tree1.test.dtb
> +    run_test dtbs_equal_ordered --noskip-nop dtc_out_noppy.dtc_tree1.tes=
t.dtb dtc_tree1.test.dtb
> +
>      run_dtc_test -I dts -O dtb -o dtc_escapes.test.dtb "$SRCDIR/propname=
_escapes.dts"
>      run_test propname_escapes dtc_escapes.test.dtb
> =20
> --=20
> 2.56.1
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--fxg2H8PqcN8IBBqz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsg2LUACgkQzQJF27ox
2GeMsw//Wu7uIN08dYm9tlFj8KOuizkFMWzHCrkUCTxEuCDArqqzPd2kXSGNlPZq
MmGiDoNiGAuVU0D0GKERCn3n7M3GH3v9MJjR9BSfpuY82ies56Nl1/az29aPCNQ1
qiMSLoWfybgQuqgZoSc5k4qhf52m0E3kfux5Z1rvt9acFb3aKhaBL8pGZzykgKRQ
vZ8UuY2yJYw/8XaBSUOxg+edOJzidGgWJLOWWvllYKadUosBBO4ydAOrYss3TozE
2wxZSOMM6hYxkzzm/22xlAMdUUr2xuofRoqqJ3UZoJtV8eKnLTtHeBZ+52SOL3Gu
QjlQ9ErUVVmbQNkLJsQrr4KyDl1tVU4WFrs9gjp5udhmhOghzQlof1/L93C+yoAf
gMa5rexN9dmhj/JXAM+BX7WjCNRgIFk6v4WTqFPDEa432IOPdgfiAcbRtEztmlUi
Zb5XNEVQ5NZBDW+cjaV/ESHIqVXKZf8/DW5D99K9AwRBsqLNRtKLyfQcgR/6ja4u
YjrRQY1FoymLrXhh2++1jjUGDBccUiGZtejfO2E3CWfGAt5bSdUYDszYkbstbaqV
xg004L83yDm163jRtz8esDSnuE58G/AHcLp9Pz/CHlJ4tsc0G+4xpajeXBBUOO9Z
n+G1k8Cg9pLfhH8XpjJO9pdG/JXcoGd01Uc7xjRGElupY3c68D8=
=ukAY
-----END PGP SIGNATURE-----

--fxg2H8PqcN8IBBqz--
