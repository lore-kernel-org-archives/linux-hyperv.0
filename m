Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984886;
	b=dT0BGp6LA+7Rtbv4p7zAG0RsbOODbTjjkYFglEX0LMPxLrPizbCcVHODRIBO3O1bjeeQ
	 OkE5l1Mnjt0TKnUUPGiNMN/sKwVB98IaG0ut3Evd4KrNCsTaO24WwSFfItj1LjBSQFK5h
	 bsz6bdTCPGFiAYXfERz0xo5JqMBwzKglPE7gM2Hix2PEptsmQr4jNVbkDInDljPDzAIm+
	 tTWzf7ae834dAfSZ3dWGDktaSYwCCiot0N0I+gy9jkZH8PTgHinLBg5Jwb0OIWWChRviU
	 RX59I08VzQ2k31mmPpSSow6incabsnGGX2dvrLPPlKgQVFbR8LwrOASi0yucc1GCDOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984886;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aJ8XzASVtc/H3veGkDdwXVUa5l8ZqQROPlnltaskumY=;
	b=rvJe4PWS08iSFZtn9EeHdeKlOCWDmqMZp0NKiZj0KDjDk3JQZ+YfbKqDAXdHdwV7bWZC
	 UY+B02FAE1lSDKLTnqcGvy9Tg0hWiO6tOhkfYg/C4hAN04SJH6YBKIcHAQKIG9tRp2iHe
	 mThJVT66GEDwjhRKPzZw+pEVq/picvHTUWkcJveb4lgN2M3Q90fctjacRStJ5UDWFUNhI
	 oHZT+8IhfQzqSeXpwTNkOTRyigea4HyhC3OIiVGvEXf/4oGlBMgCaIqCUXz1zdCvISJj4
	 XYMTyJgdUQrwedeolSEO9Hru8CyNWFK8A6A7epwi9+9NbY8E04FxJpiwkVQW8SMFHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZuihF5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A1F606A33E;
	Wed, 23 Dec 2026 00:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZuihF5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF1E1F000D9;
	Wed, 23 Dec 2026 00:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984886;
	bh=aJ8XzASVtc/H3veGkDdwXVUa5l8ZqQROPlnltaskumY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DZuihF5t4uVOczDMtj4nAjWQaT8PV47mcyQPKeVVM6nbWQ4V9qP1c+/rKWTSQfzcB
	 WlX1yClLBGt3xYTAbSfK8zs6PrheOYFJW9HgHOuhajDedoSbaz4iREaIc4qJrh+K+7
	 /rUSej7HQ4l94Kumg+JdBZWGKw0W1ebI8x7CM9Qbx/w7wR0gn88p8ECOUMBbgjfNJ8
	 +NAtwfRczguRJw0b1D3IPDrcE3UQ/+qh/mokso41s4wMjNyor5Ig4Ev+3Ec5XZlgbd
	 ZVRjXbHjWd5gjAAEeCLgY/pv0KyvH3BrM39hH/cBXrAsgpjDSbyi1TVcesObF1eDBC
	 WwyZ3E2eIVzrg==
Subject: Re: [PATCH net v2 2/2] hv_netvsc: fall back to one queue when a sub
 channel fails to open
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ernis@linux.microsoft.com, stephen@networkplumber.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 00:14:45 +0000
Message-ID: <179798488535.179043.18354237003973513444@kernel.org>
In-Reply-To: <20261218155018.993217-3-julius@bairaktaris.de>
References: <20261218155018.993217-3-julius@bairaktaris.de>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 4 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new reopen/drop decision reads per-channel `opened` flags
  that may not be final.
- [Medium] After a sub channel fallback, the patch keeps nvdev->max_chn
  so that `ethtool -L` can raise the channel count again.
- [Medium] netvsc_sc_open() publishes its result with
  `atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn` and only…
- [Medium] On the reopen path, netvsc_subchan_work(), which is the
  subchan_work of the old nvdev queued on system_percpu_wq, frees its…
- [Medium] hv_netvsc: orphaned unopened subchannels break CPU offline
  when none open
- [Low] The commit message lists only the hang in
  netvsc_wait_until_empty() / napi_disable() as the pre-patch impact.
- [Low] netvsc_subchan_setup() now calls netvsc_devinfo_get(nvdev) before
  it sends the sub channel request.
- [Low] When netvsc_subchan_setup() takes the reopen path, it calls
  __netvsc_detach(ndev, nvdev).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but there is still
  a window during reconfiguration where netvsc_ndoxdp_xmit() can pick a…

--

hv_netvsc: fall back to one queue when a sub channel fails to open

netvsc_sc_open() now records which sub channels actually opened. If not
all of them did, rndis_set_subchannel() fails. netvsc_attach() and the
probe time sub channel work then fall back to one channel, and they set
the device up again when some sub channel had already opened.
netvsc_attach() also resets the real queue counts to 1 whenever it ends
up with one channel.

Link: https://github.com/microsoft/WSL/issues/41622

> The next netvsc_detach() or netvsc_close() then hangs in
> netvsc_wait_until_empty(), with RTNL held: napi_synchronize() waits for
> NAPI_STATE_SCHED to clear, and a disabled NAPI keeps it set.

[Severity: Low]
The commit message only describes the hang. Before this patch, wasn't
there also a NULL pointer dereference on the TX path?

netvsc_sc_open() sets nvchan->channel = new_sc before it calls
vmbus_open(). When vmbus_alloc_ring() fails with -ENOMEM, it returns
before the ring info is set up, so new_sc->outbound.ring_buffer stays
NULL.

rndis_set_subchannel() then returned 0 and ran:

	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
	...
	netif_set_real_num_tx_queues(ndev, nvdev->num_chn);

A flow hashed to the failed queue then reaches netvsc_send_pkt():

	u32 ring_avail = hv_get_avail_to_write_percent(&out_channel->outbound);

That ends in hv_get_bytes_to_write() reading rbi->ring_buffer->read_index
through a NULL ring_buffer.

The patch fixes this as well. Could the commit message mention the oops,
so that stable and CVE triage can see it?

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index a9d7afce4a753..a830018ee4ab5 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c

[ ... ]

> @@ -130,16 +148,8 @@ static void netvsc_subchan_work(struct work_struct *w)
>  	}
>  
>  	rdev = nvdev->extension;
> -	if (rdev) {
> -		ret = rndis_set_subchannel(rdev->ndev, nvdev, NULL);
> -		if (ret == 0) {
> -			netif_device_attach(rdev->ndev);
> -		} else {
> -			/* fallback to only primary channel */
> -			netvsc_drop_channels(nvdev, 1);
> -			nvdev->max_chn = 1;
> -		}
> -	}
> +	if (rdev)
> +		netvsc_subchan_setup(rdev->ndev, nvdev);
>  
>  	rtnl_unlock();
>  }

[Severity: Medium]
On the reopen path, netvsc_subchan_setup() frees the netvsc_device that
owns this work item, through __netvsc_detach(). netvsc_attach() then
publishes a new netvsc_device whose subchan_work is never queued. After
that, what waits for this work, which is still running?

netvsc_remove() cancels the work of the current device:

	cancel_work_sync(&nvdev->subchan_work);

That is now the new, idle work item, so the call returns immediately.
netvsc_drv_exit() only does rcu_barrier() and
destroy_workqueue(netvsc_wq). This work runs on system_percpu_wq, which
nothing flushes.

The old worker releases RTNL inside rtnl_unlock()->netdev_run_todo() and
still has to return into netvsc_subchan_work(). If it is preempted there,
can rmmod finish netvsc_remove() and free the module text before the
worker resumes?

Before the patch, this work never replaced its own netvsc_device, so
cancel_work_sync() in netvsc_remove() always waited for it.

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
> index beaa67c0c9194..ff30a9f2969c7 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c

[ ... ]

> @@ -1032,13 +1040,31 @@ static int netvsc_attach(struct net_device *ndev,
>  	if (nvdev->num_chn > 1) {
>  		ret = rndis_set_subchannel(ndev, nvdev, dev_info);
>  
> -		/* if unavailable, just proceed with one queue */
> +		/*
> +		 * If unavailable, proceed with one queue. A sub channel that
> +		 * opened is closed only together with the primary channel, so
> +		 * then set the device up again with one channel.
> +		 */
>  		if (ret) {
> +			reopen = netvsc_subchan_opened(nvdev);
>  			netvsc_drop_channels(nvdev, 1);
> -			nvdev->max_chn = 1;

[Severity: Medium]
What happens to the sub channels the host allocated when none of them
opened?

In that case netvsc_subchan_opened() returns false. netvsc_attach() and
netvsc_subchan_setup() then only call netvsc_drop_channels(nvdev, 1) and
keep the primary channel open.

That case is not rare. In the fragmented memory scenario this patch is
about, the order-8 ring allocation in vmbus_alloc_ring() is likely to
fail for every offered sub channel. That gives opened == 0.

By then NVSP_SUBCHANNEL_ALLOCATE has succeeded with num_subchn > 0, and
the host has offered that many sub channels. For each one:

- vmbus_process_offer() binds a target_cpu with init_vp_index() and
  links the channel on primary_channel->sc_list.
- vmbus_add_channel_work() sets the state to CHANNEL_OPEN_STATE and
  registers the sysfs kobjects before it calls netvsc_sc_open().
- When vmbus_open() fails, the state stays CHANNEL_OPEN_STATE.

Nothing closes the primary channel on this path. So nothing makes the
host take these sub channels back. They stay on sc_list for the life of
the device and keep their host side NetVSP resources.

When one of their target CPUs is later taken offline,
hv_synic_cleanup() walks channel->sc_list. It calls hv_pick_new_cpu()
for each sub channel whose target_cpu matches.
vmbus_channel_set_cpu() then fails with -EIO, because channel->state is
not CHANNEL_OPENED_STATE. Doesn't that make CPU offline fail for every
CPU that one of these orphaned sub channels is bound to?

The failed sub channels were left like this before the patch too. Now,
though, the patch has a path that sets the device up again, and the
commit message says it is skipped on purpose when none opened.

Should the reopen depend on whether the host allocated sub channels
(num_subchn > 0), not on whether one of them opened? And does closing
the primary channel actually make the host rescind sub channels that
were never opened? vmbus_close_internal() returns early for channels
that are not in CHANNEL_OPENED_STATE, so vmbus_close() would not close
them itself.

[Severity: Medium]
max_chn is no longer forced to 1 here, so ethtool -L can raise the
channel count after a fallback. Does the rndis_device left behind by the
fallback ever get a valid rss_key?

get_rndis_device() allocates the rndis_device with kzalloc. The only
writer of rdev->rss_key is rndis_set_rss_param_msg(), once the host
accepts new RSS parameters:

	memcpy(rdev->rss_key, rss_key, NETVSC_HASH_KEYLEN);

None of the fallback paths reach rndis_filter_set_rss_param():

- the new -EIO return in rndis_set_subchannel()
- the plain drop to one channel in netvsc_attach() and
  netvsc_subchan_setup()
- the reopen path, which adds the device again with num_chn = 1 and
  skips rndis_set_subchannel()

A later ethtool -L combined N goes through
netvsc_set_channels()->netvsc_devinfo_get(), which copies the zero key:

	memcpy(dev_info->rss_key, nvdev->extension->rss_key,
	       NETVSC_HASH_KEYLEN);

Then netvsc_attach()->rndis_set_subchannel(ndev, nvdev, dev_info) sends
that key to the host:

	if (dev_info)
		rndis_filter_set_rss_param(rdev, dev_info->rss_key);

Won't an all-zero Toeplitz key hash every flow to the same queue?
netvsc_get_rxfh() would also report the zero key through ethtool -x.

Before the patch, max_chn = 1 made netvsc_set_channels() reject the
raise, so this path could not be reached after a fallback. The sequence
ethtool -L 1 followed by ethtool -L N already had the same root cause.

> +			if (reopen) {
> +				rndis_filter_device_remove(hdev, nvdev);

[Severity: High]
Can the opened flags still change after netvsc_subchan_opened() reads
them above?

rndis_set_subchannel() has two early returns. Both come before
netvsc_drop_channels() and before the wait_event() on subchan_open:

	if (init_packet->msg.v5_msg.subchn_comp.status != NVSP_STAT_SUCCESS) {
		netdev_err(ndev, "sub channel request failed\n");
		return -EIO;
	}
	...
	if (num_subchn > nvdev->num_chn - 1) {
		netdev_err(ndev, "invalid number of allocated sub channel\n");
		return -EINVAL;
	}

Suppose the host still offers sub channels after reporting a bad status
or count. netvsc_sc_open() then runs from vmbus_add_channel_work() with no
lock held. num_chn was never lowered, so it passes the chn_index check,
calls napi_enable() and sleeps in vmbus_open(). Only after that does it
set nvchan->opened and increment open_chn.

If no flag is set yet, reopen is false. netvsc_drop_channels(nvdev, 1)
then calls netif_napi_del() on NAPIs that netvsc_sc_open() may be
enabling. A sub channel that opens later stays open, with chan_table[i]
as its callback context and an enabled but deleted NAPI.
netvsc_device_remove() never disables that NAPI, because num_chn is now
1.

If a flag is set, reopen is true. rndis_filter_device_remove() here, or
__netvsc_detach() in netvsc_subchan_setup(), then reaches
netvsc_device_remove()->free_netvsc_device_rcu(). Another
netvsc_sc_open() may still hold nvscdev and nvchan, taken outside any RCU
read section:

	nvscdev = rcu_dereference_raw(ndev_ctx->nvdev);
	if (!nvscdev || chn_index >= nvscdev->num_chn)
		return;

When it returns from vmbus_open(), it writes nvchan->opened and open_chn
in freed memory. The channel it opened also has the freed nvchan as its
callback context.

The missing wait on these early returns predates this patch. Aren't the
reopen or drop decision taken from this unsynchronized read, and the
immediate free after it, new here? On these paths, sub channels that
opened are also not closed together with the primary channel, as the
commit message says they are.

> +
> +				one_chn = *dev_info;
> +				one_chn.num_chn = 1;
> +				nvdev = rndis_filter_device_add(hdev, &one_chn);
> +				if (IS_ERR(nvdev))
> +					return PTR_ERR(nvdev);
> +			}
>  		}
>  	}
>  
> +	if (nvdev->num_chn == 1) {
> +		netif_set_real_num_tx_queues(ndev, 1);
> +		netif_set_real_num_rx_queues(ndev, 1);
> +	}
> +

[Severity: High]
This isn't a bug introduced by this patch, but during reconfiguration
there is still a window where XDP redirect can pick a TX queue with no
channel.

netvsc_device_add() publishes the new device early:

	rcu_assign_pointer(net_device_ctx->nvdev, net_device);

At that point chan_table[i > 0].channel is still NULL, or points to a sub
channel that has not finished opening. real_num_tx_queues keeps the old
value until rndis_set_subchannel() succeeds, or until the reset above
runs.

Before picking a queue, netvsc_ndoxdp_xmit() only checks for a NULL or
destroyed device. It does not check device presence or tx_disable:

	q_idx = smp_processor_id() % ndev->real_num_tx_queues;

The frame then goes through
netvsc_xdp_xmit()->netvsc_xmit()->netvsc_send()->netvsc_send_pkt(), which
uses nvchan->channel without a NULL check:

	u32 ring_avail = hv_get_avail_to_write_percent(&out_channel->outbound);

devmap redirect only checks IFF_UP, and netif_device_detach() does not
clear it. Redirected traffic can therefore arrive during ethtool -L or an
MTU change. Can this oops in softirq context?

The patch removes the permanent form of this state (ethtool -L combined 1
used to keep the old real counts). However, the reopen path in
netvsc_attach() adds another window, between the second
rndis_filter_device_add() and this reset.

[ ... ]

> @@ -1077,6 +1103,50 @@ static int netvsc_attach(struct net_device *ndev,
>  	return ret;
>  }
>  

[ ... ]

> +void netvsc_subchan_setup(struct net_device *ndev, struct netvsc_device *nvdev)
> +{
> +	struct netvsc_device_info *dev_info;
> +	bool reopen;
> +	int ret;
> +
> +	/* Taken before a sub channel opens: the fallback needs it */
> +	dev_info = netvsc_devinfo_get(nvdev);
> +	if (!dev_info) {
> +		netvsc_drop_channels(nvdev, 1);
> +		return;
> +	}

[Severity: Low]
netvsc_devinfo_get() allocates with GFP_ATOMIC:

	dev_info = kzalloc_obj(*dev_info, GFP_ATOMIC);

This caller runs from a workqueue in process context with RTNL held, so
it could sleep.

If the allocation fails, the sub channel request is never sent. The
device then runs with one queue, and the driver logs nothing, even if
the host would have granted every sub channel. Only ethtool -L brings
multi-queue back.

Before the patch, probe time multi-queue did not depend on any
allocation in netvsc_subchan_work(). Should this path log a message, or
use an allocation that may sleep?

> +
> +	ret = rndis_set_subchannel(ndev, nvdev, NULL);
> +	if (ret == 0) {
> +		netif_device_attach(ndev);
> +		goto out;
> +	}
> +
> +	/* fallback to only primary channel */
> +	reopen = netvsc_subchan_opened(nvdev);
> +	netvsc_drop_channels(nvdev, 1);
> +	if (reopen) {
> +		dev_info->num_chn = 1;
> +		ret = __netvsc_detach(ndev, nvdev);
> +		if (!ret)
> +			ret = netvsc_attach(ndev, dev_info);
> +		if (ret)
> +			netdev_err(ndev, "unable to set up one channel: %d\n",
> +				   ret);

[Severity: Low]
What state is the interface left in if __netvsc_detach() fails here?

By then, __netvsc_detach() has removed XDP with
netvsc_xdp_set(ndev, NULL, NULL, nvdev). If the interface is running, it
has also called netvsc_tx_disable(). It returns early if
rndis_filter_close() fails or netvsc_wait_until_empty() times out:

		ret = rndis_filter_close(nvdev);
		if (ret) {
			netdev_err(ndev,
				   "unable to close device (ret %d).\n", ret);
			return ret;
		}

netvsc_attach() is then skipped, and netvsc_devinfo_put() drops the saved
XDP program reference. The interface stays up with TX stopped, the
packet filter possibly closed and no XDP program. Nothing retries until
an administrator bounces the link.

netvsc_set_channels() and netvsc_change_mtu() handle a detach failure the
same way. There, though, the error goes back to the user who asked for
the change. Here it follows an automatic fallback at probe time that no
one requested.

> +	}
> +out:
> +	netvsc_devinfo_put(dev_info);
> +}

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
> index b42eaf44188c8..48f0381a1f349 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -1272,6 +1272,8 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
>  		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
>  				     NULL);
>  		napi_disable(&nvchan->napi);
> +	} else {
> +		nvchan->opened = true;
>  	}
>  
>  	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)

[Severity: Medium]
netvsc_sc_open() still touches nvscdev after the final count is visible:

	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
		wake_up(&nvscdev->subchan_open);

wait_event() in rndis_set_subchannel() checks the condition before it
sleeps. If every offer was handled first, the waiter goes on without
waiting for this wake_up().

With this patch, a partial failure leads straight to teardown.
rndis_set_subchannel() returns -EIO. If any sub channel opened,
netvsc_attach() calls rndis_filter_device_remove() and
netvsc_subchan_setup() calls __netvsc_detach(). Both reach
netvsc_device_remove()->free_netvsc_device_rcu(), and the netvsc_device
is freed after one grace period.

netvsc_sc_open() holds no lock, no reference and no RCU read section
here. If it is preempted between atomic_inc_return() and wake_up() for
longer than the teardown plus a grace period, does wake_up() then take
the spinlock of the freed subchan_open waitqueue?

The same pattern existed before, when a user reconfiguration followed a
successful wait. The patch now runs a teardown automatically right after
the wait.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218155018.993217-1-julius%40bairaktaris.de
