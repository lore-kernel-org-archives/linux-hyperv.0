Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030779;
	b=LJCKB9CmUUHOs7Z4GeMCXyq23AQzW4jYt5AH8nHB2vb+MGbQr9PBZkIf3AaLs6/X+iG6
	 102ePP2YK7AhU0qDn7qiyZbyO7PfIwEgV49LmeVsmVBVGkev8L6k6Plfweh7o2SStW9cq
	 0Mz88LXf2rX4kI+NDzmOS09IYYLb52QzR7JjrFXMLPKT2yQrto3MFq2AT6uwXy89Lmw2N
	 ic+q87DYN0vAVurBSTcsIUgna76wWD/g4I+61CJOlICaOD3MxXOzphWdyokCShT1+fs0V
	 8kEm7C3Bp09gfdUqeDSkXexRJ4Z0kqraCnRBhAmU+dqwSPF3ujqXKjD28eP+quP//BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gz8SW7Ip/8lzRujIwxLK7pHsRT/1XEKZipOjWXaymY0=;
	b=CuyXFAHuXJ4eogzWKlH7N5DUHLpbJOuMz5Nad20a53pQOA8BftljwKQi5pHawQpTgq9O
	 9S7fJdhM5bKksvpROPTTVHWMg5Z6FWTpbdcdd1ouyIHQixFxE4WVzFfEUY3aoCN7IC0N8
	 PnAnCJhNshG+2u9EWfy2FzeaDu5GDo45OJNwgMSxZxOi3QeFN71cIBiZFkIVYB4yLzA22
	 RBniJuc8FH0aM2StfA3xPToXkoICsUxMvlwxfIL0CAJPGDOIjk+5Dx0hBVCctLkpXDNWL
	 ye5ETr0SSnfKGxsB91+ouHGGBKhzokaj49TMAcS8RYEkMmEVfjkjoA8v3KGJB8hRvXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajMXoYVF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C22E606A698
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 12:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajMXoYVF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3446E1F008B0;
	Wed, 23 Dec 2026 12:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030779;
	bh=gz8SW7Ip/8lzRujIwxLK7pHsRT/1XEKZipOjWXaymY0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ajMXoYVFClCsq9mACJhOOBayFxmGe6NC83og4cEDj+dDs5O1Jz8raDTEV0q3Y7/Hf
	 VOxwDIOsaZMtTsB9WHbozdkYuvfJAyTY10ZklSQDIWMzeyBzoKpv07cNCdKUdF8J2f
	 JgAN1i+AhqxzvyaSPaPXT6Mg6cQAV9A9NCSZ7Yju+jBdjRYgYhPg3pYerlpbqVJU0e
	 FhXDE9VYn9wpFw2WF3XAJH6ikWGN5qnzQ0wEE6dC9I5CAJ+QcGEXC8DIEixjcHkM5o
	 u2PK8V6GlVH4fhWUk2cmlHyvP9nPDBML75N4iVjFa9pT4Xxv2I7jX6D9BKqNzTFWTQ
	 LZjPchIOOfDzQ==
Message-ID: <sashiko-outbox-286188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] net: hv_netvsc: give up sub channel setup when
 no sub channel opened
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261222125904.95118-7-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-7-ernis@linux.microsoft.com>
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
Date: Wed, 23 Dec 2026 12:59:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hv_netvsc: per-channel netif_napi_del() loop triggers
  repeated RCU IPIs
--

commit 08f7c5616e993d2bc976208c33f2c0433b540271
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

net: hv_netvsc: give up sub channel setup when no sub channel opened

This commit tracks successful subchannel opens separately so setup can
fall back to the primary channel when none open, and shares child NAPI
cleanup between asynchronous and synchronous fallback paths.

> diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
> index 8d49930e9ab90..624a73e0107c4 100644
> --- a/drivers/net/hyperv/netvsc.c
> +++ b/drivers/net/hyperv/netvsc.c
> @@ -93,6 +93,26 @@ int netvsc_switch_datapath(struct net_device *ndev, bo=
ol vf)
>  	return 0;
>  }
> =20
> +void netvsc_subchannel_fallback(struct net_device *ndev,
> +				struct netvsc_device *nvdev)
> +{
> +	int i;
> +
> +	vmbus_set_sc_create_callback(nvdev->chan_table[0].channel, NULL);
> +	for (i =3D 1; i < nvdev->num_napi; i++) {
> +		struct netvsc_channel *nvchan =3D &nvdev->chan_table[i];
> +
> +		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX, NULL);
> +		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX, NULL);
> +		netvsc_napi_disable(nvchan);
> +		netif_napi_del(&nvchan->napi);
> +	}
> +
> +	nvdev->num_napi =3D 1;
> +	nvdev->max_chn =3D 1;
> +	nvdev->num_chn =3D 1;
> +}

[Severity: Medium]
Should this loop call __netif_napi_del() per channel followed by a single
synchronize_net() instead of netif_napi_del()?

Each netif_napi_del() calls synchronize_net(), which runs
synchronize_rcu_expedited() under rtnl_lock().  With up to 64 channels,
this loop (now also called from netvsc_attach()) and the widened loop in
netvsc_device_remove() broadcast up to 64 RCU IPI waves while holding RTNL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125904.9511=
8-1-ernis@linux.microsoft.com?part=3D6
