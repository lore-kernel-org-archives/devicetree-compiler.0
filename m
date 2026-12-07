Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631607;
	b=2cb/NbsXvUCX2kGZhP9cpG/ZyfFfrGJoMmb54w4aWD5G6FOhQijrwaRouQCZsNVb4LGk
	 vhCy8PSNccidVQ/kEmqWHruvAmfVajTD5wuMVMaTxwfuk0uqv6eAhiww1rsbCuJzNZooL
	 V9Afafyje1qnz0Fkq5ic0TQvaOzot6o3UNKry2DxExda+Dec+jaokv8OwFBZ2NrCp8JQO
	 wYt9Rg4Cqv1iHuVL9+GonuT5Gl9LyTbDjBbWYKGU2x9UOynpxooE2a8x53xGLygberwKk
	 04gyMN1+m+2JnEKY/2Unr7Mtf7iu50XYpwtavYi6v5eafYrqDSjeRSypP//PbjvspMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631607;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qerYwPBt3QULzTQswu0okub8mEjGnaCtbr2VXDVi4zw=;
	b=jBMh9euiGCzXC8YzjgfEQC50GW9FPvGCYaDEvNqvMCMc3oIPkkflAhdEZXsk+wKTq00Y
	 Ip8UObhAIHQryg/++bGJtfF2vwor/4xg99KGx6GqJotyC1U/cVzCAC9ohVf1PyAFM02q3
	 6fZKSRnp5Gur4yCwwXKMn+PpXnuUneQ4LzIxDJ9/hXALhLE+PnIskjVPPvZw/nct/0vqH
	 DQIC1Nz3Thv7Wz1IbKP0AkZBcQeVbwDs3fWVz5ewb5Igw+GHwoPzSUjN6IvfZva/lRWzr
	 ZlQ2MT5T2P4NwItUxQZngfGkaK1QuBmYTQxRV6P+pi+eHAXaWtwJMc2HyKUsV5bs4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=Zm55iiHj;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDBD606A31D
	for <devicetree-compiler@vger.kernel.org>; Mon,  7 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=Zm55iiHj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1796631597;
	bh=qerYwPBt3QULzTQswu0okub8mEjGnaCtbr2VXDVi4zw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Zm55iiHjFeVn0OALbZW7Oj7BTexF8efD5pBFbIgurgE+n8oGXCUQqpkpPplOfT7wH
	 PdiSlnmwsc2OP/SRgzJWJL/TRh64Kx3apMzu5uZP+3+BCgFf222u10VVrBmI4FoFpL
	 ujd7z4IRbgsR7mfBQNAEofsYAHBSq8vtMspz3VWW9z474pTMf/Gi5eN3b1WsfYM+ng
	 xRSqzZYuNx64QLGLk8Jd772d5ujJtZlV2BJw6iP1XK5N0aF1WS4p0CtgKXmTRzO0ib
	 y9f+muR0Tw/BRCcZoJztqkKp+KJ1LNshdtFDsczY16bMdfDu3cH/UodHmFZXa/hAJH
	 yKl+9ispM8pgg==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jjZld5jpmz4w1b; Mon, 07 Dec 2026 19:19:57 +1100 (AEDT)
Date: Mon, 7 Dec 2026 15:21:41 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 1/6] dtc: Move labelled-reference handling out of the
 grammar
Message-ID: <axY0VAU46IhR_Ttd@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
 <20261127201457.1837712-2-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="qau7IKrms55Kc7qx"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-2-sjg@chromium.org>

--qau7IKrms55Kc7qx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:44PM -0700, Simon Glass wrote:
> The grammar action for a top-level label: &ref { ... } holds its merge
> logic, which adds the label to the node referred to.
>=20
> Move it into merge_ref(), passing it a struct source_layer with the
> label.
>=20
> The output does not change. In a plugin, the error for a label-relative
> reference now gives the position of the reference rather than the label,
> since the problem is with the reference. Update the
> merge-labelled-relative.dts test to match.
>=20
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Simon Glass <sjg@chromium.org>

[snip]
> @@ -565,7 +567,7 @@ bool merge_ref(struct node *dt, struct source_layer *=
layer, bool plugin)
>  				     layer->ref);
>  			ok =3D false;
>  		}
> -		if (layer->ref[0] =3D=3D '/' || !target) {
> +		if (!layer->label && (layer->ref[0] =3D=3D '/' || !target)) {

The purpose of the !layer->label is hard to discern without context,
and if we hit that test we'll certainly get a misleading error
message.  I'm applying anyway, since I see that you fix this up as
discussed later in the series.  For future, reference, though, if you
can't avoid this sort of confusing temporary change, it's best to
explain it in either a comment or the commit message.

>  			/* Add a fragment@N node for the reference */
>  			add_orphan_node(dt, layer->node, layer->ref);
>  			return ok;
> @@ -577,6 +579,8 @@ bool merge_ref(struct node *dt, struct source_layer *=
layer, bool plugin)
>  			     "Label or path %s not found", layer->ref);
>  		return false;
>  	}
> +	if (layer->label)
> +		add_label(&target->labels, layer->label);
>  	merge_nodes(target, layer->node);
> =20
>  	return ok;
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index 467a9dc..58c4a38 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -782,7 +782,7 @@ dtc_tests () {
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-ref.dts"
>      run_wrap_error_msg_test "merge-first-ref-relative.dts:5.15-7.3 Label=
-relative reference label/node not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-first-ref-relative.dts"
> -    run_wrap_error_msg_test "merge-labelled-relative.dts:8.1-10 Label-re=
lative reference baselabel/subnode not supported in plugin" \
> +    run_wrap_error_msg_test "merge-labelled-relative.dts:8.11-31 Label-r=
elative reference baselabel/subnode not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-labelled-relative.dts"
>      run_wrap_error_msg_test "merge-path-relative.dts:8.1-18 Label-relati=
ve reference baselabel/node not supported in plugin" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-path-relative.dts"
> --=20
> 2.43.0
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--qau7IKrms55Kc7qx
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsWNFQACgkQzQJF27ox
2GeWIA/+Kz3riiyppUcM7e2qt0UOx5YvHS1l1fRH8sazG3yuIU6Qxv1Y2jqVXe3v
Nflo5aHXi3/rlvqaBAbll5BapY6J/BwuhQheRJsa7dllKQRibMoKdga3m5FVDsPI
B/JzCE5KyuLcsvxPxr6BUb2V8sFXs1JL9q6MDluNHO7h707y1Q6/1q5paFWm7Xqj
Xq+hnJ80eA8rBtwIzgCUq9IY74M/aW5T2LgUyPD7Iifc7Lhlh/Ai7odL5RTWrtV4
cAay3JKRI+g4CtklQusyIECmG0IGb9vtaGKJrg9l1ddotqYWW3prjKZVCnaTTQBQ
II8Z3kYnY/G33IYZ6iNjUvPCUtFKAejU4eEg0iPyrPFXqjODbfIzUXg7+MR8t1/l
zpsDLqACoQYiwmafpqyNojusgMcVdRr4H9XdiMIj/tnqNtgUo3H9Wc8waDFS+M/I
8ITgQlfXx799psGVM4uOi7K1RPAGLI7C5qopMKMOF/mTqck4cv0jenkypnbuptaG
lo7Oq4s2nbFi+36Mz/8h6Te93Z55WEQS6qNacmNGJ9oAX1lq9+VTajyv4mGYqRIm
gHpLod3lfGXjGV8uJqj2ZHdNKhYcpj6laSnn5ZnWUcCcjuDpB2FUd+FDpClbmN0w
Ye4/fArYAjFNkwuKlfoQslcIGN/EdW9QGQJwrqOFAxjCU0h4mlE=
=5SUe
-----END PGP SIGNATURE-----

--qau7IKrms55Kc7qx--
