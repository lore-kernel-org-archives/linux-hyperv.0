Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796788703;
	b=25bDBzLs9CGO2KslQ8DDPICHHUxq9sp2uZ5sMKuMQEsQ2KL0/Cy532t6wG+SbMDg9mka
	 WNB7WpAL1fEytKEemXwRTuD0DKSbf43K/qKjPwe/fx4AGloC7P30W/fesje1jXcZzt1K4
	 mT2unJyqMbyIqBAkP8Xbf5HwcIKCcZ/Iz5ypVHejvgp2HqYmsU51DKVLwL4wiMoStB2mF
	 W7xHDx+QhR/HnMfxSS6173zKFka5PtjVFm75u6Q4TIDfZU5cLSWbGYnpWdPaQKAshfars
	 6QI1/yVOZydrNF+F/tvNDkV3MQrW0N+6+S9RrecNIRqjoCbq1Ed+7Axr0FbO/1yNYEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
	b=GcYhkxqKqNVmt/gYncvSycsu6DxgxZ00C5d9IsQjIY4731SDKklpEq95k5qDQIE7iIHY
	 kVHJPdY/mjAtWu/68tr6AFW4WPkg8fVikorpOygd5do7RI6aGARPxQb51g/c241yonvkx
	 Jx4GQawxSQS3ah2b7ywyy6AIxDyRaY7480POD7hg62uqtu8+kP557GXWUCiIXFI6KJi5h
	 xToViMSMfX2seC+ufCNhF9A5wXhv7UvLS1xL4jIHI6x1im0r2Yw5J16jkv1tuX4UpHTkg
	 pUcEwWfm2RvZZuafOHYyjEgHgGERhHlSRYvAa59E+AaYwVmCZ906jaj/8OjzgmYBaXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K51AlPUB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FFA606A31D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 03:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K51AlPUB
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67bee1f693bso443312d50.1
        for <linux-hyperv@vger.kernel.org>; Tue, 08 Dec 2026 19:58:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796788702; cv=none;
        d=google.com; s=arc-20260327;
        b=LIfT7La3E+RnLgzquj+xwQkmjNQ4m3Budn2ZrbvQ+3kSY6HEzf/nNAA/K0Mevmq3ex
         BGnrp1NB8TyWDeoQTvVbG/J87hrlj9InmaYcyR35GEf/04SJMPTTXwQa1zbpULrhWLaS
         KpG+928gbWj8JXipsVON2Og1zDUzrn7xirpjm6Q+iVCn0/u9QUurJ+vy+/pHWKqNd4o0
         Tbz7X0YVb/PwVQgIu/WBqtIIKERyv5i42S+P/TQ56ZqLix0Z37WWDnQ2R5IMeToTmG+p
         hF7uiymDnm+Ite38enjBlrl3nSWePS+RCkT2S+cX/EdwaCGsn0NClxbsHdbJDvTnt43Z
         IubA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        fh=tnlvVJwSR3Fc57dK9BGUWiE6VHhYgMupiQfuJHsybmI=;
        b=eiFarmlVqhJw2QX5OX/LNFW04EXHtDzQ1IRJHqoR7VocBmjGDjW2LVeBgHt97OKo2x
         ClCzp/+2ITDl7DnZW4CQjm3srGTFR/NlXyC6N7LhRPgfVO33Rxivhlh+hFapj5nYoOqG
         kB77G2XMbEs65GogiUDvErDSiaoq6MI2KnFKKOWUYuPaQNzrvcvT8KBig4nMM7A2uLK9
         QzssSUrep4CYdCul7qn3ipQpNFeWQ+sncTSncepex6RvhSDF7jAMvcME93N484F1y0jX
         cu9utv/EymNB9Thgo09OacM8cUo1i1jEPpymPTn9qumkZ5sUFzWbglhTMH/5z6ViBT5B
         Ly7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788702; x=1797393502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        b=K51AlPUB5mcj9Bdm6xgQYBoTLfJ5BGP3PexddQFfqlYRx9056dOShVAAzR7m2McpzW
         B/tg0W+AWR4kdEDigCAjN5mDtH+R//DEXJ3/nyQdyue2VojYe30VBDDXlULW61mTEbsj
         LKPuTfmTDZg04OCA9hrV9D6FAZKf7C549CMLT0OUw+olyCeuyqHg7tQJ/vcwWYchPDWg
         RzsKBYWsRY9BWvELEy/HZ5hsslFIjlDugSEjVkiHGzg1G6nwcbT2D2fhxdcfwSMyehIr
         BBG2Q114tWgqDdVRLVr4nNkOYLx+n5WVl1Wyxj8TeGjA3r/lrH8OTUx2wNqcs+D2//ms
         s4Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788702; x=1797393502;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6f6PNWhtm0ARbZ4sndk61MYVZooIbXOTO4lxutuPVP8=;
        b=NCzDaccc6pSDZBCmuch4aG2dtDIpLfoXFHPTh7bQhYmNUymltf6Q0ylGu9f8TIAeyi
         DzalEO3f/A8WCCgPFt9frxVdXSAmAirxp6WqLcm0jQqxJV+CZKELVB3Fd7H7MTD9jyuM
         ElSN+abi3CHb3e1xLc2VP515q6+pEV2WVodI4V6PQvR5tUu1j2FbNrCbW3aAmnKCROOE
         XwmcDy0MxtGeT+Guzt3wRL8ZJbgWjR49N2VzXJL0gUuyWbAmgWc/Xi08XmxZzqNTh7qU
         LXyLk+Gqf6fwNwf4oSjpL+ln3HXMKxjQKvKREsTrrYlMECBxviVhmt1QCTLUkJRzYAjZ
         2t/g==
X-Forwarded-Encrypted: i=1; AL+hErEx1HEwpdgNtUml/G1mADJ1dG6uMvuakcb/ftMULeLELq4S/6gOsfYGEEDAyqk0lCcJ3TUcm6xoP/m6BDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWcRGAnzLGWYnepk003OkvPWemxeJgGo2clJk+SlwPc6K3fBqD
	hxXvAGxYbYH0BjiyGV/Xn0fcuqIjEFX0Xc9/Bj/luxi6qKGTY6vaY1gdVYUC9y8pLZlG3mCl+Aa
	bEyjohFieYAeD/PYqHCGC/rfgVw14J6Q=
X-Gm-Gg: AZFdTZf+N+fq2gn6GrbyXmcg0HhuBOIJm8CZqrig4ofTQuMtFmsNASv0q4Gcz6ZlJ/H
	BOENr3ZJzx5JvJnBSotOVKm0hQjdtjjUeKkH7qdemjoO8cFPLIMZuIkHjrGBxXWS5ZAl8/bJl0t
	6uSjiPQeh4D35i7Yf2WEbblkY2I1/rmGeoHB5kGBNYDPtxaSGLc5wDBanrEvZHRO31NDS1hSHQM
	Lk9vz/JPKHC8+5NqOyvauJg/3csNRmVfhhWzienTm/FOQkaJT/CknFLveiYwi6yi0mre+WiFFZY
	50SMXML8hwo5nfNf5jatCiOMXZk4XNNtO/mswg3IoKZgHmmAtuVv34/IkyBVKQsfcZrI1mQakGd
	Ywxp6IfirnMssQdLeRj5K43NRcMgwK6EdngxTHA==
X-Received: by 2002:a05:690e:1906:b0:67d:bb23:6312 with SMTP id
 956f58d0204a3-6802db0743cmr759655d50.33.1796788702421; Tue, 08 Dec 2026
 19:58:22 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208024238.1413089-1-jmaxwell37@gmail.com> <179678470348.3148.12969625267797208673@kernel.org>
In-Reply-To: <179678470348.3148.12969625267797208673@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Wed, 9 Dec 2026 14:57:46 +1100
X-Gm-Features: Aa3M54r9vSOXT_Gi1QKg6wE4obwszRBmW0DnuZicmr4zh-ceXwAGMbawufamChE
Message-ID: <CAGHK07ANOT5D3_TE9_x8LpqOmBcBbpb-DPEdMjpquFVxR2TB-g@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: netdev-bot+sashiko@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	dipayanroy@linux.microsoft.com, ernis@linux.microsoft.com, 
	longli@microsoft.com, gargaditya@linux.microsoft.com, 
	hamzamahfooz@linux.microsoft.com, linux-hyperv@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stephen@networkplumber.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'll respin v3 that checks for non-zero txq before modulo just to be safe.

pw-bot: cr

On Wed, Dec 9, 2026 at 1:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] net: mana: missing zero check on num_txq in mana_select_queue()
>
> --
>
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > @@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *n=
dev, struct sk_buff *skb,
> >  static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *=
skb,
> >                            struct net_device *sb_dev)
> >  {
> > +     int num_txq =3D READ_ONCE(ndev->real_num_tx_queues);
> >       int txq;
> >
> > -     if (ndev->real_num_tx_queues =3D=3D 1)
> > +     if (num_txq =3D=3D 1)
> >               return 0;
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> > -     if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> > +     if (txq < 0 || skb->ooo_okay || txq >=3D num_txq) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> > +     /* The queue was recorded by another device, which may
> > +      * have many more queues than this port, so wrap it
> > +      * into range like skb_tx_hash() does. Also take ethtool
> > +      * txq changes into account.
> > +      */
> > +     if (unlikely(txq >=3D num_txq))
> > +             txq %=3D num_txq;
> > +
> >       return txq;
> >  }
> >
>
> [Severity: High]
> Can num_txq be zero here? remove_queue_kobjects() sets
> dev->real_num_tx_queues to 0 during unregister_netdevice_many_notify(),
> before the synchronize_net() that follows it. netdev_core_pick_tx()
> only skips ndo_select_queue when real_num_tx_queues =3D=3D 1, so a value
> of 0 still reaches mana_select_queue().
>
> There seem to be at least two ways to get here in that window.
>
> On Azure, netvsc_select_queue() calls the VF's ndo_select_queue under
> rcu_read_lock() whenever vf_netdev is non-NULL.
> netvsc_unregister_vf() clears vf_netdev with RCU_INIT_POINTER() and
> does not wait for a grace period. A transmit on the synthetic device
> can therefore race with removal of the MANA VF. net_failover has the
> same shape.
>
> Separately, packet_snd() and tpacket_snd() hold a dev_hold()
> reference across sleeping allocations and then reach
> __dev_queue_xmit(), which picks the tx queue before it checks IFF_UP.
>
> With num_txq =3D=3D 0 the early return is skipped and the fallback arm
> produces a non-negative txq. txq >=3D num_txq is then always true, so
> txq %=3D num_txq divides by zero and oopses.
>
> Before this patch there was no division here, and
> netdev_cap_txqueue() quietly capped the bogus index. That makes this
> a regression introduced by the wrap.
>
> Would changing the early return to num_txq <=3D 1 be enough, or would
> you rather guard the modulo itself?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261208024238.1413089-1-jmaxwell37%40gmail.com
