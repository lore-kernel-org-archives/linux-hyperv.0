Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796789890;
	b=S97OlIbLUdV0dnahchB4FoLrvTNqD19m9TjLjGSHs26WBxTFmCe11yFNKqg6OOBJX76Q
	 CbtGguC/F1DmZzwrQMtgthTKMDnFcJetpXFuCFo49otRcvsGO76RvkjbQoX1/bIRKsUAH
	 9XYHwra8GDwJ7XLqpXwQIduuf0JXinIu4TvBaFV7CoOzmkKxjFUcXl6IspjIlQtCLbNkz
	 Ox8aA+p1IFZLQk7MvdAu/dW5TTHvLNowlIvpz0EGoD0I354ZId7EYK2m5bE06e6JLb+eg
	 UJVoM7ky+ZBMhcoxqMvtTgMo9q16akLwNchxuoxlidif5s4FVNHnBaCh5J1qRiUZEIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
	b=HOV7w0qJ8LR95Blvi+oQArjrtjRbozDo6IdFqjsluZ+CrngkeKneXzsXwM8PYa698094
	 LBx/ZT/XR5eTVgne2DRJRcqh+lP6wGqN2cw+eJwsMZ9MCk5oos21Eand+4/u0LYa0gSUs
	 T2t4LH7FkQC/IeT/hzXgrdtqjMGL+WbKS1VCJqjHVpEqiUGW1KxYd9PNZLhRaivwIm4aj
	 S+TwrRzQPfIXm87JQkoKe2tx/ShHSUcSpxBudwI9QyJPloAv7DGGXkvkPEK6dJ4Q1vPze
	 n1UB1NsVAhKx4l3jTrC8d2nCpjgWuj4dCsBiH9feZbdaEA/Vl0+KF3HKkhu+I+IxV3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNYmaSqC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D648606A320
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 04:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D648606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNYmaSqC
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67c58f18765so337408d50.1
        for <linux-hyperv@vger.kernel.org>; Tue, 08 Dec 2026 20:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796789888; cv=none;
        d=google.com; s=arc-20260327;
        b=JbAdQzqbGUB0dDn6hhykr9QJF05JSKQx9NJefA7Eh6783n7gh4fUUja9JeCOGA233P
         ffTVUCXajCFHmRCHhBVeFxtmbsZHifytK55zbQUVP1E9ORTFzZPsFczjK8XT2NZvzfRv
         WPCBS9Rd771k57ZyUmYa55/LD9YSuqPq7sY2th1aqPkikgHIDV6YeoPghF/VLqYd8MZM
         vs3NnZuOtRX8aokSPOBOr0us75+3/gziJzAM8DV1A8dkfLs9KEYBWkcaXoqkRxlhhbT4
         qwAI2B8u5Y+jD8m5fgkWODOxTHhfGfUBx2VeGVvzQrStIGjywJpyrYuZz1qjb/uwv3Pi
         s/Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        fh=Bl3YNBs0nG09PAxDA4B3LYUoTmWwtEhpYRk1j+W7Yow=;
        b=ZEAU0ci1OsjHdUiazDHPFLXlFmr1lsj01alsFssLCLrPZTq4IZqE6NSvv8LFv8uMfy
         sgHHOtwYYjBNqQ74bkleJ48KP/U//0qlif4bb24oPxED19HhSwl304SPpxtx0Wz/DDuX
         63H9DZETNS5Hc/+Y6xzeBQiN1HQtR7JvYghMDK/i9wy7P1RhaDiSk7o1Z3ywGim6/ArX
         qFGHsMdfR5dwG+k5OSW/ABSl38CD3bYuXgTgrswJedSp2vQsf6m3pk+RJsJtB9pJUkZE
         pMxB/e+tFJEeh2ZXVkTSPnaQXFbiQBt+tFqH4IYwvU+rpbCawRVYhV9ymbRpP6r/B+BQ
         SuyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789888; x=1797394688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        b=cNYmaSqC+0rzn/ZGTDULSfDZmHzBtvcGYJuswhtvbH/MMKHLV4q9Z1UCSH/S7ur06y
         kLJtBwP5FC2MGtO+XFQFhnOySkZD8V8yb0LyTm6CqT0UnimfJL+gL/cETqByjb5Qeg+b
         42JAEkUrnXql7p8w5eJ+dpTRxrbcJVguYiksJ86IYYxoW0VoQLLmphqfQQwq9o/bjyar
         18l0d1IAwwuGRXffyKDjx+MMvmy0AjxnZuR99LdBGJSuQsdq3nGz+hFtziwpY7PqA5bm
         gEpl6RWJjwBIe9a6hwR0aZsqEiwSVuFdvmTptWeBHJlp/DmIh6+fff0YU7WnZB8lnfB7
         hjCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789888; x=1797394688;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CghoPSbJ4YjrSzQy+9lj3x2/HDJDtpoEV1OkdQEnC6M=;
        b=hK07DOdMzv9ReEl5/c13+e+as4Qi8DheZUzl1muOUjoxETJIb6EX5j7bzOmkTz1/AL
         rqGquABgg58icG8S1UfppxoRTuKWbSWpkADOlXctftS4Wm4i3He2ETkmj1lvL/NjZ4Ex
         2E1nF6ZOl1u0c2nUuvfCi44Feuu6ebchniV1NReE8///UDqJc1qFf6kNGfD/jvDWFc83
         w40qOiyvvEfvDf4h5NXLftOmeQvQxFC5xym3IgGn8NRO14DlpI6tJL/Ix7ur0Votraow
         CqMFRBPemDS/YsmwT9brvTy06nTw715wS8kO4CfVfTu61SmCVRoRw67V8bI1oXpNWAly
         vgjQ==
X-Forwarded-Encrypted: i=1; AL+hErHNe/dOuZ+L3vqIJ61Kx1E4+iaxilbFuXecpRoOUphR7GgAMqmSu9mYkVOkjbKfGVXo/8fBithqwd7m+l4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ensxQj+9AeHVu+P0h30Aw9EeR47CHD0soficbRLo/NecqZir
	awTKznIGnnM4wOpu89E40oqg0HtE9pu17VLPIIQYLeKvrVY8ST9o9jo3H4jxATA8u7oITeHcn4N
	x2gje8KbGIaJ6BWURkbbaqmS5Rhn7kuc=
X-Gm-Gg: AZFdTZcja+ycYpFwwTxfo2lFvRgJP2KOLuozCYVORiImTuzkUwiJyojrmgP0/krlyCF
	Fu+YaYqmClcokNZnr29yCNmq64dMTEDuFT1jmr+5WnjbchxKHw75WH3Sw+7ZQ6FRQHUQQwY5yo9
	d1CAffDaO7Dqi7nJmKQR2mOek2F1Q2D8zl4r3GexEq16gj4BHtWmCQrD/Ypb+RzNyy2vIf8zrr7
	4Ee5Ry4Q4WcVXlxL84JlHQYQZaMvu1LHyAwGdUS5g6IbWXk8Y4WOcIXizslSYdJfrRs0dBePY7X
	euf7kHADQjdMPbSBqRACWBgj6OBZeLQ7oTCqAD4ySv9TO018jM3HrrP587DkbwR7Zb3e9imrhNS
	HaBnA3s4GHAUyg8AOdyvBRb1hTtiQ6OLMkxZC6A==
X-Received: by 2002:a05:690e:4147:b0:67d:c50e:5686 with SMTP id
 956f58d0204a3-6802da5a50fmr416707d50.32.1796789888396; Tue, 08 Dec 2026
 20:18:08 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208024238.1413089-1-jmaxwell37@gmail.com> <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
In-Reply-To: <5ea041e3-6dea-4ff2-ac73-224df9857661-hamza@kernel.org>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Wed, 9 Dec 2026 15:17:32 +1100
X-Gm-Features: Aa3M54oK515GtZ9WufAzkfHg19cjoGT6zGetHlQO4baQUBWyQpwiE6gpn_4b67U
Message-ID: <CAGHK07BwCW-kVkQ6yS=hyGZFwAXKPgudxoVsEXSHxsR+i2iOBA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
To: Hamza Mahfooz <hamza@kernel.org>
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

On Wed, Dec 9, 2026 at 2:12=E2=80=AFAM Hamza Mahfooz <hamza@kernel.org> wro=
te:
>
> On Tue, Dec 08, 2026 at 01:42:38PM +1100, Jon Maxwell wrote:
> > mana_select_queue() falls back to the RX queue recorded in the skb when
> > the socket-cached TX queue is unusable:
> >
> >       txq =3D sk_tx_queue_get(skb->sk);
> >
> >       if (txq < 0 || skb->ooo_okay || txq >=3D ndev->real_num_tx_queues=
) {
> >               if (skb_rx_queue_recorded(skb))
> >                       txq =3D skb_get_rx_queue(skb);
> >               else
> >                       txq =3D mana_get_tx_queue(ndev, skb, txq);
> >       }
> >
> >       return txq;
> >
> > The bounds check only decides whether the socket-cached value has to be
> > recomputed; it does not validate the value that is returned.  The
> > recorded RX queue belongs to whichever device the skb was received on,
> > so when a packet is forwarded from an interface with more queues than
> > the MANA port has, an out of range index is returned and
> > netdev_core_pick_tx() complains:
> >
> >   enPX selects TX queue 43, but real number of TX queues is 32
> >   enPX selects TX queue 42, but real number of TX queues is 32
> >   enPX selects TX queue 33, but real number of TX queues is 32
> >
> > netdev_cap_txqueue() then forces every one of those packets onto TX
> > queue 0, so besides the log spam all affected flows collapse onto a
> > single queue.
> >
> > This is easy to hit when traffic is forwarded out of a MANA port.
> > Other devices may size their queues differently and end up with more
> > TX queues than the MANA port has, so the index recorded on receive is
> > out of range by the time it reaches the MANA transmit path.
> >
> > Wrap the queue into range, the same thing the generic path does in
> > skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.
> >
> > Clamp after the whole block rather than only in the recorded-queue arm,
> > in case mana_get_tx_queue() returns a txq greater than num_txq.
> >
> > Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Netwo=
rk Adapter (MANA)")
> > Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
>
> This looks good to me, but it really should Cc: stable and target the net=
 tree,
> with that addressed:
>
> Reviewed-by: Hamza Mahfooz <hamza@kernel.org>
>

Thanks for the review I'll send v3 to the net tree and cc stable.

> > ---
> > v2:
> > - Make comment accurate for current kernel revision
> > - Snapshot real_num_tx_queues into a local, so the bounds check
> >   and the wrap can't see different values if ethtool changes the
> >   queue count underneath us
> > - Wrap after the whole block rather than in the recorded-queue
> >   arm, so the mana_get_tx_queue() path is covered too
> > ---
> >  drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
> >  1 file changed, 11 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/ne=
t/ethernet/microsoft/mana/mana_en.c
> > index 95bf153c3e1a..937a2d356a66 100644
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
> > --
> > 2.56.1
