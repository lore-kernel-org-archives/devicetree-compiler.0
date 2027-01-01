Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767128;
	b=yuwHd0xR1K5h9RUiRmlnTNM/EP49BkbIIDOJtq+0VHHhfuH0pWYEQsw9gyeC25o9LBZx
	 WtDzThO9sZ/ccM3kduDhnnd58Lqsyj0eLNZdaVKS89MEOwTsSM0r60VHpydLo6cPlUeSB
	 65cttsE1MekO1GG50v9d6mF2i9/iqNcm03IgahRtLBj8SA2UZjRVZQyCxqkb9IfATS1pK
	 L18JPBRDt7TDLuR8lMNLn8La0v5Yxq6fokSumCaPFzHM/KO10lBO8+2F3R0XJPn2U52NN
	 1AHTXl42vImmeYeKp7kxhkNPzuZme3eASAVcHaMUTPUdUApFi4MblO3FODiMXPjC/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767128;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zj3y21qf1aZVuX895BjXdQKDbM0AqAIGnyhc3nLQ8Ek=;
	b=DM6GVy+rTpYEZIVDtODDTaVKrzFImx29leVqu01a/GgJbmpodPuAHoszgYiFLzxPQ5Ef
	 03jFHcKQYY31TXJ9qbT4Xp7OwQzm39ht57m3t8pW+QDToB0X0Asqv4s2pf4bqED9VbSKZ
	 NFOZcMnpH4tWH4GhTIpTwH2BiFLvTQSH8jKg4IMEANNzwTiYo8TBIGzkbJe79grUHd/1w
	 WKYViJ297NyE6MJNyT4ng5FlvhLBVOjUbkChoy8TRni1qnO35iryzrWKmZUmo4SnJ7lfA
	 CUfd/BWrU3S+QKoWn/0q2/L8n6QsD6rgXzs2wGP30RQMdIa9NwFTXRKXwxI4wYDMlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=5A0is4gD;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D270F606A31F;
	Fri,  1 Jan 2027 01:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D270F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=5A0is4gD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1798767116;
	bh=zj3y21qf1aZVuX895BjXdQKDbM0AqAIGnyhc3nLQ8Ek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=5A0is4gDnc8n9X/d/dnA8RXSRdpLiZBAfDdOyXk+lToh8JpwlGuVBOdGKxXhCNH92
	 J3WyNz1RzunEK+zfcwdr/aP0eIcS+IMpNjlxZfmGtppTklbfgNN9uejSDHrhA1aqqS
	 bx9BhwQFFWL50p3tt4MgmLJHI12tbDKE0pZUjtBXfnmo9btSpQB7jVRqdJGwn/eiMz
	 o1K7LMrPMYuwnVKhCuWlJ/kIS4PF+ozpvNy8XBv7Nrgn4IBDQ2m46snKc+1XYuoPQy
	 nyXg0IEetPhlV4IhSDZBVLUI5rb0FlVXo8GDDzChAuXT4FE2/jWaGr6IMKftcIBjVd
	 /3cN/pdq2eg6g==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4k0mWJ6Gv0z4w91; Fri, 01 Jan 2027 12:31:56 +1100 (AEDT)
Date: Fri, 1 Jan 2027 12:31:48 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Douglas Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Simon Glass <sjg@chromium.org>,
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Brian Norris <briannorris@chromium.org>,
	David Laight <david.laight.linux@gmail.com>,
	Julius Werner <jwerner@chromium.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Chen-Yu Tsai <wenst@chromium.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/8] libfdt: Check NUL byte before memcmp() in
 fdt_find_string_len_()
Message-ID: <azcB9XtnKZ2DlvO6@gractus.seuss>
References: <20261204153756.1926794-1-dianders@chromium.org>
 <20261204153756.1926794-2-dianders@chromium.org>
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
	protocol="application/pgp-signature"; boundary="3x0vA0ihW6P5PC1H"
Content-Disposition: inline
In-Reply-To: <20261204153756.1926794-2-dianders@chromium.org>

--3x0vA0ihW6P5PC1H
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 07:36:38AM -0800, Douglas Anderson wrote:
> In `fdt_find_string_len_()`, commit c954f9dd8357 ("libfdt: Speed up
> fdt_find_string_len_() with memchr()") bounds `p` by `last =3D strtab +
> tabsize - (slen + 1)`, so `p[slen]` is always within `strtab`.
>=20
> Check `p[slen] =3D=3D '\0'` before `memcmp(p, s, slen) =3D=3D 0` so that
> candidate `s[0]` matches whose remaining length to `'\0'` is not `slen`
> skip calling `memcmp()`. On a real 855-string (11,259-byte) Qualcomm
> DTB `dt_strings` block, this cuts `memcmp()` calls during table
> construction from ~187k to ~14k (~20% faster overall at `-O2`).
>=20
> Suggested-by: David Laight <david.laight.linux@gmail.com>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>

This makes sense independent of the rest of the series, merged.


> ---
>=20
> Changes in v5:
> - New follow-up patch checking p[slen] =3D=3D '\0' before memcmp() in
>   fdt_find_string_len_() (David Laight)
>=20
>  libfdt/fdt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/libfdt/fdt.c b/libfdt/fdt.c
> index c7cedfba7815..403063787873 100644
> --- a/libfdt/fdt.c
> +++ b/libfdt/fdt.c
> @@ -358,7 +358,7 @@ const char *fdt_find_string_len_(const char *strtab, =
int tabsize, const char *s,
> =20
>  	last =3D strtab + tabsize - (slen + 1);
>  	while (p <=3D last && (p =3D memchr(p, s[0], last - p + 1)) !=3D NULL) {
> -		if (memcmp(p, s, slen) =3D=3D 0 && p[slen] =3D=3D '\0')
> +		if (p[slen] =3D=3D '\0' && memcmp(p, s, slen) =3D=3D 0)
>  			return p;
>  		p++;
>  	}
> --=20
> 2.56.1.987.g2ec0ab4260-goog
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--3x0vA0ihW6P5PC1H
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAms3AfUACgkQzQJF27ox
2GeMuw//b6rRDNfeu7659/mZH3v7iY1kXd108HOen78RFmSPWDOuC9fYvN+i3JGQ
cuYLvh04IonGHuC1pt9xXBASYHY+IPjkPcgSroWQN+ADsv/+BuVK5ptdevmh/Nx7
xY/av7PM91GBZrBChlmYpAwgpqV9If+qo7iMUgRhCtiCjxbhgW9gQL5EfXAHsyiY
c/he7/hUqfGb7viiZAlgas7zp+KS/UreEu6irIn2ROuOB7dtTWirnw711IBoLjWs
LE/CAoeB9uPWn+KDa3pEniNokgpgCKD8ScieaDt//34XUNfUBq4EEVuR+T8iE4FS
H0Rf4lg+yVBRuD/Ym/BivwIR39CuZ7uguLuGvkonLiTIulCvKFG8ofT+b5PjJ53/
LSuEqfqiqLN4tcu1m3LzU0N9VLbL1sQuXXEbyc1+i8mA3DhZA3OvlSlbQyz+shsE
O7NHXzb+jWKc/RLz+WXuaz76SvmaO6GTcKyvxZUSCpRLc9/uVxMjhJ6KJnRqAnNG
AzpxOc61npzfbQlvWeKILXXIZM6Mz5gt6W9GFT1LRsPBBVdorRlif/N3fTf8FaGq
g3wMlfzmGxm6kiuGRRmkRsYucumsWQjm0ynaKkjXsaoEmCZnR/nAXIHfICOKFDpO
u3RTzHRFdliGY1pC7ZLRLBeFuGH9utQZ/AyrppnpqC5ptKYuFD4=
=xm1q
-----END PGP SIGNATURE-----

--3x0vA0ihW6P5PC1H--
