Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081626;
	b=yEfa6pZsbntPMMsyIPcB1c2bK5p64CsKgwhm5oTfF4GHQURAQOiOcCO2abn+mEzhyJvj
	 RybobPemTd56izy8SE6hZ4kLrj3o10r3/aonmZfop68hRm9RYm8Q6Dkkd+hdjJg6LcC9e
	 UH79yx1WJyDrp9kpS3nPNpJc2d9rVbWjtLTVibwbu5OfOpf5LvwVFmjdT1NumHL8A++DE
	 0GO7dRl0jSIgslhrCwOMQJ41pqJde4s5CkbmTbDO5stBoKI+xhuEJ8LqrT9cnWYn6rO+V
	 cIi49V1wy9rzgRTTAVAkjoOhdAOpAT1mKwa5ATJz//ADcAdD9gIe+w93qtWjl+egxWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081626;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Sn9EF2GCd2/li2C5oryGE58DwUwtzBu/mvB/SrU6YFU=;
	b=JT+W7kT9gNpfc+kkW/w1fhxKSmThOpz5NVh4BJZjf54luykttVwZvVcy0stS/w27DQUD
	 M9XcfKsGAkZMjQnEqja88NQfjY6qDpAM4vXoBnyMgaNZZkPUSwuZaXOh+teDCWP4DZS+J
	 jnAuVKsSAnxJhzs8sWIcKNuuMnXj5YzbbMpBAQrg+mD7PTjb+SZiiSgS9SGy76nRX2tkk
	 RLbrKA7jQbAMBt6rt42IREJCkdw3L7Yd5b3Ao1qFoCZoAWa5ea5IccnFerOKapzt/pl3/
	 m4t50IqB/gdpNPM5XTIyOLSuV7+r932Kwf/HpJUcCS9AGfkI+YVeE3puvfdOeaL/m6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XW0nG/QH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1523A606A31D;
	Sat, 12 Dec 2026 13:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW0nG/QH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8918D1F01564;
	Sat, 12 Dec 2026 13:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081625;
	bh=Sn9EF2GCd2/li2C5oryGE58DwUwtzBu/mvB/SrU6YFU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XW0nG/QH3AjPKvlx6illfw4dGA9kOp1JnBUjsIPOA8kWP0s+ZSF4vbcqW1XVJyS8z
	 Z/Vbs/Tou3j1qOcNsMy7zP6kJGnb059QPIzgz4HyDpEsVc+B2CebQ8a2AagtAYbTRg
	 bkf8vHR+jFROU5dkTiUxPE3xjMWdsDg4Wr8CmxNl+JVPSwWxiE4CjQU/me7JzPZNML
	 utiN674fydcCtVS9d7Kxo/8ZFVh9bNyoCAQ85xWUQZnhTS7MMcjXUm+m8ASZg9FLwz
	 WU5tIx1UUQt2Y3K1sjikv/oOSWcmMQFziKn/koJUViywqn/jm2j5jUk4QCAAQRRKrO
	 DhIQ2Lc0P+91Q==
Subject:
 Re: [PATCH net] hv_netvsc: fix dma_range use-after-free and SWIOTLB leak
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Sat, 12 Dec 2026 13:20:24 +0000
Message-ID: <179708162402.3148.11220909681408291923@kernel.org>
In-Reply-To: <20261208130836.3872274-1-pointerliu@126.com>
References: <20261208130836.3872274-1-pointerliu@126.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not close the duplicate-completion use-after-free
  that its commit message describes.
- [Medium] The patch does not make an "early" completion safe, which the
  commit message lists as a trigger.

--

hv_netvsc: fix dma_range use-after-free and SWIOTLB leak

This patch changes netvsc_dma_map() to build the dma_range array in a
local variable. On dma_mapping_error() it unwinds the entries that were
already mapped, and it only publishes packet->dma_range once every entry
is mapped. It also changes netvsc_dma_unmap() to claim and clear
packet->dma_range with xchg(), so that a duplicate or early RNDIS
completion will not unmap and free the array twice.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index fc6548b16c91e..f90845472cd0d 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -1007,20 +1007,22 @@ static void netvsc_copy_to_send_buf(struct netvsc_device *net_device,
>  void netvsc_dma_unmap(struct hv_device *hv_dev,
>  		      struct hv_netvsc_packet *packet)
>  {
> +	struct hv_dma_range *dma_range;
>  	int i;
>  
>  	if (!hv_is_isolation_supported())
>  		return;
>  
> -	if (!packet->dma_range)
> +	dma_range = xchg(&packet->dma_range, NULL);
> +	if (!dma_range)
>  		return;

[Severity: High]
Does this close the duplicate completion use-after-free that the commit
message describes? The xchg() protects the dma_range pointer. It only
does so while the struct rndis_request that embeds the hv_netvsc_packet
is still allocated.

rndis_filter_receive_response() looks up the request under
dev->request_lock. It then drops the lock without unlinking or claiming
the request:

drivers/net/hyperv/rndis_filter.c:rndis_filter_receive_response() {
    ...
	spin_lock_irqsave(&dev->request_lock, flags);
	list_for_each_entry(request, &dev->req_list, list_ent) {
		...
		if (request->request_msg.msg.init_req.req_id == *req_id) {
			found = true;
			break;
		}
	}
	spin_unlock_irqrestore(&dev->request_lock, flags);

	if (found) {
		...
			memcpy(&request->response_msg, resp, ...);
		...
		netvsc_dma_unmap(((struct net_device_context *)
			netdev_priv(ndev))->device_ctx, &request->pkt);
		complete(&request->wait_event);
    ...
}

After the first completion, the waiter wakes up and calls
put_rndis_request(), which does list_del() and then kfree(req). Examples
of such waiters are __rndis_filter_set_packet_filter() and
rndis_filter_query_device().

If the host sends two responses with the same req_id, can the following
happen?

NAPI (CPU0)                          waiter (CPU1)
rndis_filter_receive_response()
  complete(&request->wait_event)
                                     wait_for_completion() returns
rndis_filter_receive_response()
  finds request under request_lock
  spin_unlock_irqrestore()
                                     put_rndis_request()
                                       list_del(&req->list_ent)
                                       kfree(req)
  memcpy(&request->response_msg, ...)
  netvsc_dma_unmap(..., &request->pkt)
    xchg(&packet->dma_range, NULL)
  complete(&request->wait_event)

If so, the memcpy() writes host data into the freed object, and the
xchg() both reads and writes freed memory. If the slab object has been
reused, the xchg() could return a garbage pointer that is then passed to
dma_unmap_single() and kfree(). The last complete() would also run on a
freed completion.

The commit message names the root cause: rndis_filter_receive_response()
does not unlink the request. That code is unchanged by this patch.

Could the request be claimed inside the request_lock critical section
instead, for example with list_del_init() or a completed flag checked
under the lock? A duplicate response would then never find it, and the
xchg() would no longer be needed.

[ ... ]

> @@ -1065,18 +1067,25 @@ static int netvsc_dma_map(struct hv_device *hv_dev,
>  		dma = dma_map_single(&hv_dev->device, src, len,
>  				     DMA_TO_DEVICE);
>  		if (dma_mapping_error(&hv_dev->device, dma)) {
> -			kfree(packet->dma_range);
> +			while (--i >= 0)
> +				dma_unmap_single(&hv_dev->device,
> +						 dma_range[i].dma,
> +						 dma_range[i].mapping_size,
> +						 DMA_TO_DEVICE);
> +			kfree(dma_range);
>  			return -ENOMEM;
>  		}
>  
>  		/* pb[].offset and pb[].len are not changed during dma mapping
>  		 * and so not reassign.
>  		 */
> -		packet->dma_range[i].dma = dma;
> -		packet->dma_range[i].mapping_size = len;
> +		dma_range[i].dma = dma;
> +		dma_range[i].mapping_size = len;
>  		pb[i].pfn = dma >> HV_HYP_PAGE_SHIFT;
>  	}
>  
> +	packet->dma_range = dma_range;
> +
>  	return 0;
>  }

[Severity: Medium]
Is an early completion safe with this ordering? For RNDIS control
requests, get_rndis_request() adds the request to dev->req_list before
rndis_filter_send_request()->netvsc_send()->netvsc_send_pkt() maps it.
The NAPI response path can therefore find the request at any point
while it is being mapped.

netvsc_send_pkt() clears the field with a plain store:

	packet->dma_range = NULL;
	if (packet->page_buf_cnt) {
		...
		ret = netvsc_dma_map(ndev_ctx->device_ctx, packet, pb);
		...
		ret = vmbus_sendpacket_mpb_desc(out_channel, ...);

netvsc_dma_map() now publishes the array with another plain store at
the end. Meanwhile netvsc_dma_unmap() uses xchg() from NAPI on another
CPU.

Suppose a response for the predictable req_id arrives before the
publish. The xchg() returns NULL, the unmap is skipped, and complete()
is called. The sender then publishes dma_range and wait_for_completion()
returns immediately. put_rndis_request() then frees the request while
pkt.dma_range is still set.

netvsc_send_tx_complete() only calls netvsc_dma_unmap() when skb is
non-NULL, so nothing else unmaps control packets. Does this leak the
SWIOTLB slots and the hv_dma_range array?

Now suppose the response arrives after the publish but before
vmbus_sendpacket_mpb_desc(). NAPI unmaps and releases the bounce-buffer
slots, and the sender then gives the host PFNs for slots that are
already freed. Can another mapping reuse those slots at that point?

Separately, one side accesses the field with xchg() and the other side
uses plain stores, with no WRITE_ONCE() or smp_store_release(). Would
KCSAN report this? Is anything stopping the compiler from reordering the
dma_range[i] stores past the publish?

Would it help to keep the request unreachable by the response path until
it has been mapped and sent? Serializing the publish against the lookup
under request_lock should also close this window.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208130836.3872274-1-pointerliu%40126.com
