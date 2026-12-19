Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695444;
	b=4KVM+ZGs4CsTafH+ul5tnxlL5JO5kSwKckL203958odl3uyp5yCi52uK0rbix1qovNsM
	 pkvUtxISNnTnCkcHdBGqJgFOrOxxJP3yR1t6PXD8nqOfy/mhoQLJ+VjbLlcm+mkkez8Ud
	 3Avbns2UDNXUD2Nhf88M1aaHdsiuZNkiF7eFNsTWVSA+gVC2BkhtiYln9MlKZyvzE0Z8a
	 /kKqFxRfuPF8qw+p3i3QWgR/RRG9H3bKXltr2p6jCCXbabpYwRzP8b4EmJ1GovGqszD5l
	 7wk+nGIBqLL94miPsxvxJWHIWOFHuhQrWs/Rf9taQ14X9Kv4jd2liQvhBO94K96LAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xUJYQWL+UGJMiGbxhM+sjcXOK4C8bH7J+JbKX3lCFls=;
	b=Nu3x3UrqyU1V0LIkn9qwPwRm5k2YzQHM63mJig4y/zurfVb2x8h0HL9LFgit/ud9XrIs
	 BnYMA3eiQNCK9fB98ymhQBQ55Kz2l62N6LogvasmOb6gAUAM7pzRal/63NgfvHSU85Z/W
	 XSQiJf2Es+UcgUQx1lUu8xwH5UfPgBLDa1J50ZbL88aFzgWbiI6aeZ837lCeNSeqArYEP
	 Eb5tlkTilRr2RdZ0GEMqdTFVXq5upn9R93FRVSpNsdQ44JHXjkxT9mwA5rWqnS4uk+nBM
	 dUocZMN/mz4bOAU/LhrfrVJtJiSFqSt0t7dkBmmlrRw6ljWx6ysjfPZu3TUD00fvt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh+ESB5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C34CB606A333
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 15:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh+ESB5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0461F000DA;
	Sat, 19 Dec 2026 15:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695444;
	bh=xUJYQWL+UGJMiGbxhM+sjcXOK4C8bH7J+JbKX3lCFls=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Zh+ESB5a/IjuQFHLUx90gZETjn1wMRmuoKFJkNKBv7uaTwZGyBad+jlt48nkXXY6D
	 0ZqG/9pPKSC+vzjN0S6rQTvRE6GPUvidgoiT3z0XKBRNZmOOckP/E91wS9f4bZj00u
	 tJXlqpvTCjXAqJT1F2aDQiwrK7TrKEF/kvTBV1UuTwRz3YT0JB/TYILlk55kQecxch
	 ++OhyGLBswDj3zDZXXNpRwE9kKPTn6wNZrtC5aazU6wpL3bkFIzzwHKnb2SP5GCHkJ
	 pc7uc5oBHZGCei/7Z/f534EVSvvA/XdiNv+b4n2sE9lyk9SRMoKwfcyWfSZsKCHVX8
	 WnNAXvwEu6E+A==
Message-ID: <sashiko-outbox-279621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/2] hv_netvsc: fall back to one queue when a sub
 channel fails to open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261218155018.993217-3-julius@bairaktaris.de>
References: <20261218155018.993217-1-julius@bairaktaris.de>
 <20261218155018.993217-3-julius@bairaktaris.de>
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
Date: Sat, 19 Dec 2026 15:50:44 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] hv_netvsc: one-channel fallback leaves rss_key zeroed for
  later ethtool -L
- [Medium] hv_netvsc: failed __netvsc_detach() in netvsc_subchan_setup()
  wedges device
- [Medium] hv_netvsc: early rndis_set_subchannel() errors race with
  netvsc_sc_open()
- [Medium] hv_netvsc: orphaned unopened subchannels break CPU offline
  when none open
- [Low] hv_netvsc: duplicate subchannel offer causes double
  napi_disable() deadlock
--

commit 03784fe8a8724bd76660c50b027c78f4f2b2145b
Author: Julius Bairaktaris <julius@bairaktaris.de>

hv_netvsc: fall back to one queue when a sub channel fails to open

This commit records which VMBus sub channels actually opened in
netvsc_sc_open() and falls back to one queue unless all of them opened,
reopening the device with one channel when at least one sub channel had
opened.

Link: https://github.com/microsoft/WSL/issues/41622

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index beaa67c0c9194..ff30a9f2969c7 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1032,13 +1040,31 @@ static int netvsc_attach(struct net_device *ndev,
>  	if (nvdev->num_chn > 1) {
>  		ret =3D rndis_set_subchannel(ndev, nvdev, dev_info);
> =20
> -		/* if unavailable, just proceed with one queue */
> +		/*
> +		 * If unavailable, proceed with one queue. A sub channel that
> +		 * opened is closed only together with the primary channel, so
> +		 * then set the device up again with one channel.
> +		 */
>  		if (ret) {
> +			reopen =3D netvsc_subchan_opened(nvdev);
>  			netvsc_drop_channels(nvdev, 1);
> -			nvdev->max_chn =3D 1;
> +			if (reopen) {
> +				rndis_filter_device_remove(hdev, nvdev);
> +
> +				one_chn =3D *dev_info;
> +				one_chn.num_chn =3D 1;
> +				nvdev =3D rndis_filter_device_add(hdev, &one_chn);
> +				if (IS_ERR(nvdev))
> +					return PTR_ERR(nvdev);
> +			}
>  		}
>  	}

[Severity: Medium]
Does keeping nvdev->max_chn above 1 on fallback leave rdev->rss_key all
zeroes for a later ethtool -L?

get_rndis_device() zero-initializes rdev->rss_key, and only
rndis_set_rss_param_msg() ever populates it.  When netvsc_attach() or
netvsc_subchan_setup() falls back to one channel,
rndis_filter_set_rss_param() never runs, and netvsc_attach() also discards
dev_info->rss_key.

If userspace later raises combined channels with ethtool -L,
netvsc_devinfo_get() copies that all-zeroes key into dev_info->rss_key and
rndis_set_subchannel() programs it into the host instead of netvsc_hash_key,
breaking RSS hashing.

[Severity: Medium]
Can gating the reopen on netvsc_subchan_opened() leave offered sub channels
orphaned when none of them open?

When NVSP_SUBCHANNEL_ALLOCATE allocates sub channels but vmbus_open() fails
for all of them (for example under fragmented memory),
netvsc_subchan_opened() is false and the primary channel is never closed,
both here and in netvsc_subchan_setup().

Those unopened sub channels remain on primary_channel->sc_list in
CHANNEL_OPEN_STATE with bound target_cpu values.  Offlining any of those
CPUs later fails with -EIO in hv_synic_cleanup() -> hv_pick_new_cpu() ->
vmbus_channel_set_cpu() because channel->state !=3D CHANNEL_OPENED_STATE.
Reopening whenever NVSP_SUBCHANNEL_ALLOCATE allocated sub channels would
avoid leaving them behind.

[ ... ]

> +	/* fallback to only primary channel */
> +	reopen =3D netvsc_subchan_opened(nvdev);
> +	netvsc_drop_channels(nvdev, 1);
> +	if (reopen) {
> +		dev_info->num_chn =3D 1;
> +		ret =3D __netvsc_detach(ndev, nvdev);
> +		if (!ret)
> +			ret =3D netvsc_attach(ndev, dev_info);
> +		if (ret)
> +			netdev_err(ndev, "unable to set up one channel: %d\n",
> +				   ret);
> +	}

[Severity: Medium]
What happens if __netvsc_detach() fails here while the interface is already
up?

Because netvsc_subchan_work() runs asynchronously after register_netdevice(=
),
netif_running(ndev) can already be true.  If rndis_filter_close() fails
under memory pressure or netvsc_wait_until_empty() times out,
__netvsc_detach() returns early before rndis_filter_device_remove() and
vmbus_close().

Since netvsc_drop_channels() already deleted the sub channel NAPIs and
__netvsc_detach() already stripped XDP and called netvsc_tx_disable(),
logging and returning leaves the opened VMBus sub channels unclosed with
deleted NAPIs and wedges the running interface with tx_disable set and TX
queues stopped.

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index b42eaf44188c8..48f0381a1f349 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1272,6 +1272,8 @@ static void netvsc_sc_open(struct vmbus_channel *ne=
w_sc)
>  		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
>  				     NULL);
>  		napi_disable(&nvchan->napi);
> +	} else {
> +		nvchan->opened =3D true;
>  	}

[Severity: Low]
Can a duplicate sub_channel_index offer cause a double napi_disable()
deadlock?

vmbus_process_offer() only rejects sub_channel_index =3D=3D 0 and does not
enforce uniqueness across primary_channel->sc_list.  If a non-conforming
host sends a second offer for an already opened chn_index while
NAPI_STATE_SCHED is set and the second vmbus_open() fails, netvsc_sc_open()
disables the NAPI without clearing nvchan->opened and increments open_chn
again.

rndis_set_subchannel() then enters its fallback loop, sees nvchan->opened
still true, and calls napi_disable() a second time under rtnl_lock(),
spinning forever in napi_disable_locked().  Rejecting duplicate offers or
clearing nvchan->opened on failure would prevent this.

[ ... ]

> @@ -1330,6 +1332,34 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	wait_event(nvdev->subchan_open,
>  		   atomic_read(&nvdev->open_chn) =3D=3D nvdev->num_chn);
> =20
> +	/* Pairs with atomic_inc_return() in netvsc_sc_open() */
> +	smp_rmb();
> +
> +	/*
> +	 * open_chn also counts the sub channels that failed to open. They
> +	 * have no ring buffer and a disabled NAPI, so fall back to one queue:
> +	 * disable the NAPI of those that opened, and let the caller close them.
> +	 */
> +	for (i =3D 1; i < nvdev->num_chn; i++) {
> +		if (nvdev->chan_table[i].opened)
> +			opened++;
> +	}
> +	if (opened !=3D nvdev->num_chn - 1) {
> +		netdev_warn(ndev, "%u of %u sub channels opened, using one queue\n",
> +			    opened, nvdev->num_chn - 1);
> +		for (i =3D 1; i < nvdev->num_chn; i++) {
> +			if (!nvdev->chan_table[i].opened)
> +				continue;
> +
> +			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
> +					     NULL);
> +			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
> +					     NULL);
> +			napi_disable(&nvdev->chan_table[i].napi);
> +		}
> +		return -EIO;
> +	}

[Severity: Medium]
Can the early error returns in rndis_set_subchannel() race with
netvsc_sc_open()?

vmbus_set_sc_create_callback() registers netvsc_sc_open() in
rndis_filter_device_add() before rndis_set_subchannel() runs.  If a
non-conforming host sends sub channel offers while returning an error status
or an out-of-range num_subchn, rndis_set_subchannel() returns before
wait_event(), smp_rmb(), and the NAPI disable loop:

CPU0 (RTNL)                       CPU1 (handle_sub_chan_wq)
rndis_set_subchannel()
  vmbus_sendpacket(...)
                                  netvsc_sc_open()
                                    napi_enable(&nvchan->napi)
                                    netif_queue_set_napi(...)
  num_subchn > nvdev->num_chn - 1
  return -EINVAL
netvsc_attach()
  netvsc_subchan_opened(nvdev)
  netvsc_drop_channels(nvdev, 1)
    netif_napi_del(&nvchan->napi) <-- WARN_ON, NAPI still enabled
                                    vmbus_open(...)

Both netvsc_attach() and netvsc_subchan_setup() then read
chan_table[i].opened without synchronization, race on nvdev->num_chn, and
delete enabled NAPIs in netvsc_drop_channels(), hitting
WARN_ON(!test_bit(NAPI_STATE_SCHED, &napi->state)) in
__netif_napi_del_locked() and leaving stale queue NAPI pointers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218155018.9932=
17-1-julius@bairaktaris.de?part=3D2
