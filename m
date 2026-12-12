Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075536;
	b=KoWBhoVbj7bbY4/f7b9Mie+sP7wP4yfjtK92UKxTAd2lUYprRuR7HV4DONtP1F0lcWlD
	 FUvhgUFPvXYoTPHthOtanjC3uPRYv7gfVmt4nOXgzQI/E80Mbv3cVQ7Aj1GB2lFpzr4pU
	 9O8rcel6bz8mdK6zlwljZkipMDVmrAxhf96ixsq7XkeNO38SsoD6gj/dpUmkqPhHRidWk
	 zd7xxwH8ATB1aSl2IfKEPq2dZBdg4hutfQBO0HjavwTYcxiyiMfpPEhcg+vmWqGXeXWtq
	 +oRbQ58dk0Yk9riXx4MCerhfs8RnN8T+JJ4IKCMplJEXIO5E4YKN2SFMazzgi9Ay9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075536;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HCiw9EuPCz1LDEhEUgA0WcN2YdE6E9gtzmiKxqcjqJk=;
	b=VUtIl4GuEzoc5JXSEHb8VfysncnP+YSF7iBryekAknZFtkLXheAUF49GRXXenTBqf1mp
	 Wnietg3auu+ly3bQUJ+B5/OCDDrMkv90kkwW/boGA8FJfTmYA5XEIYCWviux9/jpskO9u
	 4OUaX7wsWBBhdTxuMncsyxoH8ey4MgKBbPX/Zs+mc1BhS8E6tMkxfD4UdcPRBQMY5Cj0F
	 gwq87YYR4Q5sE22YUHiikmFLaYdpKm2jxt6UhOKmcT4bDOR1ZiFrdOOkAYl/zZviLLjV8
	 xcHagpysEn0NDO1NZ9pyyJ60vtmFgPiaSHRc2qWM37pBOYzfk0LLzATvyIl3Tk5DF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSik7X6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95764606A31A;
	Sat, 12 Dec 2026 11:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSik7X6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D341F01562;
	Sat, 12 Dec 2026 11:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075536;
	bh=HCiw9EuPCz1LDEhEUgA0WcN2YdE6E9gtzmiKxqcjqJk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WSik7X6oYMsHGd0z2Kc+/OUrlZC0qINEUS7mxW9J6CE2guVwFauKAUNaSPXVAUUGz
	 5v1gs8uRR5OWTFFH7uQwPWZ85dP9Yv44gClP2IrzNY4yrhFM1zfculh3zuUnvq+l0w
	 Us4o57I2XvXx306KvTlWccip0Hie5pTtVX6RUDPhEu4uKg72zEVS5E/vRDTi1zi+IR
	 JRmj7RK0eVUknUTi8thZ0Nh1vypQZ6GitYXCbIZCRhgFX9uLVpNHwlPAuQEK9aleyC
	 VmmpRBd/adpNtwSLkgVJEV3/xDsNULDmuDJrb/GofEw9xkKRgwdbg4xLfweOHNeSkR
	 i59nmAXLxZJqg==
Subject: Re: [PATCH net v3] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
From: netdev-bot+sashiko@kernel.org
To: gargaditya@linux.microsoft.com
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com, amir@boussejra.com
Date: Sat, 12 Dec 2026 11:38:54 +0000
Message-ID: <179707553484.3148.12194289387799578494@kernel.org>
In-Reply-To: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
References: <20261208111811.795852-1-gargaditya@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch marks 'not restored' by writing zeros into the live
  RSS caches: ndev_ctx->rx_table and rndis_device->rss_key.

Pre-existing issues:
- [Medium] In rndis_set_subchannel() (drivers/net/hyperv/rndis_filter.c),
  the new rebuild of the table for the granted channel count happens…

--

net: hv_netvsc: Preserve RSS indirection table across device recreation

This patch saves the user-configured RSS indirection table before the
RNDIS device is torn down. After subchannel negotiation it restores the
table if the table is still valid, and uses defaults otherwise. It also
carries the cached RSS key across recreation and clears the table and key
caches when RSS restoration fails.

Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index 1d43c73fd73f1..d2a1a38bd7441 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1036,6 +1054,19 @@ static int netvsc_attach(struct net_device *ndev,
>  		if (ret) {
>  			nvdev->max_chn = 1;
>  			nvdev->num_chn = 1;
> +		} else {
> +			ret = rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key);
> +		}
> +
> +		if (ret) {
> +			netdev_err(ndev,
> +				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",
> +				   ret);
> +			/* Do not report the saved parameters as restored. */
> +			memset(ndev_ctx->rx_table, 0,
> +			       ndev_ctx->rx_table_sz * sizeof(*ndev_ctx->rx_table));
> +			memset(nvdev->extension->rss_key, 0, NETVSC_HASH_KEYLEN);
> +			rss_failed = true;
>  		}
>  	}

[Severity: Medium]
Can these zeroed caches later be programmed into the host?

Suppose rndis_set_subchannel() succeeds and the next
rndis_filter_set_rss_param() fails. That could be -ENOMEM from
get_rndis_request(), a send failure, or a non-success host status. In
that case num_chn stays above 1, and the real tx/rx queue counts were
already set inside rndis_set_subchannel(). The device stays multi-queue,
but ndev_ctx->rx_table and rndis_device->rss_key are now all zeros.

The driver reads both caches later as the live configuration. For a
partial ethtool -X, netvsc_set_rxfh() fills in the missing part from
them:

	if (!key) {
		if (!rxfh->indir)
			return 0;

		key = rndis_dev->rss_key;
	}

	return rndis_filter_set_rss_param(rndis_dev, key);

A key-only set does not touch ndc->rx_table. rndis_set_rss_param_msg()
copies that table straight into itab[], so every bucket maps to queue 0.

An indirection-only set, including ethtool -X equal N, uses the zero
key. A zero key hashes every packet to 0, which selects itab[0].

The zero key also carries over to the next recreation (MTU, ring or
channel change, or suspend/resume):

netvsc_devinfo_get()
    memcpy(dev_info->rss_key, nvdev->extension->rss_key, ...)
rndis_filter_device_add()
    memcpy(rndis_device->rss_key, device_info->rss_key, ...)
netvsc_attach()
    rndis_filter_set_rss_param(nvdev->extension, dev_info->rss_key)

That last call succeeds, so rss_failed stays false and no notification
is sent. ethtool_rxfh_indir_lost() has already cleared
rss_indir_user_size, and it never fires for devices without a custom
table.

Doesn't this bring back the symptom the patch is meant to fix, with all
RX traffic on queue 0? netvsc_get_rxfh() would also report the zero key
and the zero table as active.

The out: fallback in rndis_filter_device_add() zeroes the key in the
same way, and netvsc_devinfo_get() carries it into later recreations:

	memset(rndis_device->rss_key, 0, NETVSC_HASH_KEYLEN);

Before this patch, a device without a user-configured table kept the
defaults computed in rndis_filter_device_add(), so a key-only set still
spread traffic. The zero key carrying over after a failed set is partly
older than this patch, because a newly allocated rndis_device never got
a key. The patch now writes the zero value on purpose and carries it
forward.

On failure, could the caches be reset to netvsc_hash_key and to
ethtool_rxfh_indir_default(i, nvdev->num_chn) instead? Nonzero netlink
retries would still go through, and an all-zero key or table would never
be programmed.

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
> index 9622513275069..ea1e02f942fb0 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c

[ ... ]

> @@ -1332,11 +1333,23 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
>  		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
>  
> -	/* ignore failures from setting rss parameters, still have channels */
> -	if (dev_info)
> -		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
> -	else
> +	if (dev_info) {

[ ... ]

> +	} else {
> +		/* Set initial RSS parameters; ignore failures to keep the channels. */
>  		rndis_filter_set_rss_param(rdev, netvsc_hash_key);
> +	}

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. Should
the probe path also rebuild the table for the granted channel count?

netvsc_subchan_work() calls rndis_set_subchannel(rdev->ndev, nvdev,
NULL), so it takes this else branch. That branch programs the
ndc->rx_table that rndis_filter_device_add() filled in for the requested
channel count:

	for (i = 0; i < ndc->rx_table_sz; i++)
		ndc->rx_table[i] = ethtool_rxfh_indir_default(i, net_device->num_chn);

The host can grant fewer subchannels than were requested. The code sets
nvdev->num_chn = 1 + subchn_comp.num_subchannels and rejects only larger
grants. Can the programmed table then point at channels that were never
opened?

There is a second case. When rndis_set_subchannel() fails,
netvsc_subchan_work() forces num_chn to 1, but rx_table keeps its
multi-queue defaults. ethtool -x then reports entries beyond the number
of live queues.

Both branches programmed this stale table before the patch too, so the
behaviour has not changed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208111811.795852-1-gargaditya%40linux.microsoft.com
