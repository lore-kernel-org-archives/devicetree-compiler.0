Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310000;
	b=i05ZxlTLcOQTjUcHsRZghvh0DuunV2h+3hs3T5Nx425v8vB3rLA0VWrJLg+4IdQtvoNU
	 CfbmT45bxij/AnbjW1juJeoDyCvHGAETAq0XgpbTB78S+3XGulOR4GIYvmIeNc/T6hxFM
	 78wu8Q47hF2W+3HwaP9aVfw/0uZ3QMQdf3IojK2Ko4xzPBRWhWqamvPJLzAg/TZ3ON76n
	 INuiPqyAZC+31APOEHhV61Jme5d6iK5t4gRrIwS9u6c3HDUGOxenSyvz6AG8c8JzKId7T
	 miJy6YOvtJu1DHncgTHcDN+8Rpyx62WK8FgLNCyv3SLNxvRpi27cPxe9THexCekSsdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310000;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SwpAUXWU24eolFzlki7z6/D4wOnTnxs3BJuzQDlZZNU=;
	b=q89hjEoclg8DVJDyzlriSeASbljAs5qJ0gH9CNFWQtNWwlgNdnRRRy9rbhuaF7RIBhdP
	 HGxdWDobdlkZ5jCeCJgMIyY8kB2Rg42TJUr+lZimp4GNoldAWIM39og/JXkGLNAWdDPxf
	 mmkny1FEJcmVohc/LxE/Ogl948Xd23vmiuWfv7RfuY5El5Vgi5w7huawA3u6rrHfc8+7t
	 GaxmXjbzmP2ZQGqZL6ZcQUENT+AfF8IdKbOKLGnNm3/9dr2t1B/EfnvDflENhsR7x3LUu
	 O3mnsMcn8hrh0rsakoSCppAlx820ba2mentqzi3Coo2rA45fNeui4S79JQAhcIiaYcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gibson.dropbear.id.au;
	spf=pass smtp.mailfrom=gandalf.ozlabs.org;
	dkim=pass header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=aXotcFRm;
	arc=none smtp.remote-ip=150.107.74.76
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C4E606A31D
	for <devicetree-compiler@vger.kernel.org>; Tue, 15 Dec 2026 04:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gibson.dropbear.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gandalf.ozlabs.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gibson.dropbear.id.au header.i=@gibson.dropbear.id.au header.a=rsa-sha256 header.s=202612 header.b=aXotcFRm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=gibson.dropbear.id.au; s=202612; t=1797309990;
	bh=SwpAUXWU24eolFzlki7z6/D4wOnTnxs3BJuzQDlZZNU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=aXotcFRmghwKxpdZv7lRDlG1YuBC36vsuRuvs0NDAkSrvkpGNJZeZO2Tohxv9W7m9
	 HlvTAxzOtYT0PGA2xLTljPLcIfvEaCT27+tnuu25b15fEyLQhEO4UKmfF/OkTbM4YZ
	 tDGgZB2rVZkXpVBwZK4IdEmUKfhmlShNzV1O2PTFQSFOoU2E441gMCSbeaSDzZIDUj
	 NbQGFvLjfnh81CTc0YI1o7ip657dIT8QRjugTbS+78uly4naM+wxo+sD/O4XKDHlYu
	 NwUS+BF6eUleGhDAvcXfWNh71ha/bJ58E96vakKBf0zkO1h8//QqLAyMo0sgTWyb7u
	 asZp6mewfjodg==
Received: by gandalf.ozlabs.org (Postfix, from userid 1007)
	id 4jpPdf4mHlz4wHH; Tue, 15 Dec 2026 15:46:30 +1100 (AEDT)
Date: Tue, 15 Dec 2026 15:46:19 +1100
From: David Gibson <david@gibson.dropbear.id.au>
To: Simon Glass <sjg@chromium.org>
Cc: Devicetree Compiler <devicetree-compiler@vger.kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: Re: [PATCH v6 5/6] dtc: Allow a label on a reference to the base tree
Message-ID: <ayDGFqxz6h4WOf5k@gractus.seuss>
References: <20261127201457.1837712-1-sjg@chromium.org>
 <20261127201457.1837712-6-sjg@chromium.org>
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
	protocol="application/pgp-signature"; boundary="rHbZ4WzcZ4oaJvEi"
Content-Disposition: inline
In-Reply-To: <20261127201457.1837712-6-sjg@chromium.org>

--rHbZ4WzcZ4oaJvEi
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 01:14:48PM -0700, Simon Glass wrote:
> In a plugin, label: &ref { ... }; gives an error unless ref is a node in
> the plugin itself. But an overlay can add a label to a node in the base
> tree, by putting the label on the __overlay__ node of its fragment@N
> node, which libfdt supports.
>=20
> Make an overlay fragment for such a source layer, as when it has no
> label, and add the label to its __overlay__ node.
>=20
> A path now always refers to the base tree, even with a label, so
> label: &{/node} { ... }; no longer adds the label to a /node in the
> plugin.

Huh, I hadn't even realised that.  Good to have that inconsistency
removed.

> With -@, dtc gives each labelled node a phandle, including an
> __overlay__ node, and libfdt copies this to the target when it applies
> the overlay. This leaves two problems to deal with later:
>=20
> - If two source layers label the same node in the base tree, each
>   __overlay__ node has its own phandle and the second replaces the
>   first, so a reference to the first label within the overlay is left
>   dangling
> - libfdt before v1.7.1 fails to apply the overlay if the target is given
>   by a label and already has a phandle
>=20
> One option is to give an __overlay__ node a phandle only when something
> refers to it.

Oof, yeah, that's pretty nasty, we should definitely try to fix that.
If I'm understanding correctly I don't _think_ that oddity is
restricted to labelled source layers though, right?

> Rename merge-labelled-missing.dts to merge-labelled-base.dts, add a
> second label on the same node and check the symbols, both in the plugin
> and after fdtoverlay applies it to a base tree.
>=20
> Suggested-by: David Gibson <david@gibson.dropbear.id.au>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Simon Glass <sjg@chromium.org>
> ---
>=20
> Changes in v6:
> - Add new patch to allow a label on a reference to the base tree
>=20
>  livetree.c                         |  9 +++++----
>  tests/merge-labelled-base-tree.dts |  9 +++++++++
>  tests/merge-labelled-base.dts      | 19 +++++++++++++++++++
>  tests/merge-labelled-missing.dts   | 14 --------------
>  tests/run_tests.sh                 | 29 +++++++++++++++++++++++++----
>  5 files changed, 58 insertions(+), 22 deletions(-)
>  create mode 100644 tests/merge-labelled-base-tree.dts
>  create mode 100644 tests/merge-labelled-base.dts
>  delete mode 100644 tests/merge-labelled-missing.dts
>=20
> diff --git a/livetree.c b/livetree.c
> index 6389dfc..7ade91e 100644
> --- a/livetree.c
> +++ b/livetree.c
> @@ -577,9 +577,8 @@ bool merge_first_ref(struct node **dtp, struct source=
_layer *layer,
>   * to, adding any label in the source layer to that node.
>   *
>   * In a plugin, a path always refers to the base tree and a label may do=
 so, if
> - * it is not found. In both cases, the source layer becomes an overlay f=
ragment.
> - * A source layer which adds a label is not handled in this way: it must=
 refer
> - * to a node in the plugin, or it is an error.
> + * it is not found. In both cases, the source layer becomes an overlay f=
ragment,
> + * with any label on its __overlay__ node.
>   *
>   * Returns true on success, false on an error, which has been reported.
>   */
> @@ -596,8 +595,10 @@ bool merge_ref(struct node *dt, struct source_layer =
*layer, bool plugin)
>  				     layer->ref);
>  			ok =3D false;
>  		}
> -		if (!layer->label && (layer->ref[0] =3D=3D '/' || !target)) {
> +		if (layer->ref[0] =3D=3D '/' || !target) {
>  			/* Add a fragment@N node for the reference */
> +			if (layer->label)
> +				add_label(&layer->node->labels, layer->label);
>  			add_orphan_node(dt, layer->node, layer->ref);
>  			return ok;
>  		}
> diff --git a/tests/merge-labelled-base-tree.dts b/tests/merge-labelled-ba=
se-tree.dts
> new file mode 100644
> index 0000000..47fad61
> --- /dev/null
> +++ b/tests/merge-labelled-base-tree.dts
> @@ -0,0 +1,9 @@
> +/dts-v1/;
> +
> +/ {
> +	baselabel: node {
> +	};
> +
> +	basenode {
> +	};
> +};
> diff --git a/tests/merge-labelled-base.dts b/tests/merge-labelled-base.dts
> new file mode 100644
> index 0000000..76fcb83
> --- /dev/null
> +++ b/tests/merge-labelled-base.dts
> @@ -0,0 +1,19 @@
> +/dts-v1/;
> +/plugin/;
> +
> +/ {
> +};
> +
> +/* A label on a node in the base tree goes on the __overlay__ node */
> +newlabel1: &baselabel {
> +	prop1;
> +};
> +
> +newlabel2: &{/basenode} {
> +	prop2;
> +};
> +
> +/* Each source layer has its own overlay fragment, even for the same nod=
e */
> +newlabel3: &baselabel {
> +	prop3;
> +};
> diff --git a/tests/merge-labelled-missing.dts b/tests/merge-labelled-miss=
ing.dts
> deleted file mode 100644
> index 232872b..0000000
> --- a/tests/merge-labelled-missing.dts
> +++ /dev/null
> @@ -1,14 +0,0 @@
> -/dts-v1/;
> -/plugin/;
> -
> -/ {
> -};
> -
> -/* A label can only be added to a node in the plugin */
> -newlabel1: &nosuchnode {
> -	prop;
> -};
> -
> -newlabel2: &{/nosuchnode} {
> -	prop;
> -};
> diff --git a/tests/run_tests.sh b/tests/run_tests.sh
> index 54f2efb..14a35db 100755
> --- a/tests/run_tests.sh
> +++ b/tests/run_tests.sh
> @@ -798,10 +798,6 @@ dtc_tests () {
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-errors.dts"
>      run_wrap_error_msg_test "merge-errors.dts:14.18-30 Label or path nos=
uchnode3 not found" \
>  	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-errors.dts"
> -    run_wrap_error_msg_test "merge-labelled-missing.dts:8.12-23 Label or=
 path nosuchnode not found" \
> -	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-labelled-missing.dts"
> -    run_wrap_error_msg_test "merge-labelled-missing.dts:12.12-26 Label o=
r path /nosuchnode not found" \
> -	$DTC -I dts -O dtb -o /dev/null "$SRCDIR/merge-labelled-missing.dts"
> =20
>      # A labelled reference to a node in a plugin adds the label to it
>      run_dtc_test -@ -I dts -O dtb -o merge-labelled-plugin.test.dtb \
> @@ -809,6 +805,16 @@ dtc_tests () {
>      run_fdtget_test "/node" merge-labelled-plugin.test.dtb /__symbols__ =
newlabel
>      run_fdtget_test "value" merge-labelled-plugin.test.dtb /node prop
> =20
> +    # A labelled reference to the base tree labels the __overlay__ node
> +    run_dtc_test -@ -I dts -O dtb -o merge-labelled-base.test.dtb \
> +	"$SRCDIR/merge-labelled-base.dts"
> +    run_fdtget_test "/fragment@0/__overlay__" merge-labelled-base.test.d=
tb \
> +	/__symbols__ newlabel1
> +    run_fdtget_test "/fragment@1/__overlay__" merge-labelled-base.test.d=
tb \
> +	/__symbols__ newlabel2
> +    run_fdtget_test "/fragment@2/__overlay__" merge-labelled-base.test.d=
tb \
> +	/__symbols__ newlabel3
> +
>      # In a plugin, &{label} is the same as &label
>      run_dtc_test -I dts -O dtb -o merge-label-braces.test.dtb \
>  	"$SRCDIR/merge-label-braces.dts"
> @@ -1199,6 +1205,21 @@ fdtoverlay_tests() {
>      run_fdtoverlay_test "/rootnode" "/__symbols__" "rootsub" "-ts" ${sta=
cked_basedtb} ${stacked_symbols_targetdtb} ${stacked_symbolsdtb}
>      run_fdtoverlay_test "/foonode" "/__symbols__" "phfoo" "-ts" ${stacke=
d_basedtb} ${stacked_symbols_targetdtb} ${stacked_symbolsdtb}
> =20
> +    # test adding a label to a node in the base tree
> +    run_dtc_test -@ -I dts -O dtb -o merge-labelled-base-tree.test.dtb \
> +	"$SRCDIR/merge-labelled-base-tree.dts"
> +    run_dtc_test -@ -I dts -O dtb -o merge-labelled-base.test.dtb \
> +	"$SRCDIR/merge-labelled-base.dts"
> +    run_fdtoverlay_test "/node" "/__symbols__" "newlabel1" "-ts" \
> +	merge-labelled-base-tree.test.dtb merge-labelled-target.test.dtb \
> +	merge-labelled-base.test.dtb
> +    run_fdtoverlay_test "/basenode" "/__symbols__" "newlabel2" "-ts" \
> +	merge-labelled-base-tree.test.dtb merge-labelled-target.test.dtb \
> +	merge-labelled-base.test.dtb
> +    run_fdtoverlay_test "/node" "/__symbols__" "newlabel3" "-ts" \
> +	merge-labelled-base-tree.test.dtb merge-labelled-target.test.dtb \
> +	merge-labelled-base.test.dtb
> +
>      # verify that phandles are not overwritten
>      run_dtc_test -@ -I dts -O dtb -o overlay_base_phandle.test.dtb "$SRC=
DIR/overlay_base_phandle.dts"
>      run_dtc_test -@ -I dts -O dtb -o overlay_overlay_phandle.test.dtb "$=
SRCDIR/overlay_overlay_phandle.dts"
> --=20
> 2.43.0
>=20
>=20

--=20
David Gibson (he or they)	| I'll have my music baroque, and my code
david AT gibson.dropbear.id.au	| minimalist, thank you, not the other way
				| around.
http://www.ozlabs.org/~dgibson

--rHbZ4WzcZ4oaJvEi
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEO+dNsU4E3yXUXRK2zQJF27ox2GcFAmsgxhYACgkQzQJF27ox
2GdTBg//f7TS173019Yfp680WD4MWWR4bzoMEJWA4bOotg6gzUUhrU/Va5kAQmNV
+TgCaH2Vr4KoPzFdQOUO2o19AVpRKaLmAm3dU+LuB3fTgLMSIY7n3tiJu3YMfBTq
tjKM/VoRNbJiR7N/1RaKovSBEFA89TTbsoEM28ufigCeTB6GBSFwCn8QAPzg6mqa
B0LaJWbb8pZLWqLhbTQL0UEnAjehvHF07AwHl6NrL8mzVbkwjGPGLmthCWIDYVUZ
iJbrb4C9LbZkwiXQhdHf3jSe1PF7jepUSHpZ5AIv9B2NBH6pmBenZt/LR2d6l3I8
REiTrKwrj4eqP7YIci01fCkBLYYVRIZv50S224dl9mPmPFB7y8D7lH4jDKGQRNer
6LOt/a73tqRL0WvC6ayXLhQc3svfXPVP/GP0/tV4Rw4DiL6nmcn7f1E2QeKlLx98
MXGumy5sOjRABoONyR+JaHpsKWQCcxLLidh05Sx7Efzoj2TiLdx/VoF4wz+csvQ2
5QeF1oJsxzG5pWHoJnx+gW6gSvFO8hB7XZm82kwVXjXhgFUZ2yOLopKLJz66TCTq
6nki8V0RbovAuszmB7/MHaErV115nsdg7zCdvqiYDuQIbUC1gh+cBP2xqJgO8vyx
qaD/2UpdZEE/AKSUVigQDY/zApnxWPbiDPCUeP20AhNXUbHJAc0=
=kiMP
-----END PGP SIGNATURE-----

--rHbZ4WzcZ4oaJvEi--
