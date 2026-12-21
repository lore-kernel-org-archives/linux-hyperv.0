Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840512;
	b=KomEBPYH15z0nmljBWK4Cu0ufe2wGf9QTmHaTRj/zfhVMaGVKtgCfGG7PROxKOKdYDVn
	 wR0RgRfpGHnj47mzHh6Ud6/8vm83ugedfZhyQpAUUTaXqcQtljmUMqT2Ab/0CgUBVFrWn
	 p6lUvuFYhlH5FHbYhGAm/Nrupb3TqIoG/Kuh1qo4mWCxKCBXzEDjWb071QrNFfvciVKyW
	 GTzPkwyqRvTOex8WK6Gf5MEACKy7PgPWqV+RKbVeEFcw5YCnBhLMTqawRtjjofTU3pVmq
	 kP0gEpPWQopCu4oTRzIYLFxG5Dfko+TgrnVhb9/Bij8kCzgq4/CPfqlPnSrzBSiiAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840512;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Fxyz41priUC+omT7JPVRECHEv+EweXMzULZutwZIkXk=;
	b=i4rmWfOzcVwupJjKz4CXMMTR5M+ny+KeJQpIY/enMnRu1hGEF2b4QhbLO22YhVnyJ40S
	 HtKEpv90AL/062wWMPmtkwd4/h5TUtW5sK+KLsILbDI7kTzPk2jJETYITE2rG4ngqkVOf
	 zM6rKy+Y7IuHQypqgzE8gjGxEpHiyP6FhV6fHtyT4+7KdsbUHYrCScUIEbkEEs0lnkHlV
	 7+5aQ5XIbXkwFLDRtVm7DhbC77/3inxQgiGuABS0usOsYC5NmKH4EW6T369UPN7Lag5Fw
	 yhyqW4i6rrJGb1bZQhJwknUake9BLbYbMnZcNK3zyOMvsYRStzmsvmP3Vmw6p/YvEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqK23xnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0427606A31A;
	Mon, 21 Dec 2026 08:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqK23xnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E75D1F000DE;
	Mon, 21 Dec 2026 08:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840512;
	bh=Fxyz41priUC+omT7JPVRECHEv+EweXMzULZutwZIkXk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bqK23xnEktTYDQ60UtH3zjwmWno+UeLScguUKQ8LQRSHlvptfi60NKhUiLkCSzwI/
	 E3zeyey+aUx3w0JF5AKJ+G7AeAmKjaIoa442K2M4y0goHR3iUoYqZQUa9diwcXjTgB
	 KCbJ+ngYBMVk5yr7NdnS1pi/lB18Wl29zQMqmAsl8Kh31CQ0o0fo1iQsLriayv1ri0
	 /uZMPI0ZPYmu4+iEkE1QKgy/ha1vhMA+HK+etbab2QOukoz5twq+UWB2oZScqXvhVi
	 nb6rXuWdKo/qhFp3FHzBsjciDJdbV+E7V0eMJRN6TMQxaqEqfZ/Rm1Ou6Uu/Fk+5ht
	 p0yLPa5rmo7PA==
Subject: Re: [PATCH net v4] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
From: netdev-bot+sashiko@kernel.org
To: gargaditya@linux.microsoft.com
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com, amir@boussejra.com,
 sahilchandna@linux.microsoft.com
Date: Mon, 21 Dec 2026 08:08:31 +0000
Message-ID: <179784051104.3147.6106714091256836900@kernel.org>
In-Reply-To: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
References: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After a subchannel or RSS setup failure, the patch sets the
  cached Toeplitz key to all zeros, and nothing stops that zero key from…
- [Medium] In netvsc_attach()
  (drivers/net/hyperv/netvsc_drv.c:1062-1071), the `if (ret)` failure…
- [Medium] net: hv_netvsc: stale rss_key cache on 1-channel
  netvsc_attach()

--

net: hv_netvsc: Preserve RSS indirection table across device recreation

The patch saves a user-configured RSS indirection table before the RNDIS
device is torn down. It restores the table after subchannel negotiation
when it is still valid, and keeps the cached RSS key across recreation.
On subchannel or RSS programming failure, it clears the cached table and
key and reports the custom table as lost.

Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index 1d43c73fd73f1..4c80d03df2973 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1036,6 +1053,21 @@ static int netvsc_attach(struct net_device *ndev,
>  		if (ret) {
>  			nvdev->max_chn = 1;
>  			nvdev->num_chn = 1;
> +		} else {
> +			ret = rndis_filter_set_rss_param(nvdev->extension,
> +							 dev_info->rss_key);
> +		}
> +
> +		if (ret) {
> +			netdev_err(ndev,
> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",
> +				   ret);
> +			/* Do not report the saved parameters as restored. */
> +			memset(ndev_ctx->rx_table, 0, ndev_ctx->rx_table_sz *
> +			       sizeof(*ndev_ctx->rx_table));

[Severity: Medium]
Does this leave rndis_device->rss_key holding a key that the host never
received when the device is recreated with a single channel?

Suppose the host advertises RSS (rsscap.num_recv_que >= 2), but
device_info->num_chn is 1 or only one CPU is online. Then
rndis_filter_device_add() allocates rx_table with a non-zero
rx_table_sz, sets num_chn to 1, skips the subchannel loops and returns
normally. The out: label that clears the cached key is not reached, so
the key copied here stays.

netvsc_attach() then skips both rndis_set_subchannel() and
rndis_filter_set_rss_param(), since both sit under the num_chn > 1
check. The new RNDIS instance is never sent
OID_GEN_RECEIVE_SCALE_PARAMETERS.

This is easy to reach. One way is to set a key and then drop to one
channel with ethtool -L. Another is to change the MTU or ring sizes,
or suspend and resume, while the device runs with one channel.

After that, netvsc_get_rxfh() reports the old key as if it were
active. netvsc_set_rxfh() still accepts updates on this device,
because it only checks rx_table_sz. However, a netlink RSS_SET
carrying the same key is dropped by ethnl_rss_set(), because it
matches what get_rxfh returned, so ops->set_rxfh() is never called.
The user has to set a different key first before anything reaches the
host.

The commit message says the failure paths clear these caches so that
retries are not skipped for settings that were not restored. This
single-channel path is not a failure, but it ends up in that same
state.

Before this patch the cache stayed zero here. get_rndis_device()
zero-allocates it, and rndis_set_rss_param_msg() only copies the key
in once the host accepts it.

Should netvsc_attach() program RSS whenever ndev_ctx->rx_table_sz is
non-zero, regardless of num_chn? Or should this memcpy be dropped,
leaving rndis_filter_set_rss_param() to fill the cache on success?

[Severity: Medium]
Should rx_table be zeroed when rndis_set_subchannel() succeeded and only
rndis_filter_set_rss_param() failed?

This if (ret) block handles two cases. If rndis_set_subchannel() failed,
num_chn is forced to 1, and an all-zero table is the same as the default.

If rndis_set_subchannel() succeeded, num_chn > 1 and
netif_set_real_num_rx_queues(ndev, nvdev->num_chn) has already run. The
all-zero table then points every bucket at queue 0 even though several RX
queues exist. This also happens when RSS was never user-configured.

When the table was user-configured, netvsc_attach() then calls
ethtool_rxfh_indir_lost(). That sets rss_indir_user_size = 0, so the
ethtool core assumes the default spread is active. Meanwhile
netvsc_get_rxfh() reports the all-zero table.

A later key-only update (ethtool -X ethX hkey ..., so rxfh->indir is NULL)
goes through netvsc_set_rxfh(). It skips the indirection block and sends
the stored all-zero rx_table to the host:

	if (!key) {
		if (!rxfh->indir)
			return 0;

		key = rndis_dev->rss_key;
	}

	return rndis_filter_set_rss_param(rndis_dev, key);

RSS is enabled again, but every bucket still steers to queue 0.

Before this patch, the table stayed at its defaults after this failure.
Would filling it with ethtool_rxfh_indir_default(i, nvdev->num_chn)
instead of zero match both what ethtool_rxfh_indir_lost() implies and the
real queue count?

> +			memset(nvdev->extension->rss_key, 0,
> +			       NETVSC_HASH_KEYLEN);

[Severity: Medium]
Can this zeroed key be programmed into the host later?

After this memset, rdev->rss_key is all zeros. The out: label of
rndis_filter_device_add() does the same thing with:

	memset(rndis_device->rss_key, 0, NETVSC_HASH_KEYLEN);

The next successful recreation through netvsc_change_mtu(),
netvsc_set_channels(), netvsc_set_ringparam() or suspend/resume carries
the zero key forward:

netvsc_devinfo_get()
    memcpy(dev_info->rss_key, nvdev->extension->rss_key, ...);
rndis_filter_device_add()
    memcpy(rndis_device->rss_key, device_info->rss_key, ...);
netvsc_attach()
    rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key);
        rndis_set_rss_param_msg()
            memcpy(keyp, rss_key, NETVSC_HASH_KEYLEN);

An indirection-only update such as "ethtool -X ethX equal N" with no hkey
also uses it. In that case netvsc_set_rxfh() falls back to
key = rndis_dev->rss_key.

A similar path exists at probe time. If rndis_set_subchannel(rdev->ndev,
nvdev, NULL) fails in netvsc_subchan_work(), netvsc_hash_key is never
programmed. The cached key stays zero, and a later set_channels programs
it.

With an all-zero Toeplitz key, every packet hashes to 0 and lands in
rx_table[0], so all RX traffic goes to queue 0. That is the symptom this
patch is meant to fix.

If the host accepts the request, nothing is logged. A user who never set a
key cannot easily get back to netvsc_hash_key, because the driver does not
expose it.

A zero key was already possible on these failure paths before this patch,
since rndis_device is kzalloc'd. However, this patch now uses zero on
purpose as the key after a failure.

Would falling back to netvsc_hash_key when the cached or saved key is all
zeros avoid this?

> +			rss_failed = true;
>  		}
>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217062839.273246-1-gargaditya%40linux.microsoft.com
