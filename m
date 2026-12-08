Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709939;
	b=jZB9eBje7r0vHwxXBNSJ2cr/7PLk6rJ7oGB9V8yKTFY2N6c9StYL5uteGiv6sq7JYiyT
	 GRzUqjlmlQnu6wU6hfPdF5F6Wa7/lsVI0msohDyd9+Ov6YP+Sd4QkL8T1eXwsdS9M4tG5
	 WKCpGGxFjHqXlbW5TL/Nfvt9nMtXzsSjnul2Ao7vdZ0HH0hs7IJS3a9AKEzLFkqEfLYSJ
	 2rKPXmH/nvNTzDWh5LgfniD3aYwuZA0RSDzhHNNuoExV/OqKnm0Wx7Z7e96i9SPCFnt7b
	 rRDw/mGmbycPylfV/rhKwP4tGtffxOBBzLou10GAXxGbqCzq6gasZvZ3NRGBrdTiMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XjOQ0Vs12qgZfpAsl63FGTPfcUxsWoMK+ISg3/eS/kk=;
	b=3nGZNfh06U5nfNlDSwRFmKEztWKsd//CbwlGFnkbSxnXqcsObhBwR4avDmtoygcrWIL6
	 r8KhSyfvL9Zd4qBeZecXQUsLguhvKEw4jncvnTOqC57qA7cJAqFpsZuGahG4WejTBpdqe
	 NuxBJWgsfnMAR5WfhosrkHWSvEXMBM3hIrDwU58hVMuitowqYkfv6vmNyCRBhahvs0Off
	 h4xKxY0O1ld7VYUBSJKbb/bOeNcaxcKo3NhGjp5qSJYFSQZO/Xq7W5vq6u6HA6DOjM3iU
	 tDBT7t6DpW+6FC31MmhunWrgH0V16zEfzOrPwzQjWWHmPm0TOTSjMuk6vKesh3ZL3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5BEVQY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABC7606A330
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5BEVQY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8D81F0092B;
	Tue,  8 Dec 2026 06:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709939;
	bh=XjOQ0Vs12qgZfpAsl63FGTPfcUxsWoMK+ISg3/eS/kk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h5BEVQY13ZekoLGF+sa5xwgNQGKtRmyA0zb6EhbZwaPXEoIX8nlgKE/51zG1oMGvz
	 X/R5ebchrYDfpyyOvkCPx0Gnw9OOpt9edffL/Sc/xkO6z5nAOqdt5zaH6bwlJyvwp3
	 g3l/hXSGH5hyUA/X1SfLZJkt8zdAt6m/1deZgFyp0pySgs1i2Re0WocwyH8zfYlRxh
	 sW04AZGO1qFhI5kU54TDVIagX0HbfP4lAVOHfx05adGy5clf28cHjmI7BTshtH64f/
	 r7wduuOoa9kLCLV5iOebGwR2Bzxbp+AXxS15lkU8A30bqXRQ6yZ1aq0LbmjEs5fA2I
	 YiZeIWyONxLKw==
Message-ID: <sashiko-outbox-255855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] net: hv_netvsc: do not wait forever for the host on
 a rescinded channel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-10-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-10-ernis@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:05:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: hv_netvsc: rndis_set_subchannel() abort races with
  netvsc_sc_open()
- [High] net: hv_netvsc: uncancelled mcast_work UAF in
  rndis_set_multicast()
- [Medium] net: hv_netvsc: DMA mapping leak when
  rndis_wait_for_response() aborts
- [Medium] net: hv_netvsc: TX SKB and DMA leak when
  rndis_filter_halt_device() aborts
--

commit eb71a5bcc059ebc42db6202d2cebf9f1d2e1b6f3
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: do not wait forever for the host on a rescinded channel

This commit converts unbounded waits for RNDIS responses, subchannel
setup, and halt draining to poll every second and abort when the primary
VMBus channel is rescinded.  It also reference-counts rndis_request and
disables transmit before tearing down the RNDIS device in netvsc_remove().

> diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_=
drv.c
> index 3db5703d1d850..7dffa684ff4ae 100644
> --- a/drivers/net/hyperv/netvsc_drv.c
> +++ b/drivers/net/hyperv/netvsc_drv.c
> @@ -2683,8 +2683,16 @@ static void netvsc_remove(struct hv_device *dev)
>  	if (vf_netdev)
>  		netvsc_unregister_vf(vf_netdev);
> =20
> -	if (nvdev)
> +	if (nvdev) {
> +		/*
> +		 * Stop the tx path before tearing down the rndis device, so
> +		 * no new packets are queued to a possibly already-rescinded
> +		 * VMBus channel while rndis_filter_device_remove() is
> +		 * draining outstanding completions.
> +		 */
> +		netvsc_tx_disable(nvdev, net);
>  		rndis_filter_device_remove(dev, nvdev);
> +	}
> =20
>  	unregister_netdevice(net);

[Severity: High]
Can netvsc_remove() free rdev and net while rndis_set_multicast() is still
sleeping in rndis_wait_for_response()?

rndis_set_multicast() runs on system_wq without RTNL or a net_device
reference.  The only cancel_work_sync(&dev->mcast_work) is in
rndis_filter_close_device(), which netvsc_close() skips during
unregister_netdevice() because netvsc_device_remove() already cleared
ndev_ctx->nvdev.

With rndis_filter_halt_device() now exiting immediately on rescind instead
of waiting for mcast_work's send to drain, teardown completes while
rndis_set_multicast() is still in its 1-second poll:

CPU0 (netvsc_remove)              CPU1 (system_wq)
                                  rndis_set_multicast()
                                    rndis_filter_set_packet_filter()
                                      rndis_wait_for_response()
                                        wait_for_completion_timeout(..., HZ)
rtnl_lock()
rndis_filter_device_remove()
  rndis_filter_halt_device()
    breaks out on rescind
  netvsc_device_remove()
    ndev_ctx->nvdev =3D NULL
    free_netvsc_device_rcu(nvdev)
      kfree(rdev)
unregister_netdevice(net)
  netvsc_close() /* !nvdev, skips cancel_work_sync */
free_netdev(net)
                                        /* timeout expires */
                                        netvsc_channel_rescinded(dev->ndev)
                                          <-- use-after-free
                                      put_rndis_request(dev, request)
                                        <-- use-after-free

Cancelling rdev->mcast_work before freeing rdev and net, while preventing
netvsc_set_rx_mode() from re-queueing it, would avoid this use-after-free.

> diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis=
_filter.c
> index d4e0bc5b94fec..a99d4caa2b2bf 100644
> --- a/drivers/net/hyperv/rndis_filter.c
> +++ b/drivers/net/hyperv/rndis_filter.c

[ ... ]

> @@ -115,6 +118,12 @@ static struct rndis_request *get_rndis_request(struc=
t rndis_device *dev,
>  	return request;
>  }
> =20
> +static void rndis_request_put_ref(struct rndis_request *req)
> +{
> +	if (refcount_dec_and_test(&req->refs))
> +		kfree(req);
> +}
> +
>  static void put_rndis_request(struct rndis_device *dev,
>  			    struct rndis_request *req)
>  {
> @@ -124,7 +133,40 @@ static void put_rndis_request(struct rndis_device *d=
ev,
>  	list_del(&req->list_ent);
>  	spin_unlock_irqrestore(&dev->request_lock, flags);
> =20
> -	kfree(req);
> +	rndis_request_put_ref(req);
> +}
> +
> +/*
> + * Has the primary vmbus channel been rescinded, e.g. because the vNIC is
> + * being hot-removed?  Once it is, the host stops processing the ring bu=
ffer,
> + * so every unbounded wait on host activity in this file has to give up.
> + */
> +static bool netvsc_channel_rescinded(struct net_device *ndev)
> +{
> +	struct net_device_context *ndev_ctx =3D netdev_priv(ndev);
> +
> +	return ndev_ctx->device_ctx->channel->rescind;
> +}
> +
> +/*
> + * Wait for the host to respond to an RNDIS request.  Several callers ho=
ld
> + * RTNL across this wait, and blocking forever there deadlocks the resci=
nd
> + * handler, which needs RTNL too.  Setting of chan->rescind does not wak=
e the
> + * completion, so poll it.  Returns -ENODEV once the channel is gone.
> + */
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
Does aborting in rndis_wait_for_response() leak request->pkt.dma_range and
its DMA mapping in isolated VMs?

When hv_is_isolation_supported() is true, rndis_filter_send_request() ->
netvsc_send_pkt() allocates packet->dma_range and maps &req->request_msg
via dma_map_single().  Because skb is NULL, netvsc_send_tx_complete() skips
unmapping, leaving rndis_filter_receive_response() as the only unmap site.

When rndis_wait_for_response() returns -ENODEV on rescind, callers call
put_rndis_request() -> rndis_request_put_ref() -> kfree(req) while the
request buffer is still DMA-mapped, permanently leaking packet->dma_range
and its SWIOTLB slot.  Unmapping on final request release (and clearing
packet->dma_range to NULL in netvsc_dma_unmap() so it is idempotent) would
fix this.

[ ... ]

> @@ -1176,8 +1236,21 @@ static void rndis_filter_halt_device(struct netvsc=
_device *nvdev,
>  	/* Force flag to be ordered before waiting */
>  	wmb();
> =20
> -	/* Wait for all send completions */
> -	wait_event(nvdev->wait_drain, netvsc_device_idle(nvdev));
> +	/*
> +	 * Wait for all send/recv completions to drain.  A rescinded channel
> +	 * never delivers them, and this is the wait that keeps the guest from
> +	 * sending CHANNELMSG_RELID_RELEASED.  It is on a waitqueue rather than
> +	 * a completion, so it cannot use rndis_wait_for_response().
> +	 */
> +	while (true) {
> +		wait_event_timeout(nvdev->wait_drain,
> +				   netvsc_device_idle(nvdev) ||
> +				   netvsc_channel_rescinded(dev->ndev),
> +				   HZ);
> +		if (netvsc_device_idle(nvdev) ||
> +		    netvsc_channel_rescinded(dev->ndev))
> +			break;
> +	}
> =20
>  	if (request)
>  		put_rndis_request(dev, request);

[Severity: Medium]
When rndis_filter_halt_device() exits the wait_drain loop on rescind, are
uncompleted TX sk_buffs and their DMA mappings leaked?

If netvsc_channel_rescinded() is true while nvchan->queue_sends > 0,
netvsc_device_remove() proceeds to vmbus_close() -> vmbus_free_requestor(),
which frees rqstor->req_arr without walking active slots to unmap dma_range
or free the pending sk_buff pointers.  Any batched packet stashed in
nvchan->msd.skb is also left unfreed by __free_netvsc_device().

Every leaked TX sk_buff permanently pins its socket write-buffer references
(sk_wmem_alloc) and, in isolated VMs, its SWIOTLB mappings.

[ ... ]

> @@ -1306,7 +1379,18 @@ int rndis_set_subchannel(struct net_device *ndev,
>  		return ret;
>  	}
> =20
> -	wait_for_completion(&nvdev->channel_init_wait);
> +	/*
> +	 * A rescinded channel never completes this, and this function is
> +	 * called with RTNL held, which would block the rescind handler in
> +	 * netvsc_remove() forever.  Bail out once the channel is gone.
> +	 */
> +	while (!wait_for_completion_timeout(&nvdev->channel_init_wait, HZ)) {
> +		if (netvsc_channel_rescinded(ndev)) {
> +			netdev_err(ndev, "sub channel allocate aborted, channel rescinded\n");
> +			return -ENODEV;
> +		}
> +	}
> +
>  	if (init_packet->msg.v5_msg.subchn_comp.status !=3D NVSP_STAT_SUCCESS) {
>  		netdev_err(ndev, "sub channel request failed\n");
>  		return -EIO;
> @@ -1320,9 +1404,23 @@ int rndis_set_subchannel(struct net_device *ndev,
>  	nvdev->num_chn =3D 1 +
>  		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
> =20
> -	/* wait for all sub channels to open */
> -	wait_event(nvdev->subchan_open,
> -		   atomic_read(&nvdev->open_chn) =3D=3D nvdev->num_chn);
> +	/*
> +	 * Wait for all sub channels to open.  If the device is rescinded while
> +	 * they are being offered, netvsc_sc_open() is not called for the
> +	 * remaining ones and open_chn never reaches num_chn.
> +	 */
> +	while (atomic_read(&nvdev->open_chn) !=3D nvdev->num_chn &&
> +	       !netvsc_channel_rescinded(ndev)) {
> +		wait_event_timeout(nvdev->subchan_open,
> +				   atomic_read(&nvdev->open_chn) =3D=3D nvdev->num_chn ||
> +				   netvsc_channel_rescinded(ndev),
> +				   HZ);
> +	}
> +
> +	if (netvsc_channel_rescinded(ndev)) {
> +		netdev_err(ndev, "sub channel open aborted, channel rescinded\n");
> +		return -ENODEV;
> +	}

[Severity: High]
Is returning -ENODEV from rndis_set_subchannel() on rescind safe against
concurrent netvsc_sc_open() callbacks?

vmbus_add_channel_work() runs netvsc_sc_open() asynchronously on
vmbus_connection.handle_sub_chan_wq without RTNL, an RCU read lock, or a
device reference.  Returning -ENODEV early lets netvsc_subchan_work() drop
RTNL while netvsc_sc_open() is still queued or sleeping in vmbus_open().

Because vmbus_close() does not flush handle_sub_chan_wq and
vmbus_disconnect_ring() skips waiting if a subchannel is not yet marked
rescinded, netvsc_remove() can free nvdev and ndev underneath it:

CPU0 (netvsc_subchan_work/remove) CPU1 (handle_sub_chan_wq)
                                  vmbus_add_channel_work()
                                    netvsc_sc_open()
rndis_set_subchannel()
  returns -ENODEV on rescind
netvsc_subchan_work()
  netvsc_napi_disable / del
  nvdev->num_napi =3D 1
  rtnl_unlock()
netvsc_remove()
  vmbus_close()
  free_netvsc_device_rcu(nvdev)
  hv_set_drvdata(dev, NULL)
  free_netdev(net)
                                      napi_enable(&nvchan->napi)
                                        <-- use-after-free
                                      atomic_inc(&nvscdev->open_chn)
                                        <-- use-after-free

Even before netvsc_remove() runs, netvsc_subchan_work() can race with
netvsc_sc_open() between napi_enable(&nvchan->napi) and
atomic_set(&nvchan->napi_enabled, 1), deleting an enabled NAPI or leaving
a deleted NAPI enabled after num_napi is reset to 1.  In netvsc_attach(),
a -ENODEV return from rndis_set_subchannel() also falls back to one queue
without tearing down subchannel NAPIs or failing attach.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D9
