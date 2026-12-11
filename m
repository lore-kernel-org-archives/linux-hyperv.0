Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029289;
	b=rAnO+Xi5Kub0ys3GKvjZWEvSFmeOHjaPhYq/Szbr7P4MMdk8qiW/9+/5VaTI0icsTQbr
	 T/1dsWXX7c5uY4ztoMyavUbKYqWbbymxQBaCczw6MVPydy64u33C4EqbujGwKzb9Tis4w
	 J04Pc47dyaXElBO760lxc86I71vIse4PAbJujiv8Yi4uk0X6AIHfRvueygtTgqe2TIwKE
	 sRicewPdCJ1OQOQk8fHKvzZYn4LtiOQWIxeWj7bQb7WRaEfWA6dvXSmlaFojioN2uluFw
	 HB1bzgAcroXfXBmYFqT5evge4UFKcTMzvLZYVB65OLS/DOk8Uny+lxnuQ6AIEY5wKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RjoizZ2wXJ8/bewuci3a+OJM18Y4Q1g/3PasZpOqk0U=;
	b=dk8cmC3LxmbpAQC+gPI3MrO839o7aPr7eQisvZUzLWzejmXQS/4p4TgkgMPaZaMv+PsV
	 bqMyFi56JITeV678KCHcZk68XXLIKKaGOSm8qASYU9imxcUb0TYdasCv3wVt/oA9TY5R0
	 7Ac/Ph5Vyga9y7zeVDn5DWk2MSQ5yhXwrCREhyMT9Sqnd/r2aRxgsSa7bGHbxxc7S9NFW
	 vtuF7X+hXInskr1VQQQNAO1vQ6CHG7BVSFw+Jiq8tfQ853IaPEyhyNuUjEwvrMl/TPfEt
	 gNr8ENACoZiu/FN4e6MdwdAz1U4PKRVCMePhvMaAaO5CDGzdLQfjMjUJRP5q5cZ9x3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHKHBq2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AC8606A31A
	for <linux-hyperv@vger.kernel.org>; Fri, 11 Dec 2026 22:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHKHBq2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE1A81F01562;
	Fri, 11 Dec 2026 22:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029288;
	bh=RjoizZ2wXJ8/bewuci3a+OJM18Y4Q1g/3PasZpOqk0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IHKHBq2WgXwnj4hpxvDtwZ1X4T3nMm/DB41L17m1lPev3XVZkZf2nB7o7hNN4XYqv
	 ZZPs1GNK3Finw+KVpw6WDPiLCHlzGXVBp830ikyUrQ1oGLpyiQu9YUZ7aTUrQoy3GP
	 Cnt7e6IJtUBniK6jRJIKy4CeyQT2+FBIoWD9g2gi4hKj9G5goNnSAKnUi5JlcEUQlp
	 z/DEXPsk8v1UEWXdvndk9iWBCzaIQLQWf9Jvf2V+CUvexG5sSGQakD8lK7oB7f0r8D
	 WYgv1fiOih/3th71vI4yO7VE3AwO+SdLqOquABgORmQkk1OHwS52OuGZEtwzpRq6OZ
	 80Ph0Irs7Du/A==
Message-ID: <sashiko-outbox-264698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: mana: use software GSO for skbs that the
 hardware can't segment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hamza Mahfooz" <hamza@kernel.org>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261210224748.1299763-1-hamza@kernel.org>
References: <20261210224748.1299763-1-hamza@kernel.org>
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
Date: Fri, 11 Dec 2026 22:48:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: mana: mana_features_check() leaves CSUM offload set for
  non-IP VLAN GSO
- [Low] net: mana: mana_features_check() misses GSO clear on non-VLAN
  vlan_proto
--

commit eed91aea3ede5414bde7ded66f7adb430e4ca96e
Author: Hamza Mahfooz <hamza@kernel.org>

net: mana: use software GSO for skbs that the hardware can't segment

This commit builds mana_features_check() unconditionally and clears
NETIF_F_GSO_MASK for GSO skbs whose gso_size exceeds the MTU or whose
post-VLAN protocol is neither IPv4 nor IPv6.  It also calls
vlan_features_check() and advertises GDMA_DRV_CAP_FLAG_1_LSO_MSS_VALIDATION
to the PF.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/=
ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a8..0a25539c1f372 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c

[ ... ]

> @@ -612,10 +614,32 @@ static netdev_features_t mana_features_check(struct=
 sk_buff *skb,
>  		 */
>  		features &=3D ~NETIF_F_GSO_MASK;
>  	}
> -	return features;
> -}
>  #endif
> =20
> +	if (skb_is_gso(skb)) {
> +		/* The HW stops the SQ if the MSS is larger than its maximum
> +		 * payload size. The MTU never exceeds that.
> +		 */
> +		if (skb_shinfo(skb)->gso_size > READ_ONCE(ndev->mtu))
> +			features &=3D ~NETIF_F_GSO_MASK;
> +
> +		/* __mana_start_xmit() can only segment IPv4 and IPv6 skbs.
> +		 * validate_xmit_vlan() runs after this, and pushes a tag the
> +		 * device can't insert into the packet.
> +		 */
> +		if (skb_vlan_tag_present(skb) &&
> +		    !vlan_hw_offload_capable(features, skb->vlan_proto))
> +			proto =3D skb->vlan_proto;
> +		else
> +			proto =3D skb->protocol;
> +
> +		if (proto !=3D htons(ETH_P_IP) && proto !=3D htons(ETH_P_IPV6))
> +			features &=3D ~NETIF_F_GSO_MASK;
> +	}
> +
> +	return vlan_features_check(skb, features);
> +}

[Severity: High]
Should this also clear NETIF_F_CSUM_MASK for non-IPv4/IPv6 protocols
(and do the protocol check for non-GSO skbs as well)?

For a single-tagged 802.1ad or in-band 802.1Q GSO skb,
vlan_features_check() leaves NETIF_F_IP_CSUM and NETIF_F_IPV6_CSUM set.
skb_segment() unwraps the VLAN tag via skb_network_protocol(), sees
checksum offload enabled, and emits CHECKSUM_PARTIAL segments with page
frags intact and skb->protocol set to the VLAN EtherType.

In __mana_start_xmit(), mana_checksum_info() checks raw skb->protocol,
returns 0, and falls back to skb_checksum_help().  For SKBFL_SHARED_FRAG
flows such as sendfile(), skb_checksum_help() linearizes the skb and
drops nr_frags to 0 after pkg.wqe_req.num_sge was already set.

mana_gd_post_work_request() then submits malformed WQEs with trailing
zero SGEs (when num_sge <=3D 5) or uninitialized heap memory from
kmalloc_objs() as DMA SGE descriptors (when num_sge > 5).  Clearing
NETIF_F_CSUM_MASK here lets the core stack finish checksumming first.

[Severity: Low]
Can assigning proto =3D skb->vlan_proto leave GSO enabled when a 4-byte
tag is about to be pushed into the frame?

A privileged nftables egress rule can set skb->vlan_proto to
htons(ETH_P_IP) or htons(ETH_P_IPV6) via nft_payload_set_vlan(), which
does not check eth_type_vlan().

validate_xmit_vlan() still calls __vlan_hwaccel_push_inside(), so
__mana_start_xmit() posts an LSO WQE for the 4-byte-prefixed frame,
which hardware drops or sends corrupted.

Clearing NETIF_F_GSO_MASK whenever skb_vlan_tag_present(skb) and
!vlan_hw_offload_capable(features, skb->vlan_proto) avoids relying on
skb->vlan_proto.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210224748.1299=
763-1-hamza@kernel.org?part=3D1
