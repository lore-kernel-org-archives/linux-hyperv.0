Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289697;
	b=yTe5fwtUNhttPN3PkEw/6LVkJ0mV5Nr2cRdp9o2hunTmPkEi78sphtWrBe3yG4Hce64c
	 xhCMO6CwfkRgoZqwVeR20drtBT7R/CBK/liR6J96Ud+bV9hfhsikdYQbKPPIfDW60a98+
	 UH0MGFnkVky7xLiIMF0ObmEpZ3eEPw99Mv5LffjMnjmZyaAUEZkpHQz5vXilZFQppSLvK
	 YAOEIA1/DXIGEJ/o/Tl+YGi7zuGrg9HvXIhsaBeTJZEegurmgwku9/HOoBSrTXWfD18cE
	 up8PTZujg8fTuwvA0LwiKlJ29QsgRwqrdItc8CXwYD/SDek6Wb5zmCAfa4FfU0aEpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289697;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ahxinjF+rdAmVE3SqVxhZCfXa4jSCsc4NmnFfwwC/dc=;
	b=Y/jrcY1NeCzhbk+vxMi/AIdyJhxhz7n9vRHrtIBGlW6NDR0oZqjXcaV+/xLjeJyQU2rc
	 ATSRqxrxFv2x1XoJqsd5pRMP4S38MBTdnho9pGvI2UJXcsBIWo/2n6b+L2RmF2rGMrxSp
	 EDcMN286Oms+qmgtaFwQd55jEbaZVmNYjjXeh5wPRwuJ+TVFespD3IqbKLsmW0N2EP/KP
	 mL3ntwBzJJMmFjTepbGOR1Wuyhvr5fOpnOwaw8qKzRMeZFSyhgRbptrQ/VSBAUz0OciHv
	 Ns7MAtxifE69ze9jPQAroUjMwodrCWKa2BFMYb9zwWjUeHj3Z05cV5NsfcDf8ylPTGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8IM3klq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BD4606A31D;
	Mon, 14 Dec 2026 23:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8IM3klq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5712F1F00936;
	Mon, 14 Dec 2026 23:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289697;
	bh=ahxinjF+rdAmVE3SqVxhZCfXa4jSCsc4NmnFfwwC/dc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=c8IM3klqE7vG+tm+5NjXaioI1Ak8M29I2MJIpaQXOCSJT6HO+w+owoIJ0Ol72EvYY
	 GBtYVCaiwvHsKdIgDxaf/b8PwWVG+CFKTdB6/DmGYWPE7vF0JABcKw5MHLkjatP8bl
	 9kKOgiWGXR8P2rqfwT16iRNcoUdkN7pJW0UEqnFmSBzhyhH24rD52/HYsSA5iz1w//
	 asftPdxrWgbKaXK+Su6oEKPXzbQUMgEI2W5xpvgKwpxRZ/PF9pLSCludEeA906Emam
	 h4A2y9KFoc9HD+raIzaG637g80YiHOcyrjC4KQLylRGTGDsB+m5yP7ZPTyRMqts/69
	 RVbpwwF0Opsjg==
Subject: Re: [PATCH net] net: mana: use software GSO for skbs that the
 hardware can't segment
From: netdev-bot+sashiko@kernel.org
To: hamza@kernel.org
Cc: netdev@vger.kernel.org, haiyangz@microsoft.com, wei.liu@kernel.org,
 decui@microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, weh@microsoft.com,
 kotaranov@microsoft.com, willemb@google.com, horms@kernel.org,
 stephen@networkplumber.org, linux-hyperv@vger.kernel.org,
 stable@vger.kernel.org, netdev-bot+sashiko@kernel.org
Date: Mon, 14 Dec 2026 23:08:15 +0000
Message-ID: <179728969587.3136.9243439041606385382@kernel.org>
In-Reply-To: <20261210224748.1299763-1-hamza@kernel.org>
References: <20261210224748.1299763-1-hamza@kernel.org>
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

- [High] net: mana: mana_features_check() leaves CSUM offload set for
  non-IP VLAN GSO
- [Medium] In drivers/net/ethernet/microsoft/mana/mana_en.c,
  mana_features_check() prevents LSO WQEs with an invalid MSS only by…

--

net: mana: use software GSO for skbs that the hardware can't segment

This patch clears the GSO features in mana_features_check() for skbs
the hardware can't segment. These are skbs whose gso_size is larger
than the MTU, and skbs that won't be IPv4 or IPv6 once
validate_xmit_vlan() has pushed any tag the device can't insert. It
also builds mana_features_check() unconditionally, makes it call
vlan_features_check(), and advertises a new driver capability flag,
GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION, to the PF.

Closes: https://lore.kernel.org/r/179633972649.3146.6197822221634880833@kernel.org/

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a8..0a25539c1f372 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c

[ ... ]

> @@ -612,10 +614,32 @@ static netdev_features_t mana_features_check(struct sk_buff *skb,
>  		 */
>  		features &= ~NETIF_F_GSO_MASK;
>  	}
> -	return features;
> -}
>  #endif
>  
> +	if (skb_is_gso(skb)) {
> +		/* The HW stops the SQ if the MSS is larger than its maximum
> +		 * payload size. The MTU never exceeds that.
> +		 */
> +		if (skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu))
> +			features &= ~NETIF_F_GSO_MASK;

[Severity: High]
When the protocol after validate_xmit_vlan() is ETH_P_8021AD or
ETH_P_8021Q, this clears NETIF_F_GSO_MASK but leaves NETIF_F_IP_CSUM
and NETIF_F_IPV6_CSUM set. Can __mana_start_xmit() handle the
software-segmented packets that this produces?

vlan_features_check() only masks features for multi-tagged skbs.
Both harmonize_features() and skb_segment() look through the VLAN
header with skb_network_protocol():

skb_segment()
    proto = skb_network_protocol(head_skb, NULL);
    ...
    csum = !!can_checksum_protocol(features, proto);

So csum is true, and the segments come out as CHECKSUM_PARTIAL. Their
page frags (and SKBFL_SHARED_FRAG) are intact, and skb->protocol is
still the VLAN ethertype.

In __mana_start_xmit() each segment then misses both the ipv4 and the
ipv6 check. mana_checksum_info() also looks at skb->protocol, so it
returns 0, and the skb goes to skb_checksum_help(). For an skb with
shared frags (sendfile(), splice(), MSG_ZEROCOPY), skb_checksum_help()
calls __skb_linearize(), and nr_frags drops to 0. However,
pkg.wqe_req.num_sge was already computed from the old nr_frags:

    pkg.wqe_req.num_sge = 1 + skb_shinfo(skb)->nr_frags;

mana_map_skb() then only fills in the head SGE.
mana_gd_post_work_request() posts a WQE whose trailing SGEs are
either all-zero (pkg.sgl_array) or uninitialized heap memory from
kmalloc_objs() (pkg.sgl_ptr). Wouldn't the hardware then reject the
WQE or DMA from bogus addresses?

The stale num_sge after skb_checksum_help() might already be
reachable with non-GSO in-band VLAN traffic. With this patch, though,
every segment of a TSO flow over 802.1ad, or over 802.1Q without
tx-vlan-offload, takes that path. That is exactly the traffic the
patch is trying to fix. Even without shared frags, every segment
now pays for a software checksum in the driver.

Should this also clear NETIF_F_CSUM_MASK when proto isn't ETH_P_IP
or ETH_P_IPV6, for non-GSO skbs too? Then skb_segment() and
skb_csum_hwoffload_help() would finish the checksum before the
driver sees the skb. Separately, should __mana_start_xmit() recompute
num_sge after skb_checksum_help() linearizes the skb?

[Severity: Medium]
Is the MTU actually guaranteed to stay below the hardware MSS limit? The
comment and the commit message both say it never exceeds that limit,
but the driver doesn't seem to enforce this anywhere.

ndev->max_mtu comes straight from the adapter_mtu that the PF reports:

mana_probe_port()
    ndev->max_mtu = gc->adapter_mtu - ETH_HLEN;

mana_bpf.c sets max_mtu from the same value. mana_query_device_cfg()
only rejects values that are too small:

    } else if (resp.adapter_mtu < ETH_MIN_MTU + ETH_HLEN) {
        dev_err(dev, "Adapter MTU too small: %u\n",
            resp.adapter_mtu);
        return -EPROTO;
    } else {
        gc->adapter_mtu = resp.adapter_mtu;
    }

So it accepts any u16 value up to 65535.

Suppose the PF reports an adapter_mtu above the 9K jumbo limit and the
MTU is raised. Could a GSO skb with a gso_size between 9K and the MTU
then pass this check and stop the SQ? tun, or a packet socket with a
vnet header, can produce such a gso_size.

If adapter_mtu is 16398 or more, the MTU can be set to 16384.
__mana_start_xmit() then does:

    pkg.wqe_req.client_data_unit = skb_shinfo(skb)->gso_size;

and the value is written into the 14-bit client_data_unit field of
struct gdma_wqe. A gso_size of 16384 would still be sent as an MSS of
0, which is the case the commit message describes.

The new GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION comment says the driver
"never posts an LSO WQE with an MSS of 0 or above the MTU". That
promise also seems to hold only if the PF reports a correct
adapter_mtu.

Could gso_size also be bounded by the hardware limit, or by the field
width (GENMASK(13, 0))? Another option is to clamp adapter_mtu to the
hardware maximum in mana_query_device_cfg().

> +
> +		/* __mana_start_xmit() can only segment IPv4 and IPv6 skbs.
> +		 * validate_xmit_vlan() runs after this, and pushes a tag the
> +		 * device can't insert into the packet.
> +		 */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210224748.1299763-1-hamza%40kernel.org
