Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575349;
	b=Iu1aIrY0GWG0YXTMUKwbRhFPUro8ioIDvgQck3+x5UWCTG1l6/I8l44nCyOdgjfU0T+u
	 uCrR6HnwQsC/L4qfaKGS6VMehLi70OSLOKgYqGzFdSWjvEq1R9dRhztIsBF5qqdS4okhp
	 6+r/xc5BE0wgemsSihhL3YJAGI66uCgOwKPtWbehwq881McmYMtPjy3HRovjIHwWnAF93
	 5UnodHmze+XI8J6ap8boHK83dIHkvPp1dSdOJVSM5AutVAcGqWSe6METkrdWuKAmPGak0
	 bIB8Dx6RCPNlOpeHXoFsBr7YqCoHcQ2EMoGg4r/8mEO4W3A9yxlJzw47r52cGSRnp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fBbtM4miiT3SVJ048gxdaAIBs8ByVKIuToY8dIjy41Q=;
	b=1UDYats0nztvRaKJuVPHChOQCcJDKE6JaRayrTldq7q401LvXpiTgGzvKwbDPwv1G0uh
	 B5Ek5+RWXvXh4l9UA+JJ853O2nG2wenAHgWs0m/aJMBUWKfMehoStlUWMxBj5KlO5eSc6
	 TvembA8R4IluDCqua4ThFMbmaNSTw0RTUf+555OTqukEuQpn4UGki3fDshFRtZWPWD+O6
	 bfYHUwBxcv9hXRFoR9Xb3k7JJnXM+kKrIuIckVMYMwSWNyIqn4pYvgNr0UdkI8aA747v6
	 wvqWiP1DPMqXccD3kzZMEwCXW3yeAL4I1NbkPGDR8IVCoEaZuL2yHhLduqc1qgSItkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vmm8twEb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B906606A32C
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 06:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vmm8twEb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0524F1F000D9;
	Fri, 18 Dec 2026 06:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575349;
	bh=fBbtM4miiT3SVJ048gxdaAIBs8ByVKIuToY8dIjy41Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Vmm8twEbfZoYXRz0yisIXxzVNrvaLJKFppdecd96MdRcV9mM9uN9fIztRJ5AxGF8K
	 XlCw+lBES5YvO756xO0ceurRyzeWae9T7ZL8cDT6GSZwNjRuTUdc5P+2fOYYpixDdu
	 j2q9q6Gva+xe2LdcBoLK/ECGfVh7AjVhD4c9BvrZ/BJfmhuJ88LL5X0fnasbnsWnS5
	 RMIjw9laRg8RCv7H0Qrw4QeS5OYT1N1E3TVfVWuJiD3xq2B3MTltXzQoSWOtNvSMCe
	 zB2xaYrkTjmkUEKZtK8/F5LUz431MEdhvmYvCPFpcYyNuUApsn3UfAOPStX0k4i41w
	 Ltu1Y5Z0jjqTQ==
Message-ID: <sashiko-outbox-276834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Garg" <gargaditya@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
References: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 06:29:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hv_netvsc: zeroing rx_table and rss_key on error poisons
  later RSS
- [Medium] net: hv_netvsc: stale rss_key cache on 1-channel
  netvsc_attach()
- [Low] hv_netvsc: missed ethtool_rxfh_indir_lost() on ring alloc
  fallback
--

commit 6a560f83bcabe9385a6b9278595d53d00b498d40
Author: Aditya Garg <gargaditya@linux.microsoft.com>

net: hv_netvsc: Preserve RSS indirection table across device recreation

This commit saves the custom RSS indirection table and hash key before
device teardown and restores them after host queue negotiation, clearing
the active caches and notifying ethtool if restoration fails.

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 1d43c73fd73f1..4c80d03df2973 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1036,6 +1053,21 @@ static int netvsc_attach(struct net_device *ndev,
>  		if (ret) {
>  			nvdev->max_chn =3D 1;
>  			nvdev->num_chn =3D 1;
> +		} else {
> +			ret =3D rndis_filter_set_rss_param(nvdev->extension,
> +							 dev_info->rss_key);
> +		}
> +
> +		if (ret) {
> +			netdev_err(ndev,
> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS =
hash key and indirection table.\n",
> +				   ret);
> +			/* Do not report the saved parameters as restored. */
> +			memset(ndev_ctx->rx_table, 0, ndev_ctx->rx_table_sz *
> +			       sizeof(*ndev_ctx->rx_table));
> +			memset(nvdev->extension->rss_key, 0,
> +			       NETVSC_HASH_KEYLEN);
> +			rss_failed =3D true;
>  		}
>  	}

[Severity: Medium]
Can zeroing ndev_ctx->rx_table and nvdev->extension->rss_key here (and in
rndis_filter_device_add()'s out: fallback) poison subsequent RSS updates?

rndis_set_rss_param_msg() always programs both rx_table and rss_key togethe=
r.
After a failure here, a table-only ethtool -X update enters netvsc_set_rxfh=
()
with rxfh->key =3D=3D NULL, reuses the zeroed rndis_dev->rss_key, and succe=
eds
while programming an all-zero Toeplitz key that maps all flows to rx_table[=
0].

Similarly, if rndis_set_subchannel() succeeded with multiple queues and only
rndis_filter_set_rss_param() failed, a later key-only update programs the
zeroed rx_table and steers all RX traffic to queue 0.

Even without ethtool -X, a later MTU or ring-size change copies the zeroed
rss_key in netvsc_devinfo_get() and silently programs it to the host,
persisting the degenerate key across future recreations.

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 9622513275069..01f3858e212d7 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c

[ ... ]

> @@ -1500,6 +1516,8 @@ struct netvsc_device *rndis_filter_device_add(struc=
t hv_device *dev,
> =20
>  	net_device->extension =3D rndis_device;
>  	rndis_device->ndev =3D net;
> +	memcpy(rndis_device->rss_key, device_info->rss_key,
> +	       NETVSC_HASH_KEYLEN);
> =20
>  	/* Send the rndis initialization message */
>  	ret =3D rndis_filter_init_device(rndis_device, net_device);

[Severity: Medium]
Does unconditionally copying device_info->rss_key here leave a stale cached
key when netvsc_attach() recreates a 1-channel device?

On an RSS-capable host (ndc->rx_table_sz > 0) with device_info->num_chn =3D=
=3D 1,
such as after scaling down with ethtool -L, rndis_filter_device_add() retur=
ns
normally without jumping to out:, and netvsc_attach() skips
rndis_filter_set_rss_param() because nvdev->num_chn =3D=3D 1.

The host RNDIS instance never receives OID_GEN_RECEIVE_SCALE_PARAMETERS, yet
netvsc_get_rxfh() reports the cached key as active.  Subsequent ethtool
netlink attempts to set that same key are silently skipped by ethnl_rss_set=
()
because the requested key matches the cache.

[ ... ]

> @@ -1598,6 +1614,13 @@ struct netvsc_device *rndis_filter_device_add(stru=
ct hv_device *dev,
>  	/* setting up multiple channels failed */
>  	net_device->max_chn =3D 1;
>  	net_device->num_chn =3D 1;
> +	if (ndc->rx_table_sz)
> +		memset(ndc->rx_table, 0,
> +		       ndc->rx_table_sz * sizeof(*ndc->rx_table));
> +	memset(rndis_device->rss_key, 0, NETVSC_HASH_KEYLEN);
> +	if (ndc->rx_table_sz || device_info->rss_indir_size)
> +		netdev_warn(net,
> +			    "RSS unavailable; reconfigure both RSS hash key and indirection t=
able when available.\n");
>  	return net_device;
> =20
>  err_dev_remv:

[Severity: Low]
If netvsc_alloc_recv_comp_ring() fails and jumps to out:, can netvsc_attach=
()
miss calling ethtool_rxfh_indir_lost()?

Unlike the earlier goto out: exits, ndc->rx_table_sz stays non-zero here wh=
ile
ndc->rx_table is zeroed and num_chn is downgraded to 1.  Back in
netvsc_attach(), nvdev->num_chn =3D=3D 1 skips the multi-channel block so
rss_failed remains false.

When the user had configured an all-zero custom table (such as ethtool -X
equal 1), memcmp() against the zeroed rx_table returns 0 and skips
ethtool_rxfh_indir_lost(), leaving rss_indir_user_size set despite the
warning.

Leaving ndc->rx_table_sz non-zero also keeps netvsc_rss_indir_size() and
netvsc_set_rxfh() advertising RSS indirection support on the downgraded
1-channel fallback device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217062839.2732=
46-1-gargaditya@linux.microsoft.com?part=3D1
