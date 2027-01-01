Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781233;
	b=GMTKM9iYWgFslaIT96eP6ZgtNKUtVhS9e8XEUtUc2yjgsHiaI1B/NGaeUSXMz+du3/M6
	 xiRN6SO54bIhmXxYjf6VJCfVyAzzTkQ6DKf5ZO8gDKS6tu+mAdBkONFDizaKAWunZnw7k
	 4Hn7Ei7yOLyFOmqEuG9XQXVCI5t+h1F9+LrwX5rpMTqq4rB3Wj2BoHLanAtUtvwwKG2a2
	 RQOWUeEKSV1tBSRiyG84Mr2PlkC9QXWuPHs2ZjW1GGYF7rczVcJekx+8fKinFrepXnytQ
	 Udxv5lt3Zicel0ZlrQC1r0aB3cFhj6sAuRrbDWag2/k7dk9iaYbkYOH0EnLBSwD0vlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3ERxyyB7d4POiQof965PJODFhUYLAtOuHcUtUjMXdUs=;
	b=c7Em2g2DOd1Bl6NpSNwk9XuYcc4cmiHk0LtdIbCGabs2H2Wlwn4KkfrYiee++3lpz51+
	 O+F+T7iiMGqjKqVzquUSsRYwUgSmWJfna9tE7MKSA0wb0+tcLuXVfsNkA054N6vkl6gg8
	 nTKClSbNAIM0YJ53f6K5I5mEIb146llNn0yjEILn2/FHxC5k6craXgkkAYRjIH9RuTy64
	 7oATyZDA25JLvykjTdidD/tIoNKHWkWVETJzc5djkfCUygym1uv+4UepTMe9WPiPOH8MG
	 ZFc2DHS2lKk9xwMCswIqqZSbxn/tbvkvNR9ZzwadPDzYI6so6d7wTAxlCd2IayWITYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOpdNaAn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C90606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 05:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOpdNaAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CABD21F000C4;
	Fri,  1 Jan 2027 05:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798781232;
	bh=3ERxyyB7d4POiQof965PJODFhUYLAtOuHcUtUjMXdUs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oOpdNaAnn6kCiMvm7hwrtuS7qE+eYDZnHiq+XJPxhpDxVdqa49YI/JyXPZmxaOPGs
	 ya7heDHMhJK5qY29kTifv0glCDzf45ULy6LTzJfXrMQPpk/f0wMfWhxQ5PO/4IONc0
	 ozhNGW568Y4iLnqINh5RhGcPUqACIU1KrLSuBITvzMV2Qhr7FZbWfL2uOqAL0StIbm
	 FQ3gEUSnXBomUj3HD/RT1jWcQF69HYHE4y5JsvmPtWZOj/TczZPzt2M2uyR/T8QZRI
	 FS82NP+qgaDj51WhP61s+jjBu7Rauh2vfwaHHrxPLUA6TeIdudrt7kfll6LeBTGlG9
	 CK8Djo5ZT3H0Q==
Message-ID: <sashiko-outbox-294512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Garg" <gargaditya@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261231052638.1594501-1-gargaditya@linux.microsoft.com>
References: <20261231052638.1594501-1-gargaditya@linux.microsoft.com>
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
Date: Fri, 01 Jan 2027 05:27:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: hv_netvsc: zeroing rx_table and rss_key on error poisons
  later RSS
- [Medium] net: hv_netvsc: stale rss_key cache and missed lost-table
  notify on 1 channel
- [Low] hv_netvsc: rndis_filter_device_add() frees rss_indir_table
  before rollback
- [Low] hv_netvsc: netvsc_attach() misses ethtool_rxfh_indir_lost() on
  alloc fallback
--

commit c0b73aa4369dc62eb383cd8a6b2ff5611d5dbcd0
Author: Aditya Garg <gargaditya@linux.microsoft.com>

net: hv_netvsc: Preserve RSS indirection table across device recreation

This commit saves the user-configured RSS indirection table before RNDIS
device teardown, resizes it to the host table size when possible, and
restores it along with the cached RSS hash key after subchannel
negotiation.  On restoration or single-channel fallback errors, it clears
the cached RSS state and notifies ethtool when a custom table is lost.

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 6fb5c21b88dc5..68a202ff6df6d 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1036,6 +1057,21 @@ static int netvsc_attach(struct net_device *ndev,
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
Can zeroing ndev_ctx->rx_table and nvdev->extension->rss_key here poison
later RSS programming?

If rndis_set_subchannel() succeeds with multiple queues and
rndis_filter_set_rss_param() fails, a later key-only update via
netvsc_set_rxfh() sends the zeroed rx_table to the host and steers all RX
traffic to queue 0 while returning 0.

Similarly, zeroing rss_key here (and in rndis_filter_device_add()'s out
label) causes a later table-only netvsc_set_rxfh() update or any subsequent
device recreation via netvsc_devinfo_get() -> netvsc_attach() to program
and persist an all-zero Toeplitz hash key, hashing all flows to rx_table[0].

[ ... ]

> @@ -1066,6 +1102,17 @@ static int netvsc_attach(struct net_device *ndev,
>  			netif_carrier_on(ndev);
>  	}
> =20
> +	/* Notify ethtool if the custom RSS table was not restored. */
> +	if (netif_is_rxfh_configured(ndev)) {
> +		if (!ndev_ctx->rx_table_sz || !dev_info->rss_indir_table)
> +			rss_failed =3D true;
> +		for (i =3D 0; !rss_failed && i < ndev_ctx->rx_table_sz; i++)
> +			rss_failed =3D ndev_ctx->rx_table[i] !=3D
> +				     dev_info->rss_indir_table[i];
> +		if (rss_failed)
> +			ethtool_rxfh_indir_lost(ndev);
> +	}
> +
>  	return 0;

[Severity: Low]
Will this miss calling ethtool_rxfh_indir_lost() when
rndis_filter_device_add() falls back to one channel after a ring allocation
failure?

If netvsc_alloc_recv_comp_ring() fails, rndis_filter_device_add() jumps to
out:, downgrades num_chn to 1, zeroes ndc->rx_table, and warns that RSS is
unavailable while leaving ndc->rx_table_sz non-zero and
dev_info->rss_indir_table populated.

Because nvdev->num_chn is 1, netvsc_attach() skips the subchannel block and
leaves rss_failed false.  If the user had configured an all-zero custom
indirection table, the comparison matches (0 =3D=3D 0) and
ethtool_rxfh_indir_lost() is never called, leaving rss_indir_user_size set.

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 9622513275069..a61be874a57f0 100644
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

[Severity: Medium]
Does populating rndis_device->rss_key here leave an unprogrammed hash key
cached when attaching with a single channel?

On an RSS-capable host with device_info->num_chn =3D=3D 1 (for example after
ethtool -L combined 1 or a recreation while at one channel),
rndis_filter_device_add() returns normally with num_chn =3D=3D 1 and
netvsc_attach() skips rndis_filter_set_rss_param().

Host Toeplitz hashing for NETIF_F_RXHASH is never programmed with that key,
yet netvsc_get_rxfh() reports it as active and ethnl_rss_set() skips
reprogramming the same key because it sees no change.

With an all-zero custom indirection table on one channel, netvsc_attach()
also misses ethtool_rxfh_indir_lost() because RSS programming was skipped
while rss_failed stayed false.

[ ... ]

> @@ -1561,6 +1579,21 @@ struct netvsc_device *rndis_filter_device_add(stru=
ct hv_device *dev,
>  		goto err_dev_remv;
>  	}
> =20
> +	/* Fit the saved table to the host table size, or drop it. */
> +	if (device_info->rss_indir_table && netif_is_rxfh_configured(net) &&
> +	    ethtool_rxfh_indir_can_resize(net, device_info->rss_indir_table,
> +					  device_info->rss_indir_size,
> +					  ndc->rx_table_sz)) {
> +		ethtool_rxfh_indir_resize(net, device_info->rss_indir_table,
> +					  device_info->rss_indir_size,
> +					  ndc->rx_table_sz);
> +		device_info->rss_indir_size =3D ndc->rx_table_sz;
> +	} else {
> +		kfree(device_info->rss_indir_table);
> +		device_info->rss_indir_table =3D NULL;
> +		device_info->rss_indir_size =3D 0;
> +	}

[Severity: Low]
Should rndis_filter_device_add() avoid freeing device_info->rss_indir_table
before attachment commits?

Callers such as netvsc_set_channels(), netvsc_change_mtu(), and
netvsc_set_ringparam() reuse the same device_info snapshot for a rollback
netvsc_attach() retry if the first attempt fails in netvsc_xdp_set() or
rndis_filter_open().

If ethtool_rxfh_indir_can_resize() fails during the aborted first attempt,
freeing device_info->rss_indir_table here prevents the rollback attach from
restoring the custom table even if the host reports a compatible size on
retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231052638.1594=
501-1-gargaditya@linux.microsoft.com?part=3D1
