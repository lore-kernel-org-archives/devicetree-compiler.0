Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631607;
	b=tNaEFtbSGUgVDKJwqwnVrpLr6R5xSUAQEaF4Uaojn0SqjmuWKhEL16bfH2ctd8UiOjEN
	 ikgSHhAbAypRKVOq3F6PrBjIKrljxEIoNM1vU5gniowNYEcvpNu6/mE2VXc68xtC2yuOz
	 7Rw+NfqsJXUe0Ctf0AnaCHAmGIM+4+ZiOZYoaPO0gbKEOd0rYBfVG/VSZ9MX0jHxPhyeq
	 c2NoNYyBNRJsKib9le+BWNu7sTshqsMfGT5vQWqtgKoMC1qFgfGJjxlEoPpSlD+odlR4z
	 hCR+8Gb6CzONDqL5uB6cDgiq2jdwPmk7GLXbfs5eLsYrhn5aw/mn2vCS9VLelHra+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631607;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BTpw/24Ijhnlj6mqkTfbKb6HdOJzBD4dF77AHCTjgXQ=;
	b=BWlHeFSqmHPAY3ahYrzXHlg41vUsObXgO0CdiUXUpTEpmtmajtIbUJxjDqvna99bBnhn
	 EWNm07nz4ifW27Dq2JCr76/hJBFTv1LzJK9J/QVMJJEBYDnjfef/jzJVIB/OrXg0YjGJL
	 fXSU2SE/SpCXwTRYWQINXiCSoHkuJfh59+SgeCbp0ZKslKdIMIBP5VRXseMxk1AkJ9ArY
	 Fw11WCj7r7ywQjKe5IvizgtupLw2rRIn/+amKitD9VfffoWFSphdxjsm5GgWQHmsnBKUU
	 w8t8mnjAHIZuqcNTw1K6erKI79GqVBALXf5LkGDxK6NvoaWGsP8f/By9ZebwFbs12WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=xYtf3rGS;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDDD606A31F
	for <devicetree-compiler@vger.kernel.org>; Mon,  7 Dec 2026 08:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=xYtf3rGS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1796631597;
	bh=BTpw/24Ijhnlj6mqkTfbKb6HdOJzBD4dF77AHCTjgXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=xYtf3rGSJgkIF9+8zoBQj0lszUI5jDeiFPvOc4DEfHZNHLNVd6GB3S1rPQfz3dHPV
	 1vLtr5oWAjQWdTEEnRUX9y9hRPFcyM1AzPOIGCc5EsBX+NqItzWaputDluLGzHZpZR
	 I4pOM4l39lgoN766VslDFXA1iDjMa3AWV4qsKwuwqF9DZGqaFGjqPc4XHwqEsOpWDH
	 /UU+rpGYMwsSZi5uq9s3o3zxVS/dPuqDDVNjQohWuvFKc6mvINAxJziTOMA3kM1lBY
	 aAme3+z+/NA90SZMljB8asuA7ogwY9VADTOp/NldNWxzReTdDnFjycDYp4jM/6sKXH
	 y5sYSvaVyFYUA==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jjZld5wwtz4w9y; Mon, 07 Dec 2026 19:19:57 +1100 (AEDT)
Date: Mon, 7 Dec 2026 15:39:17 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 4/6] libfdt: Drop the trailing / from a symbol for
 __overlay__
Message-ID: <axY4dKJrHKyNE_wE@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
 <20261127201457.1837712-5-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="WX/SlwnCt4QIBamA"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-5-sjg@chromium.org>

--WX/SlwnCt4QIBamA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:47PM -0700, Simon Glass wrote:
> When an overlay has a label on an __overlay__ node, its symbol is
> /fragment@N/__overlay__ and overlay_symbol_update() turns this into the
> path of the target with a / on the end, such as /foonode/ for the
> stacked_overlay_addlabel.dts test. The symbol should be the path of the
> target itself, /foonode in this case.
>=20
> Only add the / and the relative path if there is a relative path, or the
> target is the root node.
>=20
> Check the symbol in the stacked_overlay_addlabel.dts test. Add
> stacked_overlay_symbols.dts to check the symbols for a root target, with
> and without a relative path, and for a phandle target.
>=20
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Simon Glass <sjg@chromium.org>

Applied, thanks.

> ---
>=20
> Changes in v6:
> - Add new patch to drop the trailing / from a symbol for __overlay__
>=20
>  libfdt/fdt_overlay.c              | 12 ++++++++----
>  tests/run_tests.sh                | 12 ++++++++++++
>  tests/stacked_overlay_symbols.dts | 19 +++++++++++++++++++
>  3 files changed, 39 insertions(+), 4 deletions(-)
>  create mode 100644 tests/stacked_overlay_symbols.dts
>=20
> diff --git a/libfdt/fdt_overlay.c b/libfdt/fdt_overlay.c
> index b7da3dd..dbec307 100644
> --- a/libfdt/fdt_overlay.c
> +++ b/libfdt/fdt_overlay.c
> @@ -1119,7 +1119,8 @@ static int overlay_symbol_update(void *fdt, void *f=
dto)
>  		}
> =20
>  		ret =3D fdt_setprop_placeholder(fdt, root_sym, name,
> -				len + (len > 1) + rel_path_len + 1, &p);
> +				len + (len > 1 && rel_path_len) +
> +				rel_path_len + 1, &p);
>  		if (ret < 0)
>  			return ret;
> =20
> @@ -1143,9 +1144,12 @@ static int overlay_symbol_update(void *fdt, void *=
fdto)
>  		} else
>  			len--;
> =20
> -		buf[len] =3D '/';
> -		memcpy(buf + len + 1, rel_path, rel_path_len);
> -		buf[len + 1 + rel_path_len] =3D '\0';
> +		/* add the relative path, unless the symbol is the target */
> +		if (!len || rel_path_len) {
> +			buf[len] =3D '/';
> +			memcpy(buf + len + 1, rel_path, rel_path_len);
> +			buf[len + 1 + rel_path_len] =3D '\0';
> +		}
>  	}
> =20
>  	return 0;
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index f1f8168..54f2efb 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -1186,6 +1186,18 @@ fdtoverlay_tests() {
>      run_dtc_test -@ -I dts -O dtb -o $stacked_addlabeldtb $stacked_addla=
bel
> =20
>      run_fdtoverlay_test baz "/foonode/barnode/baznode" "baz-property" "-=
ts" ${stacked_base_nolabeldtb} ${stacked_addlabel_targetdtb} ${stacked_addl=
abeldtb} ${stacked_bardtb} ${stacked_bazdtb}
> +    run_fdtoverlay_test "/foonode" "/__symbols__" "foo" "-ts" ${stacked_=
base_nolabeldtb} ${stacked_addlabel_targetdtb} ${stacked_addlabeldtb}
> +
> +    # test the symbols for a root target and a phandle target
> +    stacked_symbols=3D"$SRCDIR/stacked_overlay_symbols.dts"
> +    stacked_symbolsdtb=3Dstacked_overlay_symbols.test.dtb
> +    stacked_symbols_targetdtb=3Dstacked_overlay_target_symbols.fdtoverla=
y.test.dtb
> +
> +    run_dtc_test -@ -I dts -O dtb -o $stacked_symbolsdtb $stacked_symbols
> +
> +    run_fdtoverlay_test "/" "/__symbols__" "root" "-ts" ${stacked_basedt=
b} ${stacked_symbols_targetdtb} ${stacked_symbolsdtb}
> +    run_fdtoverlay_test "/rootnode" "/__symbols__" "rootsub" "-ts" ${sta=
cked_basedtb} ${stacked_symbols_targetdtb} ${stacked_symbolsdtb}
> +    run_fdtoverlay_test "/foonode" "/__symbols__" "phfoo" "-ts" ${stacke=
d_basedtb} ${stacked_symbols_targetdtb} ${stacked_symbolsdtb}
> =20
>      # verify that phandles are not overwritten
>      run_dtc_test -@ -I dts -O dtb -o overlay_base_phandle.test.dtb "$SRC=
DIR/overlay_base_phandle.dts"
> diff --git a/tests/stacked_overlay_symbols.dts b/tests/stacked_overlay_sy=
mbols.dts
> new file mode 100644
> index 0000000..4c9ff22
> --- /dev/null
> +++ b/tests/stacked_overlay_symbols.dts
> @@ -0,0 +1,19 @@
> +/dts-v1/;
> +/plugin/;
> +/ {
> +	fragment@0 {
> +		target-path =3D "/";
> +		root: __overlay__ {
> +			rootsub: rootnode {
> +				rootnode-property;
> +			};
> +		};
> +	};
> +
> +	fragment@1 {
> +		target =3D <&foo>;
> +		phfoo: __overlay__ {
> +			overlay-property;
> +		};
> +	};
> +};
> --=20
> 2.43.0
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--WX/SlwnCt4QIBamA
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsWOHQACgkQzQJF27ox
2Gf8DA//Q9wr1iXObKsIVTIJTuB+yb+lNwDNzbHMsAyhxobaw4VDogLsZzTJBqPZ
lbW41mggsl98Qb6iGyGSCG4L3eyQoqZhv3vAMu05ORhRCi1o153iI7YQCyshWpzE
9/NItoIPyIgs+ciIMR71d3Fh414DEUQcCWLEZO7lSEyfSvaLgW3GEVO2lMTgu1o1
I+XoVOEHlQzUaIV5E/M/+NTtQRxz4+y69DduuGtERaPY51Uof8dosUBJ/i5xb9ei
1aRsvxfcFSdqxYDYQpd4dLWDuxyiDlOtYX5HtZdwqWFzQuUmjQNuzu86GiXxeSfz
8D0TXtnSgthjxmckBUVdnqnjcLPh6yeztcdCog4mKy90PkDNlyfkC0A6U8bt6zBQ
BAoggLgsbl/o1iipKpq7feV5hQecyMEggTT8OVqVAJ23TlKtN/i8TsmCxcBGVJ/d
xd7qVxkJAmwTjHoV8AJJafs2/y0urQu28R9i1PtFOFsNhlPtoIaZzHOEW/zsPnxn
9MRv2RX1NdNKOXVvNIOv5Iig5+BrmGt4KQBe5U2z8ZB7gvVp7svVl+bd6bGoGDFP
7BpC0laKPQCwLCmIeRm9uKH/oUQS0HUBGPzT3geuXwreQvIR9u8uoIl56+MmDGbc
OgSLJvexFq170TZ+VtjfamykraldETUfrRyxR/C7ZVsbFabNN1Q=
=6dGG
-----END PGP SIGNATURE-----

--WX/SlwnCt4QIBamA--
