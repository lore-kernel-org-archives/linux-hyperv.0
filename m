Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784215;
	b=3s2mpqYdoiuQOdLSkuA1ZrHgf0byOklvQwdN16/hYBkGYcF5KofwwB/hIoveWc+VKTIj
	 iUYtqLb0rcZTJWFnEHa2fnbk6+UnbB/3d5JZh2LS4Kav2pyeZ2tjnoiPTWwkOS5x0sps2
	 ndRWaunHVnDH35aUiZkc+eo4990FgixBl/5QwuGchnjEcZsSBGTXemLobdUYM3Aa1UB3r
	 A4U5TlfDTp52UuS5RPVdVCz08CMrfEc8VjoxRwm4zc6sAW/b8MEtdZWwjkKOjy547X0um
	 Dwj0EBvkxgiu5k9u5udKYXTNAdnAtkyrvr2tojIv4ffGmQNknua/Puu03bXWEBXG7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vFAehwsJiagxYJgmQ2mvNgc4Isq7FkW+mBRdlP67FEo=;
	b=5VRZbnGwGWGQhETBTomlgBpj2tyRUGED+cXVBOClXOnyeQPtZiK9dCoM7HKCeimQPR1C
	 69JsN7tGbv0OPI9u59kQM4aagO7meqRmr56E5EtnbCflWRrlVEQ2TS0TVuJhy3lGGX421
	 50q5QzStIHs7YfHI142cFjYiSMY+umqCo+SraskgFeqgCGobZ1IVCrkACum8kJNOXROFg
	 HSCUKeK7s1NtSEkwEltX7R0AajrdW/mv6OGFu8mwL80X+msNQLxWu4ZkWaHdndzzpkMt/
	 IuuP6BJHKeT850o3a1ao6M0JbFMCfb+IriqL4DGsYW1leWHGkpgYBPfA+yDibpQStlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UacNxSxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0739C606A31D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 02:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UacNxSxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D81F1F00936;
	Wed,  9 Dec 2026 02:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784214;
	bh=vFAehwsJiagxYJgmQ2mvNgc4Isq7FkW+mBRdlP67FEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UacNxSxBynUE7forcA1tdHu5Bkk74hdIc0QPrAbX+Zf717b/wzVYpssCfBEyeMz9W
	 6IlWbB6Q9ieiJpfb0u7yNfdN1PR7j/NFJNTRobSKgvceqNMyjCXFgFVuoRc7jvDGyZ
	 xy1ZKfLCG3fqUVzgZhWAKOmOwljRASo34F+vSF9Yrnl48Dv9UC2bk0q2wlSjat9ax9
	 MnXz5X3X0SSZTgGin4jezU7LYTZ5B2Ocu893SJfHojaJhDLP5OdV6h05FxX9eKGvyj
	 7uHyAkmYrXnoJASBATyfQgHCfbBJhAAkETp4tgLUMUsa+jrmkShRZ/4rwyMoRQM++W
	 YZxtqUeZTfiog==
Message-ID: <sashiko-outbox-257903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in
 mana_select_queue()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Maxwell" <jmaxwell37@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261208024238.1413089-1-jmaxwell37@gmail.com>
References: <20261208024238.1413089-1-jmaxwell37@gmail.com>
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
Date: Wed, 09 Dec 2026 02:43:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: mana: missing zero check on num_txq in mana_select_queue()
--

commit 1d72dcbfa34a7784a980ac7f5a8fdf5337bc53f8
Author: Jon Maxwell <jmaxwell37@gmail.com>

net: mana: Clamp the recorded RX queue in mana_select_queue()

This commit snapshots ndev->real_num_tx_queues in mana_select_queue() and
wraps out-of-range TX queue indices into range using a modulo operation.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/=
ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a8..937a2d356a66c 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> @@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *nde=
v, struct sk_buff *skb,
>  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *sk=
b,
>  			     struct net_device *sb_dev)
>  {
> +	int num_txq =3D READ_ONCE(ndev->real_num_tx_queues);
>  	int txq;
> =20
> -	if (ndev->real_num_tx_queues =3D=3D 1)
> +	if (num_txq =3D=3D 1)
>  		return 0;
> =20
>  	txq =3D sk_tx_queue_get(skb->sk);
> =20
> -	if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues) {
> +	if (txq < 0 || skb->ooo_okay || txq >=3D num_txq) {
>  		if (skb_rx_queue_recorded(skb))
>  			txq =3D skb_get_rx_queue(skb);
>  		else
>  			txq =3D mana_get_tx_queue(ndev, skb, txq);
>  	}
> =20
> +	/* The queue was recorded by another device, which may
> +	 * have many more queues than this port, so wrap it
> +	 * into range like skb_tx_hash() does. Also take ethtool
> +	 * txq changes into account.
> +	 */
> +	if (unlikely(txq >=3D num_txq))
> +		txq %=3D num_txq;

[Severity: High]
Can this divide by zero when num_txq is 0?

During VF revocation, unregister_netdevice_many_notify() zeroes
dev->real_num_tx_queues in remove_queue_kobjects() before synchronize_net()
waits for RCU readers.  Because netvsc_unregister_vf() clears vf_netdev with
RCU_INIT_POINTER() without waiting for a grace period, a concurrent
netvsc_select_queue() under rcu_read_lock() can still call
mana_select_queue() after real_num_tx_queues becomes 0:

CPU0                                CPU1
netvsc_select_queue()
  rcu_read_lock()
  vf_netdev =3D rcu_dereference(...)
                                    unregister_netdevice_many_notify()
                                      netvsc_unregister_vf()
                                        RCU_INIT_POINTER(vf_netdev, NULL)
                                      netdev_unregister_kobject()
                                        remove_queue_kobjects()
                                          dev->real_num_tx_queues =3D 0
  mana_select_queue(vf_netdev, ...)
    num_txq =3D 0
    txq %=3D num_txq  <-- divide by zero
                                      synchronize_net()

When num_txq is 0, the num_txq =3D=3D 1 check falls through, txq >=3D num_t=
xq is
true for any non-negative queue index, and txq %=3D num_txq triggers a kern=
el
divide-by-zero oops.  Checking num_txq <=3D 1 instead of num_txq =3D=3D 1 a=
voids
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024238.1413=
089-1-jmaxwell37@gmail.com?part=3D1
