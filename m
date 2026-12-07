Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631607;
	b=yktNBSYv310y2wK+srQTJMgs26Lw/myZBAeBfHuQ50V/I8HroSFTibFam8HWc54IhIcZ
	 nU/Dq+pPVJc9psu0jwYSviSPx5o6NYtRCmzE7Lc2d/vDRvGr1vC0tx3zbI2elDc8P6ZfO
	 ZlTkOGlApfXhBNNxAvy1N2uP1djV6cn072/XmlB8mfLCgS3sNOWQVudZQkomkLs5FT8v3
	 trsuIGDQo1odcgd3oll4JjSMtwmWVr2fAxCGlekGSqgL5xjr93+baJ8ZowQSr3QZEoLCc
	 DvDOlB23cRWPO2hxsP15cf4zEBalDCTH1BmMNwVz8d5lfYzSLCgTxSmsf3u7jhlrhhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631607;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2XY8POKn0QkDHkHytr2jIUSMPmy+0fcQClN+D6CMZJc=;
	b=ZlaTFWH72WF3sJbrtVNT0BoBFyJcQ4v3QAFIN4jfEifsujj7i8DU7KL/pZxpQPvc7a+b
	 sbM3YoAsR1clrfoF201ztER3kjBkyxZk8Wrz989EO/mCU2ResdLssxTQ/Bon19IgrZU+M
	 FAqoOUoIXZW7gkZEvfZEmYvS/HES9Rqe5D+UTlEDfd/0pSdFwZ4N5zTKSznSFH3ehj02u
	 S2+ku3wE5yd6qkD29eB4rqh3qeYRZLZwDph38MKbq6OnYS+uozbMRqvk5d+48YD3uxQfI
	 BJVO3srg243G9uHb/6fsnNiT2PYx4wvdkd+eG5a4RBpbQ8FiBoH/O/rsLQaVSF6bttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=4rk0gC7e;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5EB606A321
	for <devicetree-compiler@vger.kernel.org>; Mon,  7 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=4rk0gC7e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1796631597;
	bh=2XY8POKn0QkDHkHytr2jIUSMPmy+0fcQClN+D6CMZJc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=4rk0gC7eliJBwWNWRNFWySBVgqZMedUgGIFa31uxcKnde0w1Ogt4iNScx7SddYj3X
	 5PFVH6xtBljw3gB9A3TtYZddXTOYIJE2L1BHjDrYU7npIIlpy9rlgrcZvR5A0v5+ht
	 jOVXhOCgMMqLLxsMxmqkNjOXn3+HJKVr/rRArLr+BYyjRJAOiq9v2jjbkZFpgKYQTk
	 QfbWx/rixwo3Ctxx5JqCiztdFTYOxHJGH5VkNrLqsl728xrXu2Czr3Qhitv9B+9zPS
	 LxSLmDDbu8cLqgW3V1mg+JvfvMS5KZNX4lkAL4HrLR83zlc/B/GIfHbztGh6WipYxv
	 3teAduXiNfcOg==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jjZld5sJWz4w9b; Mon, 07 Dec 2026 19:19:57 +1100 (AEDT)
Date: Mon, 7 Dec 2026 15:29:45 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 3/6] dtc: Report first-layer errors at the reference
Message-ID: <axY2OKXcUx8cQfCr@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
 <20261127201457.1837712-4-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="iA8Tvdl7ow0JIDcx"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-4-sjg@chromium.org>

--iA8Tvdl7ow0JIDcx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:46PM -0700, Simon Glass wrote:
> merge_first_ref() reports its errors at the node, while merge_ref()
> reports the same errors at the reference, since the problem is with the
> reference. So the position for an error depends on whether the source
> layer is the first one.
>=20
> Use the position of the reference in merge_first_ref() too, and update
> the merge-first-ref.dts and merge-first-ref-relative.dts tests to match.
>=20
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Simon Glass <sjg@chromium.org>

If the series need a respin, I'd suggest folding this into the
previous patch.  But I'm hoping that's not the case, so, applied.

> ---
>=20
> Changes in v6:
> - Add new patch to report first-layer errors at the reference
>=20
>  livetree.c         | 4 ++--
>  tests/run_tests.sh | 4 ++--
>  2 files changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/livetree.c b/livetree.c
> index 96f4cf2..6389dfc 100644
> --- a/livetree.c
> +++ b/livetree.c
> @@ -556,11 +556,11 @@ bool merge_first_ref(struct node **dtp, struct sour=
ce_layer *layer,
>  	bool ok =3D true;
> =20
>  	if (!plugin) {
> -		srcpos_error(layer->node->srcpos, "Error",
> +		srcpos_error(layer->ref_srcpos, "Error",
>  			     "Label or path %s not found", layer->ref);
>  		ok =3D false;
>  	} else if (is_ref_relative(layer->ref)) {
> -		srcpos_error(layer->node->srcpos, "Error",
> +		srcpos_error(layer->ref_srcpos, "Error",
>  			     "Label-relative reference %s not supported in plugin",
>  			     layer->ref);
>  		ok =3D false;
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index 58c4a38..f1f8168 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -778,9 +778,9 @@ dtc_tests () {
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/test_label_ref.dts"
>      run_wrap_error_msg_test "nonexist-node-ref2.dts:9.1-12 Label or path=
 nosuchnode not found" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/nonexist-node-ref2.dts"
> -    run_wrap_error_msg_test "merge-first-ref.dts:4.13-6.3 Label or path =
nosuchnode not found" \
> +    run_wrap_error_msg_test "merge-first-ref.dts:4.1-12 Label or path no=
suchnode not found" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-ref.dts"
> -    run_wrap_error_msg_test "merge-first-ref-relative.dts:5.15-7.3 Label=
-relative reference label/node not supported in plugin" \
> +    run_wrap_error_msg_test "merge-first-ref-relative.dts:5.1-14 Label-r=
elative reference label/node not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-ref-relative.dts"
>      run_wrap_error_msg_test "merge-labelled-relative.dts:8.11-31 Label-r=
elative reference baselabel/subnode not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-labelled-relative.dts"
> --=20
> 2.43.0
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--iA8Tvdl7ow0JIDcx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsWNjgACgkQzQJF27ox
2GcYog//TM9CBJNPryZHRJOGm6nZbTXUKIQsAY9EFoxr4WwqzwEWmkAEi/HhDKQQ
dxn9eBrOVpf7ueGYEsoHhjnyiWvoV9yKQX+DKTm461zS5aV2zbNTY7FfQ9xV31c5
HDB8RNcMGxYfZXghrALF163wpFroh1U8ykKszftswdo0/qh4qMeVES6iTYd5gebY
Be+U2qPDYYYRLtnfHi+/kVe/4DpAdDarQRKj7Ur3T8JzPpW0NUNWQnwElQvepFN/
SUxM79/KlIW7/+/jbqRLrk8ASglwGUVmo/ep5l6s3xuR1PjpBnyM6SdsZjzrJv7Z
B2BqBbhGl0Wn2LP4juKklWFqYuR3gx3za6Sm5jY5khthGtYnGoC8WPN2BYMkDV6O
J8OhcFerihS9muwB10RC1ACkeVOWLwFgopFttA6aeBCy36AF7FWYJ40tk2bHuqDG
lh2iojB8ku7WOQLvUCLVDILhSreqcHl5mTOJjCKElV9zO+VzfiIYKb39rs41Pzcc
DQ2Xo56zCjjbg+Ko8rM8yVz1sOw4Te60A2Imi8dpxCx1AUGDPZAi0K7zZQeEi0dG
0LKD/bGeYuhT1e8/zyh9kLKbLPa9c4glyHl8wuc3p94kBa9NeXZjQhjO9pYCYYrl
1kRSmVY16Srj2X9fTxJetiiBcGtxHJYt5NILWLE3QKCSKTIDBfs=
=HaJN
-----END PGP SIGNATURE-----

--iA8Tvdl7ow0JIDcx--
