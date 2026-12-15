Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312450;
	b=H8G22LVBE68NBxQOfqDpGi6pF9wJtvsZxRFnoNGIwmWlQFlgtEe6JcqtYCJzTX9benXV
	 OrxJCXC/Vlz7s5rcFsfmvnLzG8qHjkiETdDwN90DSYfNYyrP9jhLNAYfFYIghK7dNqADO
	 zMQ1b9XSdKgDJMHlwfMNaOyD4jjJLErfJYlW7Vy69BWaLtsALYzSVDHb0u6yy77ZY5oPb
	 hl/qxCc4CJb4rOAhZBHxOlN4LhK+/o+1zS9jQEcD+Ky9So99vnCV86lIJ1K55XOD14sjI
	 Pb3dqM8F/fWShEL3HUt2Jo95lB7PdPs3J5zKeF1Uq6n9q4nYXEMoM5j3aOtyPrBNY4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312450;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=toCNVXYBTW24bTE55YZrkxkEjr0eL/ZZhjFdfrnmTBc=;
	b=a28WrS+wMib3UShwsUGYZFcR3TJU0X4LzUhRO62T6Ibw7CZgEcD+/lL6ZjnIlOP2zO1Q
	 BkJVT7lnTAHQKBuWZqb8dGdDPB+cQ9E7iQjHYIHzOxlDvGstEPjfc0m8LQsgfYrFgS07F
	 f8az4se+CHVQvq0q0W9qsZKKK7MbweOGvWvdKAmfG7EmToFwW39SjxPbWjoIBHUPZsHIS
	 xrWWBonXVECGZ94qbKiDimtqSbu9CPCbVE02k8sCUpRRfHURAHbf5Pz8SJwesr883xmYj
	 n6gkT/STMtamSpvjT4oVjLuPS5j1dyj7krv0DhW5LOsmMGlFuArqWnyyVxAjsuGJhlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=4DFXVZrs;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B68606A31D
	for <devicetree-compiler@vger.kernel.org>; Tue, 15 Dec 2026 05:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=4DFXVZrs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797312447;
	bh=toCNVXYBTW24bTE55YZrkxkEjr0eL/ZZhjFdfrnmTBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=4DFXVZrsYLibLpnkDOBIuBXij2j57OFBpkQ1QBmWtj6ZGRjzf149G/u6o++6K8P4T
	 QrrIoS3PghZA8G1AcN6MLedUF4d/ONBgD3Y0qq7uaglbpdDMQzTJtY0pEehWfegaj6
	 kTQ92/11X/6ttPhpyL1pZ+QZrcpv6Ek8IXMjF6Zhunnl0K/49pw2K6j2ME98DzPf8I
	 WvlNCwU2W3r9XEmxZB7SeVmzxGfyrv4Dnv7Sbfod2QU97wvjiOV3CIgksqxV4lEDN2
	 8aTw9wS4mVXsiS5Jmjz9abuEuZRwSbdDcRP9KX2c/TMc6IrS/qereFIfeQaulSg9py
	 AX1j6udaFFWVQ==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpQXv2C1Qz4wHH; Tue, 15 Dec 2026 16:27:27 +1100 (AEDT)
Date: Tue, 15 Dec 2026 16:27:21 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 0/6] dtc: Move the merging of source layers out of the
 grammar
Message-ID: <ayDPsHvLEVJzHqEN@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="n6TwFnNH1hMyPL0/"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-1-sjg@chromium.org>

--n6TwFnNH1hMyPL0/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:43PM -0700, Simon Glass wrote:
> Note: v6 drops the eight patches which are now applied. It adds support
> for a label on a reference to the base tree in a plugin, as suggested in
> the v5 review, along with a libfdt fix for the symbol this gives.
>=20
> Note: As of v4, this series mostly moves the merge code. The merge still
> happens during parsing, so none of the problems below are fixed yet.
> Once this one is sorted out, a new series will be started.
>=20
> The parser merges each source layer of a dts file into the tree as soon
> as it is parsed, so nothing can look at a source layer on its own. Here
> a source layer is a top-level part of a dts file, such as
> &label { ... }; or /delete-node/ &label;, not an overlay's fragment@N
> node.
>=20
> This causes several problems:
>=20
> - A repeated node or property name gives a check failure in the first
>   source layer, but silently overwrites when it is in a later one
> - Deletes cannot be dealt with consistently
> - Checks which need the whole tree give false positives for a plugin,
>   yet checks which do not need it cannot run before the merge
>=20
> The ultimate aim is to run most checks on each source layer before it is
> merged, and only those which need the whole tree afterwards. For this to
> work, we need the merge to come after dt_from_source() and
> build_dt_info() have returned.
>=20
> As a first step, move the merge logic out of the grammar actions into
> livetree.c, one action at a time, passing each source layer in a new
> struct source_layer. The next series will have the parser return a list
> of source layers for main() to merge, then add a plugin's overlay
> fragments (fragment@N nodes) after the merge, rather than during it.
>=20
> The output of these moves does not change. The only change to the
> errors is that some are now reported at the reference: in a plugin, a
> label-relative reference in a source layer which adds a label, and any
> error in the first source layer.
>=20
> Moving the labelled-reference merge shows up a gap: in a plugin, a label
> on a reference to a node in the base tree gives an error, or a syntax
> error in the first source layer. An overlay can add such a label by
> putting it on an __overlay__ node, so make dtc do this, and fix the
> symbol which libfdt makes for it when applying the overlay.
>=20
> At each commit, make check passes and dtc gives the same output and
> messages for every .dts and .dtso file in Linux
> v7.3-12284-g3799eeb906c9.

I've merged and push this now, since I think it's an improvement over
what we had.  I don't think this is the end point though - we still
want to move the invocation of the merge functions from the parser to
main(), at least.

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--n6TwFnNH1hMyPL0/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsgz7AACgkQzQJF27ox
2GeprRAAlU3j7rTZ6IdbrQtg4pdn1/u5kjw0h6G7nk+Q+4+psBs8IWRuPx/9T5sj
WshdbyOa5xs1sLzDSPj9cjgFmreRxvRchRJpWyA7io+/u0PnpZ/TUH/QOlxnNU/C
XK6N8JRVIqDYldZzE7U5H71P0D2glj+3EmtWtId+m89FqUqgXHTEeNP7tPa51PVG
YE0OnA7S1hGyT1mHr4lJBxxE+h3TTW1o16gFoaReff9LCLz6hdeXbuYCjlMptkl9
fNLOwyA+iVbI4jv/6t9bYTqyO4Snly0oL3mJ3D9bm5ewlSgNQmda8oDUQawvm0AS
unpuJB6JtxPDV4H9ikikenJz5cPr40fmYCkWGd/DpV6xl3r0YRXO6Ews7nWUSfKT
8dJmTvmb77OA8olizz4SdzCh6o+0bBJPJajUN874z9jtvIXiDVeTLs9YAIohV0P8
YbzffR6elDSdo0bPSXmiSr3A5iKOPMv8frx9E8itMBe+Jy0hYPBJbuU3gBgNKXuQ
4frFF6etgjqhVcrJsqtQ71xiHoe2vDICYQx0SsADAWu57ALVUD4cVujgN8nqAEXP
AGxW/Kai678jCSG8zqeQ6zy1QR1GADkWxLCX1zdn6/vehGUn6FAzokKbYTVrg/f5
tpqzofsyN2LDSsRNgo7h1Bi3e+Sx3JzCcugVtWMlMfU11u7yM1E=
=YyZB
-----END PGP SIGNATURE-----

--n6TwFnNH1hMyPL0/--
