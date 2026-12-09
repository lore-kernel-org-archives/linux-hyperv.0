Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784705;
	b=foAQQvPlqCi3dgpGoAXlENYpLEJXB7rk4N8pOLERfyhfKeXB9UnCPfOfwTWz+/PSSuIr
	 Dp+bpA91sCOU9qkyV1GSSQUjq3JPdl/Lj44bx/226bT8J5/pd/5+QMOKzvXTh6lxQd7++
	 7FrAR9BRJvBozGXj0UXzWEdtZPtoW0tgn61bx+5TPmOk4kJHkxZ3JrTtE98c1PByRFCPd
	 qaN6kawqMqfBVRU1MiaGyoQLf5vDStNzxNRzaUjgUuVuaoH418ardcW3sr38PpWREfLxr
	 unqgloqVmVYjV24ZKOC35xwjsZ8QoOXXzixLsDK2J049ILP1trnWAZ7m7POv+ZbKXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784705;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cj9NZrVdQFk3zFZA8JYoNoxRc7YpUJasdj/iNZq8hUo=;
	b=Ngj3vbWljfXnv6UI6MZ5xgiq48eY2GGJXNtgV24XyhmbCuqJxZsEVs7cCGMtOSeXtaxj
	 +K5XjaWbatD5yHxW3SsWjum/fdieFKY+KymMPe3mUW7P/xEHquPjJotzjqdH6OcUlXHly
	 SNWrWYIEQoQ66goKo9rhdPK5tZEVRLgFi3cZr1C9lPbGC7Ik7bY6PPxLYapsuokIHFfNF
	 2EvI16h48fZCmyo0wQR1N1ol77ZaJz64qghQxR44ysFhvEEogF2J5i2trWQiftEfAV+g2
	 7lDQUkjQ/ASb7a+DOVtEC3a/jdIIJciDw2JoKZkYtdGG9HfOifbYVB+AoqFq5B/q3qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMYSiK7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCFE606A333;
	Wed,  9 Dec 2026 02:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMYSiK7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03471F00A11;
	Wed,  9 Dec 2026 02:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784705;
	bh=cj9NZrVdQFk3zFZA8JYoNoxRc7YpUJasdj/iNZq8hUo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TMYSiK7KxUIX2PcJKRLHgVcOUXjp6duS1xZ0njK6c6PAY/gVl57wZNziBf5gr/iWs
	 N9StaZQ5G0ZzXWkA/u0DF4ycqL6TgMMlSzmEdjXUm9zaJMju7Q/n9EmoZjxQWy4qzp
	 iosKljtQcG4sgye1viIDh6r2JbJqj3zoI7OQN7RnwpcgQPaOAbdRR8o2ywdu+av3LR
	 v6kPCuePXOoYSyy8y8KhZVXFm34rFn8g5nvQ6GonAg8VQBS84FoYQBjU8QyEgzYFS5
	 1dDJvR4jWC3jskvhTga+8HhbBe+5OeBIAauzzA4hluScuUnDoyH/Y14C3AeuLNhH9N
	 hYLorMPmmutFQ==
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in
 mana_select_queue()
From: netdev-bot+sashiko@kernel.org
To: jmaxwell37@gmail.com
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com,
 longli@microsoft.com, gargaditya@linux.microsoft.com,
 hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stephen@networkplumber.org
Date: Wed, 09 Dec 2026 02:51:43 +0000
Message-ID: <179678470348.3148.12969625267797208673@kernel.org>
In-Reply-To: <20261208024238.1413089-1-jmaxwell37@gmail.com>
References: <20261208024238.1413089-1-jmaxwell37@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: mana: missing zero check on num_txq in mana_select_queue()

--

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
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

[Severity: High]
Can num_txq be zero here? remove_queue_kobjects() sets
dev->real_num_tx_queues to 0 during unregister_netdevice_many_notify(),
before the synchronize_net() that follows it. netdev_core_pick_tx()
only skips ndo_select_queue when real_num_tx_queues == 1, so a value
of 0 still reaches mana_select_queue().

There seem to be at least two ways to get here in that window.

On Azure, netvsc_select_queue() calls the VF's ndo_select_queue under
rcu_read_lock() whenever vf_netdev is non-NULL.
netvsc_unregister_vf() clears vf_netdev with RCU_INIT_POINTER() and
does not wait for a grace period. A transmit on the synthetic device
can therefore race with removal of the MANA VF. net_failover has the
same shape.

Separately, packet_snd() and tpacket_snd() hold a dev_hold()
reference across sleeping allocations and then reach
__dev_queue_xmit(), which picks the tx queue before it checks IFF_UP.

With num_txq == 0 the early return is skipped and the fallback arm
produces a non-negative txq. txq >= num_txq is then always true, so
txq %= num_txq divides by zero and oopses.

Before this patch there was no division here, and
netdev_cap_txqueue() quietly capped the bogus index. That makes this
a regression introduced by the wrap.

Would changing the early return to num_txq <= 1 be enough, or would
you rather guard the modulo itself?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208024238.1413089-1-jmaxwell37%40gmail.com
