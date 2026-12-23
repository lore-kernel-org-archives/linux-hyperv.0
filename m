Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984885;
	b=s6TIaXMrCtjkWVPsGThhUmETsRCPJ6BV3YpLmeKelBl9YL804utFy4s6hL2ERqNSIsSf
	 E/rdEiUtnJvVf0nJmXtOgP7FHRST7d86o6+8uBNcrW7hZozj6l8UnOylqaAVDrGvs3ECa
	 IUrCA/hLK+vP/HbWuGyMVkfljo5bas/DnuL0frkB3l0Al1neyAmtea1Kx3EGHlFbzSz+y
	 ILyGir89l8ENe+7aA9nzAME3mVf8ykH9yhUMiflTVEDGRWkcVf5f7r3dltKKkguUNPLy+
	 p9uIUtONFHwszJ/zDopXqzpl5qeGfZ2rqHwsRihzwYf/3PqMb6owc2BU7x0/ASlftgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984885;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jHD8whpThS1lVhJJnPTj06IOnrBLgMgQ0D1OJm9ZG4w=;
	b=OlJjbVthldsKpjI38uKAKISEiQ5qclHASGgcB5Z7AXG5hRTtR4RUcoFmqhBEaxNm9Reu
	 wnmBANtp5Oh0ajrC7Katc8r6pmtH0utd0Pl5sJw5ARADSi7ij17E1d1LReylrQtUwLFBi
	 KZlrLux6b9C0lmkjYO6qIQw3Gz0FGgpZsiQPMpFQs1q9LqbrHvN6NmATtaQf35+2/oIfd
	 wVO9esWYY74zA2yoDYxpHxMRi74f9cg0v2WpDb9gZ6gGN/tN1H/5Xb/nW8my713KIF0/L
	 JVo3fShYcKaAV1GLsb16rYE/hmp7LXhA3sE702aYY38LbkPqxkx8Ziujjna7b/DiQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBJCeqT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F97F606A333;
	Wed, 23 Dec 2026 00:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBJCeqT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4802F1F000D9;
	Wed, 23 Dec 2026 00:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984885;
	bh=jHD8whpThS1lVhJJnPTj06IOnrBLgMgQ0D1OJm9ZG4w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JBJCeqT2wsejzN2ZPJ4yTCN+U7hmoFW/MEbNH8A/l38UkU6W3GVF0o5o+Vb08gz/e
	 JvhrImVAokSqj1Bd+FObnEPUaKdq2a5SD5Ep1nB5uZTchEbmX8e4dO/EnU/3H1mTlC
	 sSMLp4HSdSt3VDYkBXK1RHNtBDv2G+FxYaUzQcf+mw+9gUm5MFhq3OragAF4eoWcFn
	 L56Zs5PcnaINLzCky625hDXFlpOp4ALTFD8zFWJTbe8o71KqmkEmP0QmFzZ5uxsEvq
	 VVMbyt32dWAXSH8xcKpGlZ1Z1elxPb1nrUTa+cPNovdAZiLpbWA7VQoec0Z+M+oPUw
	 Ofp1Rc30howyw==
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a
 lower count drops
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ernis@linux.microsoft.com, stephen@networkplumber.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 00:14:43 +0000
Message-ID: <179798488375.179043.8167827225087427418@kernel.org>
In-Reply-To: <20261218155018.993217-2-julius@bairaktaris.de>
References: <20261218155018.993217-2-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] netvsc_drop_channels() (drivers/net/hyperv/netvsc.c:105-113)
  calls netif_napi_del() on chan_table[i].napi for every i from the new…
- [Medium] The commit says it fixes this: "When the host grants fewer sub
  channels, the indirection table also keeps entries for queues that do…

--

hv_netvsc: delete the NAPIs of the channels a lower count drops

This patch adds netvsc_drop_channels(). The helper lowers nvdev->num_chn
and deletes the NAPIs of the channels above the new count, and the patch
uses it everywhere num_chn is lowered. It also moves the default RSS
indirection table fill from rndis_filter_device_add() to
rndis_set_subchannel(), so the fill happens after the host has granted the
sub channel count.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..a9d7afce4a753 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -93,6 +93,25 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
>  	return 0;
>  }
>  
> +/**
> + * netvsc_drop_channels - lower the channel count of a netvsc device
> + * @nvdev: the netvsc device
> + * @num_chn: the new channel count, at most @nvdev->num_chn
> + *
> + * rndis_filter_device_add() added a NAPI for every channel it asked the host
> + * for, and netvsc_device_remove() deletes only num_chn of them, so delete the
> + * NAPIs of the channels dropped here. They must not be enabled.
> + */
> +void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
> +{
> +	u32 i;
> +
> +	for (i = num_chn; i < nvdev->num_chn; i++)
> +		netif_napi_del(&nvdev->chan_table[i].napi);

[Severity: Medium]
Can the new call sites guarantee the "They must not be enabled" rule?

rndis_filter_device_add() registers netvsc_sc_open() as the sub channel
create callback. It runs from the vmbus offer work without RTNL. It checks
the index against whatever num_chn it sees at that moment, then enables
the NAPI and opens the channel:

drivers/net/hyperv/rndis_filter.c:netvsc_sc_open() {
    ...
	if (!nvscdev || chn_index >= nvscdev->num_chn)
		return;
    ...
	napi_enable(&nvchan->napi);
	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
			     &nvchan->napi);
	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
			     &nvchan->napi);

	ret = vmbus_open(new_sc, netvsc_ring_bytes,
    ...
}

Its own comment says it fires while the driver waits on channel_init_wait.
So offers can be handled before the allocate completion arrives. That
seems to leave three paths where netvsc_drop_channels() deletes the
enabled NAPI of an open sub channel:

- rndis_set_subchannel() calls netvsc_drop_channels(nvdev, 1 + num_subchn)
  after the host may already have offered an index at or above the count
  it then grants. The num_chn check in netvsc_sc_open() is also not
  synchronized with this lowering.

- netvsc_attach() calls netvsc_drop_channels(nvdev, 1) after
  rndis_set_subchannel() returns early with -EIO (bad completion status)
  or -EINVAL (num_subchannels out of range). Sub channels may already be
  open at that point, and neither path disables their NAPIs.

- netvsc_detach() drops to one channel when cancel_work_sync() cancels
  subchan_work. netvsc_sc_open() is still registered then, so NAPIs of
  sub channels the host offered on its own may already be enabled.

In each case, wouldn't __netif_napi_del_locked() hit its
WARN_ON(!test_bit(NAPI_STATE_SCHED, &napi->state))?

After that, the NAPI is off dev->napi_list but still enabled. The rx/tx
queue napi pointers still point at it.

netvsc_device_remove() only disables and unlinks NAPIs below the lowered
num_chn. vmbus_close() then frees the sub channel ring, and
free_netvsc_device_rcu() frees the nvdev that embeds the NAPI. Can a
pending poll or a reader of queue->napi then touch freed memory?

Should netvsc_drop_channels() call napi_disable() and clear the queue
napi links for channels that were opened before it deletes them?

A well-behaved host shouldn't send these replies. The existing "invalid
number of allocated sub channel" check suggests they are treated as
untrusted, though.

Before this patch, the same host behavior left the enabled NAPI on
napi_list. So the patch changes the symptom more than it adds a new
trigger, but the WARN comes from the new call sites.

The issue still seems to be there at the end of the series. "hv_netvsc:
fall back to one queue when a sub channel fails to open" disables opened
NAPIs only on the path after wait_event(), when not all sub channels
opened. Both netvsc_attach() and netvsc_subchan_setup() still call
netvsc_drop_channels(nvdev, 1) after the early -EIO/-EINVAL returns.

> +
> +	nvdev->num_chn = num_chn;
> +}

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
> index 9622513275069..b42eaf44188c8 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c

[ ... ]

> @@ -1332,6 +1333,12 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
>  		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
>  
> +	if (!netif_is_rxfh_configured(ndev)) {
> +		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
> +			ndev_ctx->rx_table[i] =
> +				ethtool_rxfh_indir_default(i, nvdev->num_chn);
> +	}
> +
>  	/* ignore failures from setting rss parameters, still have channels */
>  	if (dev_info)
>  		rndis_filter_set_rss_param(rdev, dev_info->rss_key);

[Severity: Medium]
The commit message says:

    When the host grants fewer sub channels, the indirection table also
    keeps entries for queues that do not exist, and rndis_set_subchannel()
    sends it to the host.

Can this still happen when the user has configured the table? The refill
is skipped when netif_is_rxfh_configured() is true. Nothing checks the
configured entries against the count the host granted.

The sequence I have in mind:

netvsc_probe() schedules subchan_work while nvdev->num_chn is still the
requested count N. It then registers the netdev and releases RTNL.

netvsc_subchan_work() only calls rtnl_trylock() and reschedules itself on
failure. So an ethtool -X from a user, udev or a network manager can run
first. netvsc_get_rx_ring_count() reports N, and netvsc_set_rxfh()
accepts entries up to N - 1:

drivers/net/hyperv/netvsc_drv.c:netvsc_set_rxfh() {
    ...
	if (rxfh->indir) {
		for (i = 0; i < ndc->rx_table_sz; i++)
			if (rxfh->indir[i] >= ndev->num_chn)
				return -EINVAL;
    ...
}

The table is stored in ndc->rx_table, and the ethtool core sets
IFF_RXFH_CONFIGURED.

Then subchan_work runs rndis_set_subchannel(). The host grants M - 1 sub
channels with M < N, and netvsc_drop_channels() lowers num_chn to M. The
refill above is skipped, so rndis_filter_set_rss_param() sends entries
that point at queues M..N-1 to the host.

The ethtool core only checks a configured table against channel
reductions made through set_channels. This host-driven reduction is not
covered by that check.

On reattach, rndis_filter_device_add() reallocates rx_table zeroed, so
this looks limited to the window between probe and subchan_work. The
final state of the series has the same logic.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218155018.993217-1-julius%40bairaktaris.de
