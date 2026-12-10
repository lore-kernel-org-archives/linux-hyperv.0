Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867195;
	b=td85je62QukZT4ZmRAKh/cg+xhDaMdCtC2Z2W/e/8TktNYjpjH8UqyDGWpM+iIHiJFW/
	 Gedqao8acGiHuBAAMnHzyeYYFDRyrTn24q0+kzgvxTJDT7YHieMmaeU/OOiOBrMpy9AE9
	 URm7nAklcMr9al+A7n0PwABNKJ+2cPXdV3CZyqWBljwuXXSv9es3CeuwsHQHycKop+KD2
	 d1GqpL7zFQNeQz5bp4p+kuwuJKTWU5uVo2eeg1/PEfnOTCMOffVtM+xLYeoNd5HmiZ3EA
	 omJYFCPltAvZ+nrQB2TBD33RzgBIAFJZUBKAiXq3T+BM3/mw1P9rB2H0GzixmZC3Nxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOLcOVODYf+8sWWkw64IrAyJzSWLSakuFV63QJpbDLo=;
	b=rCRKrHPe5ME+5kmcT7hJFHpTzvc6MHqJP8ZT3Z7DmPap23WK19CBo58BGGrOUhFwqQsr
	 qiPswmiKsWGBv3xes07qplFosDFZBIh3fjF9yVRNwJZHvNsCUd510zrDI+iVgWG5GpvKC
	 XTDor00Y0w704VuUpEWMKxXfr4QmtUNC49LFBpqjsG37xrAjTILHQ++staC9xfLZv6bYT
	 BF2jAxCAjm4Vk5K3g6xkxBiESGPLRHS85l72EbUx4PNvz8IT48lCikMN7j/ipG2HHJFrY
	 LSc291/ptqlubcStQHj2iW2SiUF+/8qqrGahSe/l2wa/3/SREAuLB7dDPtqpqs8uvjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LoHnRWbt;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD936606A31D
	for <linux-hyperv@vger.kernel.org>; Thu, 10 Dec 2026 01:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LoHnRWbt
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92111028a03so31688846d6.0
        for <linux-hyperv@vger.kernel.org>; Wed, 09 Dec 2026 17:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867194; x=1797471994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOLcOVODYf+8sWWkw64IrAyJzSWLSakuFV63QJpbDLo=;
        b=LoHnRWbtL0ZChxYQkxHcu+74aZz60JeMESXhyemM6FdDnCqArWz4x9SHzx1I2hIarf
         MxEm9v/cETz83nmfvg8ZvMRJ25fNolUzTIUHmLxkXDKo5qfbWLnbFva66YzpK1duZgQx
         am7Lbe7WpcnOKWcIC0wDByZcdiEFdavrEEtqi4hr2B3WlW88kp6xc/maBOf5GGmDnNMe
         nIgWII11O3+Io/TVbmtAWsIleIxSxQue34RPLPXIhpORCb3RPc7CDI1NeXOzzolprC+P
         XxJIWe5guEw7371ld9oWXOyXpPyvgRDrcnItvWfRow3PjuObTDFIqjyxbfzuGhIQC3TR
         cERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867194; x=1797471994;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOLcOVODYf+8sWWkw64IrAyJzSWLSakuFV63QJpbDLo=;
        b=2CTYsNHPmrdVIeyqUcnrrl57AYBHOXwN/06if1EyR7YHfGp+nIz0qw+lgZ6arvXy9e
         XpykrBWLKgchwZN8LpHI0jAkacfFxXJx/Bn82SRCfq1ce1mHmi97fJo1iuWF95+yetiU
         0sQ+YHcyIOYAtkUlKacduJmDyCAp4QV0vuC0yvBjXaieyGtPLHT4nKUZ4B66gkW57/C6
         Xa/OyN6Pk/v17Hwh9TfOurBC1gd8AqzwonaUYLBR2WICdr3c73SnO3+huHqnF9YecMRj
         +XkfXHyXRVZU1Szp55lTDWSovfx8IL/WMTXzMyB4hPFX/eDN7x4ZyynslYWqkFpbQvWs
         +5qg==
X-Forwarded-Encrypted: i=1; AL+hErHZGsrg+pp9QINv/Ylx+bvZ3vmo2q7vrWCawwzsCVax9w7F0PkvtuTTzetSi7F4GR/uHd+156Xcj1SpF1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvGxf4a3HkCTEVezclQYqqeRVWx4YW/uUoHNMHZvFzuKa4Dfkj
	YHDG5hu/v20tf5Tw4lYh/n8Y30dOxCa6jVRMzs87zN22md8713yTIscapoL2aocWaQq+vcyPHIM
	CXeE17EEpXg==
X-Received: from qvoa4.prod.google.com ([2002:a0c:e904:0:b0:923:cff2:9c1b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4a85:b0:921:a6be:8f56
 with SMTP id 6a1803df08f44-923c36e905dmr69897136d6.57.1796867193457; Wed, 09
 Dec 2026 17:46:33 -0800 (PST)
Date: Wed, 09 Dec 2026 20:46:32 -0500
In-Reply-To: <axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
 <179633972649.3146.6197822221634880833@kernel.org> <axLEffyjtC1WK3H3@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Message-ID: <willemb.26f7b5c35a3c1@google.com>
Subject: Re: [PATCH net-next] net: mana: add UDP segmentation offload support
From: Willem de Bruijn <willemb@google.com>
To: Hamza Mahfooz <hamza@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: hamzamahfooz@linux.microsoft.com, netdev@vger.kernel.org, 
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, weh@microsoft.com, 
	kotaranov@microsoft.com, willemb@google.com, horms@kernel.org, 
	linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hamza Mahfooz wrote:
> On Thu, Dec 03, 2026 at 11:15:26PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > Thank you for your contribution! Sashiko AI review found 4 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 3 =C2=B7 Low: 1
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] USO is advertised to the stack without checking whether the =
PF
> >   supports it.
> > - [Medium] The GSO branch of __mana_start_xmit() decides IPv4 vs IPv6
> >   from skb->protocol alone (mana_en.c:438-441).
> > - [Medium] gso_size is not range-checked for USO skbs.
> > - [Low] UDP GSO skbs are now counted in the per-queue
> >   tso_packets/tso_bytes (or tso_inner_*) counters in __mana_start_xmit(=
)=E2=80=A6
> >=20
> > --
> >=20
> > I found four possible regressions in this patch: three questions about =
the transmit path and feature advertising, plus one naming note about the T=
SO statistics. They are inline below.
> >=20
> > net: mana: add UDP segmentation offload support
> >=20
> > This patch advertises NETIF_F_GSO_UDP_L4 on MANA ports. For SKB_GSO_UDP=
_L4
> > skbs, __mana_start_xmit() now sets comp_udp_csum and seeds the UDP
> > pseudo-header checksum instead of the TCP one. It also adds the
> > driver capability bit GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD to
> > GDMA_DRV_CAP_FLAGS1, which is sent to the PF.
> >=20
> > > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/=
net/ethernet/microsoft/mana/mana_en.c
> > > index 95bf153c3e1a8..b8c21e26a2aeb 100644
> > > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > > @@ -441,6 +441,9 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *skb=
, struct net_device *ndev,
> > >  		ipv6 =3D true;
> > > =20
> > >  	if (skb_is_gso(skb)) {
> > > +		bool is_uso =3D skb_shinfo(skb)->gso_type & SKB_GSO_UDP_L4;
> > > +		u8 l4_proto =3D is_uso ? IPPROTO_UDP : IPPROTO_TCP;
> > > +		__sum16 *l4_check;
> > >  		int num_sge;
> > > =20
> > >  		gso_hs =3D mana_get_gso_hs(skb);
> >=20
> > [Severity: Low]
> > This isn't a bug, but UDP GSO skbs now go through the existing stats
> > block just below this in __mana_start_xmit():
> >=20
> > 	} else {
> > 		tx_stats->tso_packets++;
> > 		tx_stats->tso_bytes +=3D skb->len - gso_hs;
> > 	}
> >=20
> > These counters appear in ethtool -S as tx_N_tso_packets and
> > tx_N_tso_bytes (and the tso_inner_* variants). USO traffic is now count=
ed
> > under TSO-named counters and can't be told apart from TSO.
> >=20
> > mlx5 counts SKB_GSO_UDP_L4 under tso_packets too, so this is mostly a
> > naming question. Is this the intended accounting?
> >=20
>=20
> Yup, this is as intended.
>=20
> > > @@ -465,7 +468,13 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *sk=
b, struct net_device *ndev,
> > >  		pkg.tx_oob.s_oob.is_outer_ipv6 =3D ipv6;
> > > =20
> > >  		pkg.tx_oob.s_oob.comp_iphdr_csum =3D 1;
> > > -		pkg.tx_oob.s_oob.comp_tcp_csum =3D 1;
> > > +		if (is_uso) {
> > > +			pkg.tx_oob.s_oob.comp_udp_csum =3D 1;
> > > +			l4_check =3D &udp_hdr(skb)->check;
> > > +		} else {
> > > +			pkg.tx_oob.s_oob.comp_tcp_csum =3D 1;
> > > +			l4_check =3D &tcp_hdr(skb)->check;
> > > +		}
> > >  		pkg.tx_oob.s_oob.trans_off =3D skb_transport_offset(skb);
> > > =20
> > >  		pkg.wqe_req.client_data_unit =3D skb_shinfo(skb)->gso_size;
> >=20
> > [Severity: Medium]
> > Is gso_size range-checked anywhere for USO skbs before it goes into the
> > WQE?
> >=20
> > mana_gd_write_client_oob() copies client_data_unit into a 14-bit field:
> >=20
> > include/net/mana/gdma.h:struct gdma_wqe {
> > 	...
> > 			u32 client_data_unit	:14;
> > 	...
> > }
> >=20
> > A gso_size above 16383 is silently truncated, and 16384 is encoded as
> > an MSS of 0.
> >=20
> > Locally generated UDP GSO is limited by the path MTU in udp_send_skb().
> > Forwarded or redirected GSO skbs can carry a gso_size up to 65535. This
> > covers bridge, macvlan, tc redirect, and tap or AF_PACKET with
> > virtio_net_hdr. Before this patch those skbs were segmented in software=
,
> > which kept the datagram boundaries.
> >=20
>=20
> This is actually an existing issue, since TSO has the same problem.
> The hardware treats an MSS of 0 (or > 9k jumbo frame limit), as a
> malformed WQE and stops the SQ. So, I think this should be fixed in it's
> own patch directed at the net tree.

Please post and land the prerequisite net fix for skb->protocol and
gso_size first before merging USO into net-next, since enabling
NETIF_F_GSO_UDP_L4 ahead of it introduces new regressions for UDP GSO
traffic that currently works via software GSO=20

pw-bot: cr

> > At the low end, UDP_SEGMENT accepts any value up to USHRT_MAX. An
> > unprivileged user can call setsockopt(UDP_SEGMENT, 1) and send a few
> > bytes, which gives client_data_unit =3D 1. Until now an unprivileged us=
er
> > could reach the LSO engine only through TCP, where TCP_MIN_SND_MSS appl=
ies.
> >=20
> > mana_features_check() only looks at nr_frags. It is also only built whe=
n
> > MAX_SKB_FRAGS + 2 > MANA_MAX_TX_WQE_SGL_ENTRIES:
> >=20
> > 	if (skb_shinfo(skb)->nr_frags + 2 > MAX_TX_WQE_SGL_ENTRIES) {
> > 		...
> > 		features &=3D ~NETIF_F_GSO_MASK;
> > 	}
> >=20
> > The driver can't show what the hardware does with a truncated or very
> > small MSS. i40e, ice and idpf clear GSO in ndo_features_check for MSS
> > values their hardware can't handle.
> >=20
>=20
> The low end is fine actually. Since, MANA has no minimum MSS. I tested
> with gso_size set to 1 and 8 with 128 segments, over IPv4 and IPv6
> and on two hardware generations, and every datagram arrived with the
> right length and a valid checksum. UDP_MAX_SEGMENTS also limits a USO
> skb to 128 segments. TCP with a small MSS already puts far more
> segments than that into one WQE, and an unprivileged user can already
> send 128 small datagrams one at a time.
>=20
> > Should mana also fall back to software GSO when gso_size is outside the
> > range the hardware accepts?
> >=20
> > > @@ -473,16 +482,14 @@ netdev_tx_t __mana_start_xmit(struct sk_buff *s=
kb, struct net_device *ndev,
> > >  		if (ipv4) {
> > >  			ip_hdr(skb)->tot_len =3D 0;
> > >  			ip_hdr(skb)->check =3D 0;
> > > -			tcp_hdr(skb)->check =3D
> > > -				~csum_tcpudp_magic(ip_hdr(skb)->saddr,
> > > -						   ip_hdr(skb)->daddr, 0,
> > > -						   IPPROTO_TCP, 0);
> > > +			*l4_check =3D ~csum_tcpudp_magic(ip_hdr(skb)->saddr,
> > > +						       ip_hdr(skb)->daddr, 0,
> > > +						       l4_proto, 0);
> > >  		} else {
> > >  			ipv6_hdr(skb)->payload_len =3D 0;
> > > -			tcp_hdr(skb)->check =3D
> > > -				~csum_ipv6_magic(&ipv6_hdr(skb)->saddr,
> > > -						 &ipv6_hdr(skb)->daddr, 0,
> > > -						 IPPROTO_TCP, 0);
> > > +			*l4_check =3D ~csum_ipv6_magic(&ipv6_hdr(skb)->saddr,
> > > +						     &ipv6_hdr(skb)->daddr, 0,
> > > +						     l4_proto, 0);
> > >  		}
> >=20
> > [Severity: Medium]
> > What happens here for a UDP GSO skb whose skb->protocol is neither
> > ETH_P_IP nor ETH_P_IPV6?
> >=20
> > Earlier in __mana_start_xmit(), ipv4 and ipv6 are set from skb->protoco=
l
> > only:
> >=20
> > 	if (skb->protocol =3D=3D htons(ETH_P_IP))
> > 		ipv4 =3D true;
> > 	else if (skb->protocol =3D=3D htons(ETH_P_IPV6))
> > 		ipv6 =3D true;
> >=20
> > NETIF_F_GSO_UDP_L4 also ends up in vlan_features, but
> > NETIF_F_HW_VLAN_STAG_TX isn't advertised. For an 802.1ad VLAN on top of
> > mana, the path looks like:
> >=20
> >   __netif_skb_features()
> >     keeps GSO_UDP_L4 via vlan_features
> >     harmonize_features() sees ETH_P_IP via skb_network_protocol()
> >   validate_xmit_vlan()
> >     vlan_hw_offload_capable(features, ETH_P_8021AD) is false
> >     __vlan_hwaccel_push_inside()
> >       skb->protocol =3D ETH_P_8021AD
> >=20
> > The unsegmented GSO skb then reaches mana. In-band 802.1Q tagged GSO sk=
bs
> > forwarded through a bridge take a similar path.
> >=20
> > Both ipv4 and ipv6 are then false, so is_outer_ipv4 and is_outer_ipv6
> > are 0. This else arm then runs on an IPv4/UDP header:
> >=20
> > - payload_len =3D 0 overwrites the IPv4 ID field.
> > - csum_ipv6_magic() reads saddr and daddr from network offsets 8..39.
> >   mana_fix_skb_head() only guarantees gso_hs bytes, which here is
> >   network + 20 + 8 =3D 28. Up to 12 bytes past the headers (tailroom or
> >   skb_shared_info in the head) are folded into the UDP checksum seed.
> >=20
> > TSO already had this misclassification, but its 40-byte IPv4+TCP header
> > covered the read. Before this patch these UDP GSO skbs were segmented i=
n
> > software.
> >=20
> > The non-GSO path handles this case: mana_checksum_info() returns 0 and
> > the code falls back to skb_checksum_help().
> >=20
> > Should the GSO path also fall back to software GSO when skb->protocol
> > isn't IPv4 or IPv6, for example from ndo_features_check?
> >=20
>=20
> Yup, TSO has the same problem, so this will go in the same
> aforementioned fix.
>=20
> > [ ... ]
> >=20
> > > @@ -4000,6 +4007,7 @@ static int mana_probe_port(struct mana_context =
*ac, int port_idx,
> > >  	ndev->hw_features =3D NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_IPV6_C=
SUM;
> > >  	ndev->hw_features |=3D NETIF_F_RXCSUM;
> > >  	ndev->hw_features |=3D NETIF_F_TSO | NETIF_F_TSO6;
> > > +	ndev->hw_features |=3D NETIF_F_GSO_UDP_L4;
> > >  	ndev->hw_features |=3D NETIF_F_RXHASH;
> > >  	ndev->features =3D ndev->hw_features | NETIF_F_HW_VLAN_CTAG_TX |
> > >  			 NETIF_F_HW_VLAN_CTAG_RX;
> >=20
> > [Severity: Medium]
> > Should this be gated on the PF reporting USO support?
> >=20
> > mana_gd_verify_vf_version() now sends
> > GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD to the PF in
> > GDMA_DRV_CAP_FLAGS1. However, mana_probe_port() sets NETIF_F_GSO_UDP_L4
> > for every port whatever the PF replies. No matching PF capability bit i=
s
> > defined, and gc->pf_cap_flags1 isn't checked.
> >=20
> > Other optional data path features in this driver check the PF side. DIM
> > does this:
> >=20
> > 	if (gc->pf_cap_flags1 & GDMA_PF_CAP_FLAG_1_DYN_INTERRUPT_MODERATION) {
> > 		cq_spec.req_cq_moderation =3D true;
> >=20
> > CQE8 coalescing does this:
> >=20
> > 	gc->cqe8_coalescing_sup =3D !!(resp.pf_cap_flags1 &
> > 				     MANA_PF_FLAG_1_CQE_8_COALESCING_SUPPORTED);
> >=20
> > HWC_TIMEOUT_RECONFIG is also only used when the PF echoes the driver bi=
t
> > back.
> >=20
> > Take a host or PF that doesn't know bit 35, or doesn't enable UDP LSO f=
or
> > the vPort. The driver would still post SKB_GSO_UDP_L4 WQEs with
> > comp_udp_csum =3D 1 and client_data_unit =3D gso_size. USO is on by def=
ault,
> > so every UDP_SEGMENT sender would be affected.
> >=20
> > Can older hosts handle these WQEs? If not, should NETIF_F_GSO_UDP_L4 on=
ly
> > be advertised when the PF reports support?
> >=20
>=20
> Yes, they can (so no gating is needed here).
>=20
> Hamza
>=20
> > --=20
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261130231409.2567518-1-hamzamahfooz%40linux.microsoft.com


