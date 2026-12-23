Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030780;
	b=VX/A4Nu9HfqOK4u7kQEEeaAWrf0pH2FLB+CcNi7WnUmdobGWkwzShKEMwNFy7Bdf40EY
	 ZGlpauhiYL9On71XVS7t1ycaDnq5LQKCO6uXXOFI4chdbCg1mNWE7QvVijZ5ZMS657Jju
	 UX8jJ1yC2tAskmYadBcfxhWSNOUoZdQ+1yB0H9njss/q3NZ4yxjOcCJFWqL0z8SfIIAgB
	 eh+9EaG1O22D5X6rIVgf03NbelBF8+PkSonkWzuxTaxE8BcIdf+slnr+ZTcizYh5Ezjp6
	 Nl2YnkkD/y1PtaxouRX0TbakZu5XeBM4BVwLbCPIE5wYGqQP2Phf5c0itU0JCwqkf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HqRdu3s0OtyOcF2gAILlYdM7z2REw7JGdUy3C1s+VuI=;
	b=iOCyu4W7Rz8ucohNCj60StV9IblI9rUEaPgu8k1YkRBUmYy7nB2Rmeok0KVZHhuzZfa5
	 /My/N6xmY4edz/Cdy+u4Mmg12q4yU5oa0Q7RbHmIBs9b5mj40kA35t7BOZ0KQ1//dac1R
	 3biVWu7fDvKWl+UUXA+FL8tgaSqMMqo16W/7XwiCO/7LO4r9LvO1tOs7av9F8FfYoIX8s
	 56zYF4OI1EECMiZT/lbVj1HL2fm26PUnpDsJikhDOHqrAhXkXNTAHoM7kYNGgUBWmPWxL
	 aYkVYjzDtWPsvDx7hjdF1uAAUjn+4Ek/UaQr8V41GYt37Sm30ciSanVsNbko/zeBqkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGugvuRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76661606A338
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 12:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGugvuRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0751F000E7;
	Wed, 23 Dec 2026 12:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030780;
	bh=HqRdu3s0OtyOcF2gAILlYdM7z2REw7JGdUy3C1s+VuI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LGugvuRnVXTuXnR0dnJG5OCU59s+xx6wQ2YN7DJpOXOCK0hGUpAxoLLzci+kCUOYa
	 oewVyLRTYtr1b2hkKi7JyJJic2tLjpDUCWPFVXSvSA4AGivr2XyENywccT2Lj24Ai0
	 ETXcyXWHYjE9RGyyFwNC+4XCuAbEdAS3+xvLCaMwl5cD9Fr0ZZiZblreejD3Wc1Rpj
	 vPqnqMSz759DrAZ4AgZpf0Dr3+nZ/cqWAx/7D8XyhoGqbt8774iLRu3kZztbwDls3g
	 LQSAhywMpMLSbB0riOrk+Nnkd/emspFksQuBI+1L4zYfYTR/kObD5qIH+xBax7IaOj
	 5kcjHpu9GWBfg==
Message-ID: <sashiko-outbox-286191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] net: hv_netvsc: do not wait forever for the host
 on a rescinded channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261222125904.95118-10-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-10-ernis@linux.microsoft.com>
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
Date: Wed, 23 Dec 2026 12:59:39 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: hv_netvsc: UAF and double-free of dma_range in
  rndis_request_put_ref()
- [Medium] hv_netvsc: netvsc_device_remove() frees subchannel SKBs on
  close failure
- [Medium] hv_netvsc: per-slot requestor spinlock scan under RTNL on
  remove
- [Medium] net: hv_netvsc: swallowed -ENODEV on rescind bypasses
  netvsc_attach() failure
- [Medium] net: hv_netvsc: unmap and free aborted RNDIS request before
  ring teardown
- [Medium] net: hv_netvsc: UAF read in netvsc_device_idle() without RCU
  or sc_lock
- [Low] hv_netvsc: redundant synchronize_net() under RTNL in
  netvsc_device_remove()
--

commit c3dc4c85aa4962a5cded65cfdf3224894c05d639
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: do not wait forever for the host on a rescinded channel

This commit bounds waits for RNDIS responses, subchannel setup, and send
draining so they abort when the primary VMBus channel is rescinded. It also
refcounts RNDIS requests to unmap DMA on final release, disables TX and
multicast work before RNDIS teardown, and reclaims pending TX SKBs after
ring teardown.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index d4f645132adf9..da7da6ea798af 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -766,6 +766,38 @@ static int netvsc_connect_vsp(struct hv_device *devi=
ce,
>  	return ret;
>  }
> =20
> +static void netvsc_drain_chan_pending_tx(struct hv_device *device,
> +					 struct netvsc_device *nvdev,
> +					 struct netvsc_channel *nvchan,
> +					 struct sk_buff_head *pending_skbs)
> +{
> +	struct vmbus_channel *chan =3D nvchan->channel;
> +	u32 trans_id;
> +
> +	if (nvchan->msd.skb) {
> +		dev_kfree_skb_any(nvchan->msd.skb);
> +		nvchan->msd.skb =3D NULL;
> +		nvchan->msd.pkt =3D NULL;
> +		nvchan->msd.count =3D 0;
> +	}
> +
> +	if (!chan || (nvchan !=3D &nvdev->chan_table[0] && chan =3D=3D device->=
channel))
> +		return;
> +
> +	for (trans_id =3D 1; trans_id <=3D chan->requestor.size; trans_id++) {
> +		u64 req_addr =3D vmbus_request_addr(chan, trans_id);
> +
> +		if (req_addr =3D=3D VMBUS_RQST_ERROR ||
> +		    req_addr =3D=3D VMBUS_NO_RQSTOR || !req_addr ||
> +		    req_addr =3D=3D (unsigned long)&nvdev->channel_init_pkt)
> +			continue;
> +
> +		__skb_queue_tail(pending_skbs,
> +				 (struct sk_buff *)(unsigned long)req_addr);
> +	}
> +	atomic_set(&nvchan->queue_sends, 0);
> +}

[Severity: Medium]
Does scanning every requestor slot one by one introduce a latency regression
under rtnl_lock()?

With the default ring_size of 128, netvsc_rqstor_size() allocates over 40,0=
00
slots per channel, and vmbus_request_addr() takes and releases the requestor
spinlock with IRQs disabled on every iteration.  Across 64 channels in
netvsc_device_remove(), that runs ~2.7 million spin_lock_irqsave() cycles
without cond_resched() while holding global rtnl_lock(), even on normal
MTU, channel, or ring-parameter reconfigurations where no requests are
pending.  Taking lock_requestor() once per channel and iterating set bits in
rqstor->req_bitmap (or adding a VMBus drain helper) would avoid this.

> @@ -775,12 +807,15 @@ void netvsc_device_remove(struct hv_device *device)
>  	struct net_device_context *net_device_ctx =3D netdev_priv(ndev);
>  	struct netvsc_device *net_device
>  		=3D rtnl_dereference(net_device_ctx->nvdev);
> +	struct sk_buff_head pending_skbs;
> +	struct sk_buff *skb;
>  	int i;
> =20
>  	netvsc_revoke_recv_buf(device, net_device, ndev);
>  	netvsc_revoke_send_buf(device, net_device, ndev);
> =20
>  	RCU_INIT_POINTER(net_device_ctx->nvdev, NULL);
> +	synchronize_net();
>  	vmbus_set_sc_create_callback(device->channel, NULL);
> =20
>  	/* Disable NAPI and disassociate its context from the device. */

[Severity: Low]
Is this synchronize_net() redundant with the netif_napi_del() loop right
below it?

net_device->num_napi is always at least 1, and each netif_napi_del() already
calls synchronize_net(), so this adds an extra blocking RCU grace period
under rtnl_lock() on every remove, suspend, or reconfiguration.

> @@ -793,14 +828,30 @@ void netvsc_device_remove(struct hv_device *device)
>  		netif_napi_del(&nvchan->napi);
>  	}
> =20
> +	__skb_queue_head_init(&pending_skbs);
> +	for (i =3D 0; i < VRSS_CHANNEL_MAX; i++)
> +		netvsc_drain_chan_pending_tx(device, net_device,
> +					     &net_device->chan_table[i],
> +					     &pending_skbs);
> +
>  	/*
>  	 * At this point, no one should be accessing net_device
>  	 * except in here
>  	 */
>  	netdev_dbg(ndev, "net device safe to remove\n");
> =20
> -	/* Now, we can close the channel safely */
> -	vmbus_close(device->channel);
> +	/*
> +	 * Now, we can close the channel safely. Reclaim uncompleted TX SKBs
> +	 * only after ring GPADL teardown succeeds.
> +	 */
> +	if (vmbus_disconnect_ring(device->channel) =3D=3D 0) {
> +		vmbus_free_ring(device->channel);
> +		while ((skb =3D __skb_dequeue(&pending_skbs)) !=3D NULL) {
> +			netvsc_dma_unmap(device,
> +					 (struct hv_netvsc_packet *)skb->cb);
> +			dev_kfree_skb_any(skb);
> +		}
> +	}

[Severity: Medium]
Can this prematurely DMA-unmap and free pending TX SKBs from a subchannel
whose ring GPADL teardown failed?

vmbus_disconnect_ring() discards failures from vmbus_close_internal() on
subchannels and returns only the primary channel's close status:

drivers/hv/channel.c:vmbus_disconnect_ring() {
...
		if (!cur_channel->rescind_ref ||
		    completion_done(&cur_channel->rescind_event)) {
			if (vmbus_close_internal(cur_channel) =3D=3D 0)
				vmbus_free_ring(cur_channel);
		}
...
	ret =3D vmbus_close_internal(channel);
	mutex_unlock(&vmbus_connection.channel_mutex);

	return ret;
}

If ring teardown fails on a subchannel while succeeding on the primary,
vmbus_disconnect_ring() still returns 0, and netvsc_device_remove() unmaps
SWIOTLB bounce buffers and frees guest SKB pages that may still be
referenced by GPA-direct descriptors in the subchannel ring.

[ ... ]

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 229ad7cb4449b..ac388f559b669 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c
> @@ -1035,6 +1035,8 @@ static int netvsc_attach(struct net_device *ndev,
>  		/* if unavailable, just proceed with one queue */
>  		if (ret) {
>  			netvsc_subchannel_fallback(ndev, nvdev);
> +			if (READ_ONCE(hdev->channel->rescind))
> +				goto err1;
>  			ret =3D netif_set_real_num_queues(ndev, 1, 1);
>  			if (ret) {
>  				netdev_err(ndev, "failed to set fallback queue counts: %d\n",

[Severity: Medium]
Can a channel rescind still bypass this check and leave a rescinded device
attached?

In rndis_filter_device_add(), if the OID_GEN_RECEIVE_SCALE_CAPABILITIES
query aborts with -ENODEV on rescind, it jumps to out and returns success
with num_chn =3D 1, so netvsc_attach() skips the if (nvdev->num_chn > 1)
block and leaves the rescinded channel attached with stale multi-queue
counts.

Similarly, rndis_set_subchannel() ignores -ENODEV from
rndis_filter_set_rss_param() and returns 0, which also bypasses the if (ret)
rescind check here.

[ ... ]

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index 64123b8ec6380..ee73e728c97e2 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c
> @@ -115,16 +118,59 @@ static struct rndis_request *get_rndis_request(stru=
ct rndis_device *dev,
>  	return request;
>  }
> =20
> +static void rndis_request_put_ref(struct hv_device *hv_dev,
> +				  struct rndis_request *req)
> +{
> +	if (refcount_dec_and_test(&req->refs)) {
> +		netvsc_dma_unmap(hv_dev, &req->pkt);
> +		kfree(req);
> +	}
> +}

[Severity: High]
Can this trigger a use-after-free and double free of req->pkt.dma_range in
an Isolation VM when DMA mapping fails?

In netvsc_dma_map(), the dma_mapping_error() error path frees
packet->dma_range without clearing the pointer to NULL:

drivers/net/hyperv/netvsc.c:netvsc_dma_map() {
...
		if (dma_mapping_error(&hv_dev->device, dma)) {
			kfree(packet->dma_range);
			return -ENOMEM;
		}
...
}

When rndis_filter_send_request() fails on SWIOTLB exhaustion, the caller
jumps to cleanup and calls put_rndis_request() -> rndis_request_put_ref() ->
netvsc_dma_unmap().  netvsc_dma_unmap() sees the dangling packet->dma_range,
reads freed slab memory for dma_unmap_single(), and calls kfree() a second
time.  Clearing packet->dma_range =3D NULL in netvsc_dma_map() on error wou=
ld
prevent this.

[ ... ]

> +static int rndis_wait_for_response(struct rndis_device *dev,
> +				   struct rndis_request *request)
> +{
> +	while (!wait_for_completion_timeout(&request->wait_event, HZ)) {
> +		if (netvsc_channel_rescinded(dev->ndev)) {
> +			netdev_err(dev->ndev,
> +				   "RNDIS request 0x%x aborted, channel rescinded\n",
> +				   request->request_msg.ndis_msg_type);
> +			return -ENODEV;
> +		}
> +	}
> +
> +	return 0;
>  }

[Severity: Medium]
Does returning -ENODEV here cause callers to unmap and free an in-flight
rndis_request before the primary ring GPADL is torn down?

rndis_filter_send_request() submits &req->request_msg via a GPA-direct
descriptor (or SWIOTLB bounce buffer in Isolation VMs).  When
rndis_wait_for_response() aborts on rescind, callers immediately call
put_rndis_request() -> rndis_request_put_ref(), which runs netvsc_dma_unmap=
()
and kfree(req) while the descriptor is still in the open outbound ring,
before netvsc_device_remove() calls vmbus_disconnect_ring() and even if ring
teardown later fails.  The same happens to the RNDIS_MSG_HALT request when
rndis_filter_halt_device() exits its drain loop on rescind.

[ ... ]

> @@ -1136,8 +1202,12 @@ static bool netvsc_device_idle(const struct netvsc=
_device *nvdev)
>  {
>  	int i;
> =20
> -	for (i =3D 0; i < nvdev->num_chn; i++) {
> +	for (i =3D 0; i < VRSS_CHANNEL_MAX; i++) {
>  		const struct netvsc_channel *nvchan =3D &nvdev->chan_table[i];
> +		struct vmbus_channel *chan =3D READ_ONCE(nvchan->channel);
> +
> +		if (!chan || READ_ONCE(chan->rescind))
> +			continue;

[Severity: Medium]
Can reading chan->rescind here cause a use-after-free in an Isolation VM?

rndis_filter_device_remove() calls rndis_filter_halt_device() ->
netvsc_device_idle() before netvsc_device_remove() clears
sc_creation_callback, and netvsc_device_idle() runs in preemptible context
without rcu_read_lock() or sc_lock.  On a non-rescind teardown or detach
path, an untrusted host can send an unsolicited subchannel offer and rescind
it while netvsc_device_idle() is preempted:

CPU0                                CPU1
netvsc_device_idle()
                                    netvsc_sc_open(new_sc)
                                      nvchan->channel =3D new_sc
                                      vmbus_open(new_sc) ...
  chan =3D READ_ONCE(nvchan->channel)
  (preempted)
                                      (open fails)
                                      nvchan->channel =3D primary_channel
                                    vmbus_onoffer_rescind(new_sc)
                                      hv_process_channel_removal(new_sc)
                                        ... -> kfree_rcu(new_sc, rcu)
                                    (RCU grace period elapses)
  READ_ONCE(chan->rescind)  <-- use-after-free

Holding rcu_read_lock() across the channel load and rescind check (or
clearing sc_creation_callback before rndis_filter_halt_device()) would close
this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125904.9511=
8-1-ernis@linux.microsoft.com?part=3D9
