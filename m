Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742779;
	b=lQZWaT4wGwyAPo0kc21lw+MgN/pVdyDjZ3KDIFqoFA5m8DQMVqUljdXvUGpnL8rmLPTL
	 JmOT6w710zRsLcgjxi8xTqjP1cq2vEd9bn0ZeK4qFxFalPnMSkPr9UD1a5HwNF+cpUbZg
	 WmwJ+Q4PJcoCLWzMjisxbzbu921MRKVH2RghfsVYA+ZXFLfV3rAgl50uOGXh2UDF2gfca
	 1WN4fWAW1fdWqGfrqH+vf+SsO6NhNk82mnjaUyFKJ4QFRz+q+Zl3RJcg1aWEprk4kOqBF
	 14oc+OE44yQHv+5navzKXV+W0aOTD8Nv229iY9w8Y5TeO6jvjkfKtaRO+5d9qN86+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742779;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i7PIzM24l14WyZHqW6sT+K1FKiozDgXbfKz+ghzDWm0=;
	b=cQOTSEhsP5Zr1pVKRCp3yjsjKVb11/nF1vj4R7vRuUGMrLjbuXG3UM1bgg8VqCFb/Gmd
	 QaeV6B2OGdJGVz/7FFKdIwnJ+xXxlJVmL+Igq1UF54tJS/CQ3krfSGXzlERbJwst/ufot
	 iiLqmvvfFRIRfiaF+x5av9qr8O4ZsVDN7eno7LwDvd1HJX0shcHjL6kfPpFMZBfhLYAlV
	 Vn/ZvOdAg9d9YUnU3ibKG0hn3qn7B5VItdB6OSnDI/dNu/pxDPZho9LmiClOyNUKTGV1f
	 5ZOWAgIRbCfD/bPLziWayFVNfDDpCEvQ2hIeQXmdd34ja8CTvC+vH+OlKCOSAqTRL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8q7z00o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05DD606A31D;
	Tue,  8 Dec 2026 15:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8q7z00o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756341F00A06;
	Tue,  8 Dec 2026 15:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742778;
	bh=i7PIzM24l14WyZHqW6sT+K1FKiozDgXbfKz+ghzDWm0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g8q7z00oy0xCnTbcTG/xwakx7wD2URTkIbge3a5f0LJyKXMJgoanjuvbC+j6/95Hh
	 EvuCmZkiVfBE9WfItvGpXtOtnYBGIaDDb5nNk1eVcBDZEm1ypK4v9M0vX7KgQ1iFz/
	 /K+r5u2SIIURkiGsTYPdon/lorV170JVsHkeL41mFP0Feny8f9r078pB7MMZC1A2dm
	 JZRyYii6Vk9YMDiJ+U309NtRHSScsu+BJ6DPLeuw8dOMQKF4/eqIxxQ2LFJ1WYpFY/
	 JNpFntJqObH5xKC/bPUXcKSqixiiAQWARZNk8znd3e21j1JpCLHAA1zHKAR6joBnUd
	 5BfXc/h6+aY9A==
Date: Tue, 8 Dec 2026 10:12:54 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Jon Maxwell <jmaxwell37@gmail.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
	dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com,
	longli@microsoft.com, gargaditya@linux.microsoft.com,
	hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stephen@networkplumber.org
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in
 mana_select_queue()
Message-ID: <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
References: <20261208024238.1413089-1-jmaxwell37@gmail.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208024238.1413089-1-jmaxwell37@gmail.com>

On Tue, Dec 08, 2026 at 01:42:38PM +1100, Jon Maxwell wrote:
> mana_select_queue() falls back to the RX queue recorded in the skb when
> the socket-cached TX queue is unusable:
> 
> 	txq = sk_tx_queue_get(skb->sk);
> 
> 	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
> 		if (skb_rx_queue_recorded(skb))
> 			txq = skb_get_rx_queue(skb);
> 		else
> 			txq = mana_get_tx_queue(ndev, skb, txq);
> 	}
> 
> 	return txq;
> 
> The bounds check only decides whether the socket-cached value has to be
> recomputed; it does not validate the value that is returned.  The
> recorded RX queue belongs to whichever device the skb was received on,
> so when a packet is forwarded from an interface with more queues than
> the MANA port has, an out of range index is returned and
> netdev_core_pick_tx() complains:
> 
>   enPX selects TX queue 43, but real number of TX queues is 32
>   enPX selects TX queue 42, but real number of TX queues is 32
>   enPX selects TX queue 33, but real number of TX queues is 32
> 
> netdev_cap_txqueue() then forces every one of those packets onto TX
> queue 0, so besides the log spam all affected flows collapse onto a
> single queue.
> 
> This is easy to hit when traffic is forwarded out of a MANA port.
> Other devices may size their queues differently and end up with more
> TX queues than the MANA port has, so the index recorded on receive is
> out of range by the time it reaches the MANA transmit path.
> 
> Wrap the queue into range, the same thing the generic path does in
> skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.
> 
> Clamp after the whole block rather than only in the recorded-queue arm,
> in case mana_get_tx_queue() returns a txq greater than num_txq.
> 
> Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
> Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>

This looks good to me, but it really should Cc: stable and target the net tree,
with that addressed:

Reviewed-by: Hamza Mahfooz <hamza@kernel.org>

> ---
> v2:
> - Make comment accurate for current kernel revision
> - Snapshot real_num_tx_queues into a local, so the bounds check
>   and the wrap can't see different values if ethtool changes the
>   queue count underneath us
> - Wrap after the whole block rather than in the recorded-queue
>   arm, so the mana_get_tx_queue() path is covered too
> ---
>  drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a..937a2d356a66 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> @@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *ndev, struct sk_buff *skb,
>  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *skb,
>  			     struct net_device *sb_dev)
>  {
> +	int num_txq = READ_ONCE(ndev->real_num_tx_queues);
>  	int txq;
>  
> -	if (ndev->real_num_tx_queues == 1)
> +	if (num_txq == 1)
>  		return 0;
>  
>  	txq = sk_tx_queue_get(skb->sk);
>  
> -	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
> +	if (txq < 0 || skb->ooo_okay || txq >= num_txq) {
>  		if (skb_rx_queue_recorded(skb))
>  			txq = skb_get_rx_queue(skb);
>  		else
>  			txq = mana_get_tx_queue(ndev, skb, txq);
>  	}
>  
> +	/* The queue was recorded by another device, which may
> +	 * have many more queues than this port, so wrap it
> +	 * into range like skb_tx_hash() does. Also take ethtool
> +	 * txq changes into account.
> +	 */
> +	if (unlikely(txq >= num_txq))
> +		txq %= num_txq;
> +
>  	return txq;
>  }
>  
> -- 
> 2.56.1
