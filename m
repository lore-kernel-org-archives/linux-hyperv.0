Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815135;
	b=aOYgtL8c/pqKqO4isbKjTRl938UpgHqTjIjmju7wYUh0YH+vOxEQk5F7uyo/N2jGXCvu
	 84pwnE2aK1m5bFlv03NoZ1JA+Ft1oznJY4Eque6DtRMFlqQAH/EVnHeK6YLSxMYiCNb15
	 K9SSAA5xb6QEBon1lG3+KiK7P8aOtCfciiZHibGQrXxlXOvMVKAS6/+aWiU7f9MCR6UWx
	 /b/FTb9rZlpvui7ZkjhkS5OQ0LkUc3pCtvOWBv2rPvOfP+CNMkUMUnazKZmKZpoN2yQiz
	 e5uCjS+XBJ3tmvcWoQkBjw1CW9SknnZdGeoF4B+Dhj78wQ4xpoD/Xac0/BNc2Rr8HHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HysBG9+cEiMxPNgU/edGb7D5lHnXR8yF6i1cdea5tLg=;
	b=gmAEPWsz4Ptu/i/mYhY8l13a1i/0++tbpSj/ieWSAERj3Me8iImf3ZRI2fosMOXyzBTf
	 JC0b4sWEcPyKXRRNmBr84XDIIVRfnNDElv1LdbtfJOnXPDkRTvmCQ7DOLIPySiWcz7H1L
	 pP2IYgZLXx00tQ1fbOnOKde9VoEL9f66Vd9ohAZdYw3/DNSsTAGsl/E1AH/MLiyHxflbw
	 m7nfFB2sHUiG4nA3EBui8jRo8b1NbYannMrpW+B9X6WaJNMj5aE6gEpwzA9hwAB5d12l5
	 GWkJ/1gqrcWNcaOIxqVyp5tT/wiRJCt4wlw+gLeWGOPLsLFZrjl7wNe3E3pPGuiXTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dd6UENuo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6760F606A31D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 11:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dd6UENuo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7191F00A04;
	Wed,  9 Dec 2026 11:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815135;
	bh=HysBG9+cEiMxPNgU/edGb7D5lHnXR8yF6i1cdea5tLg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dd6UENuoW4PPGKEY67QZhaYGDBYUgvdhB2NM8C9Yf/UnaUT9Auu8Y38eLq6yQplY9
	 QH2DyQdMHgCGyG2HufVnYCKEsJlmESU8TVn0DCY71yRicC8/QIibODNRP1IFw6VNx8
	 EhnHaPZLxhrBYbT2K1LEqNf8aS8NFZe9JgxI3/CmW8c3D6ipkv/K4RInzDqI3tmOwr
	 /GGZjlP57fTNQ3Th0wkNa8SImfZ4i/Jw41Q0xMVt/pv4a7DrKxJ7gYdnPV6othwPsg
	 5RWH6Ek91rDoCzIWneiKs4/GDF1jEB3qwLzGCq8PiPEH98GTDUh5NMQkkvN7z8I2ob
	 /4+xtM8eqVAyQ==
Message-ID: <sashiko-outbox-258574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Garg" <gargaditya@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
References: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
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
Date: Wed, 09 Dec 2026 11:18:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: hv_netvsc: clearing rx_table and rss_key on error
  poisons later RSS
- [Low] hv_netvsc: missed ethtool_rxfh_indir_lost() on ring alloc
  fallback
--

commit 4e1bd601a89d794344ca1cd258a18ee8400e5d4f
Author: Aditya Garg <gargaditya@linux.microsoft.com>

net: hv_netvsc: Preserve RSS indirection table across device recreation

This commit saves the user-configured RSS indirection table across netvsc
device recreation and restores it if it remains valid, notifying ethtool
via ethtool_rxfh_indir_lost() when the custom table is lost.  It also
clears cached RSS state on subchannel or RSS setup failures and frees
saved device info if detach fails during suspend.

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 1d43c73fd73f1..d2a1a38bd7441 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1036,6 +1054,19 @@ static int netvsc_attach(struct net_device *ndev,
>  		if (ret) {
>  			nvdev->max_chn =3D 1;
>  			nvdev->num_chn =3D 1;
> +		} else {
> +			ret =3D rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_ke=
y);
> +		}
> +
> +		if (ret) {
> +			netdev_err(ndev,
> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS =
hash key and indirection table.\n",
> +				   ret);
> +			/* Do not report the saved parameters as restored. */
> +			memset(ndev_ctx->rx_table, 0,
> +			       ndev_ctx->rx_table_sz * sizeof(*ndev_ctx->rx_table));
> +			memset(nvdev->extension->rss_key, 0, NETVSC_HASH_KEYLEN);
> +			rss_failed =3D true;
>  		}
>  	}

[Severity: Medium]
Does zeroing ndev_ctx->rx_table and nvdev->extension->rss_key here (and
rndis_device->rss_key in rndis_filter_device_add()) poison later RSS
programming?

Both fields are reused as fallback inputs by netvsc_set_rxfh() and
netvsc_devinfo_get().  After a failure, a table-only ethtool -X update
reuses the zeroed rss_key and returns 0 after programming an all-zero
Toeplitz key, collapsing RX traffic to rx_table[0].

Even without ethtool -X, the next device recreation copies the zeroed
rss_key in netvsc_devinfo_get() and silently persists it to the host.  In
rndis_filter_device_add()'s out: path, rss_key is also zeroed without a
warning when rx_table_sz and rss_indir_size are both 0.

Similarly, if rndis_set_subchannel() succeeds with multiple queues and
only rndis_filter_set_rss_param() fails, a later key-only ethtool -X
update programs the zeroed ndev_ctx->rx_table, steering all RX traffic to
queue 0.

Tracking unapplied RSS state separately from the fallback values (or
falling back to netvsc_hash_key and ethtool_rxfh_indir_default()) would
avoid programming all-zero parameters.

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 9622513275069..ea1e02f942fb0 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c

[ ... ]

> @@ -1598,6 +1610,13 @@ struct netvsc_device *rndis_filter_device_add(stru=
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
Can netvsc_attach() miss calling ethtool_rxfh_indir_lost() when
netvsc_alloc_recv_comp_ring() fails and jumps here?

Unlike the earlier goto out: paths, this fallback leaves ndc->rx_table
allocated with a non-zero ndc->rx_table_sz while downgrading max_chn and
num_chn to 1.  Back in netvsc_attach(), nvdev->num_chn =3D=3D 1 skips the
subchannel block so rss_failed stays false.

If the saved custom table was all zeros (for example from ethtool -X
equal 1), memcmp() against the zeroed ndc->rx_table returns 0 and
ethtool_rxfh_indir_lost() is not called, despite the warning logged here.
Leaving ndc->rx_table_sz non-zero also keeps netvsc_rss_indir_size()
advertising RSS indirection support on the 1-channel fallback device.

Freeing ndc->rx_table and clearing ndc->rx_table_sz here would make this
path match the other single-channel fallbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111811.7958=
52-1-gargaditya@linux.microsoft.com?part=3D1
