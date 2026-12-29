Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798537434;
	b=uQ3/WheMgRfVsDcaboglPkdzzCVaUioj38CJcElXVk8KrIXL6yfDQlnafqop8IgokFun
	 STIckvCSUJlGPEvnF6rjX3ThVck3BfPJc7XJTLCHNgDWlusmMsoX8oB7QGqSPqjZ3/t4O
	 XjjvuZk/+d3B0ZWmz56nnH7ZhIAGVNAz9tn0stemG8eqlkenji3RE/rh7nPHSvSX3dU54
	 W7Xx+PziwQWo1O6J8rP8tKMJyRyNZLR9hpgzTD6ltvrVRsB+3t33jspCMccmagbvo+Pg0
	 MxgQ7LcixjQK7E5f72xi0uLuGMK7CNTRxyUV8IHFTDPZ80kBy/WFTe85RqP8amxMAlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
	b=GIsZrsr/2M7N+rxuF1YK5gt5paQ5Z3PUCncpcg7zLt4+RpyY/wpKnOaqetVdxtrLXHZu
	 g5WE8y9T12TkOZ4kOavLYx8dquVCLziek7J6qxMLF9d2C42nW89W8eNdFo5FDJcnmKSti
	 N1HcCLQc6PHq7HMD6We3gq7MGzO0zGgOOhEM5Y/UyoYpXuqKpIVw8NyXcfDUo62erK9Nb
	 XzHUkJp2wF1yTxg5NYthfDSVP7TsUMOAUqDXmHPwus3xt9+wHbuHOaizzEL4EzsQ1uwK2
	 DmAaQ7G4XM8/xLzxC+tX6f4iFXlbW0E49rJ+BX0bmbLZbBqfwospM9O4BkrOvqGIr6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlR84J70;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B3606A31F
	for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 09:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlR84J70
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf2a5f3a45so1417125e9.1
        for <linux-hyperv@vger.kernel.org>; Tue, 29 Dec 2026 01:43:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798537432; cv=none;
        d=google.com; s=arc-20260327;
        b=pUlufd2FefsjKLrChaQO92Ql0yzouHjREvfZyvjyvg275Zs5NWq9Sa3TwcqgSmvLcu
         /NhsSLC4l7Qzy7Mk4VBr6UwHoNjYMNGucji+aeDljJdKweFHDwfy7/QEqkv3SA/d+PxT
         hAVmvz4Cka8sfQm3nTViahN0CdDVwmCAuzH++Hy695XNU+1WCzn2Sf+4hQbefvABPvLc
         V5JmoJeqVj5NzEvUFsiwHaYq9qDMNHPtMVdRw1SG84/Or8ISaWZDKzsYj7TcpMHfaJle
         RINMsUcS5Krj6nYqXA0A6KCOgPBpdpbIcRDdqJH7MQf5LjI0i3+T+R6FMB7C9eRaANNR
         Ovlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
        fh=9+f6n8ko0B19CmVs/opVjmvYT1hDSZGyqkL2CpmRgZ4=;
        b=l2ZMRHbBTQZGuaxWs6W4zhj128m9Fd7mTppSPwfYb+ZR+61e8oO92YGHgUtbwmUdYP
         0dOo4qmus+/Xt+iDFdGTbYJrzP0/i44VWVXMlGS/wS8kgsm8CGGQYjX7nm9UMthuCmLR
         E3T9wyz/fWlql1XDMou+AE+h3XUf5JDioJJDYMEvPdtC49JRgVbyjSevHZr7UpXno9fS
         56VHL8FD0WxrNn6JTBO9RM3owJ6Xv5pZgbSfJhlItZBYScEcS0oPWgzJgnmLOycP8K0d
         TYzm8XMwXPQZMtukdIZM/PVQ9TPoqpRTauWX1TkG5pOqDmOb7eojmGEP8HDvEEwuhiYo
         sbMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537432; x=1799142232; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
        b=SlR84J70B8RNzccA5xa5JUUFdDf/ldfsf2XlqjBPM7T8q0+0ZxXeSY47+/NONoDQkq
         HPYAP9T/Ga57xarBJ3cEN10YCg80StoVD+AYEHfrGznhxDW0QDggWs2xOCfCa9vLVe4H
         H9d8XDXFGQE/gQ7fo8yNd3DcMs11tUPPBlIr5uiWy7lZ50YpO8dhlqJElNnVlstpUmid
         lfIkCIDgcy/FHKCJCqy95yDJwIn8T5P3fvnrHm7Vo5TxQcaKqRTgVBxrtbBxFiPPglSU
         h+UW0SFoxstReF8MRKpccI9wD5PJuclbUlvImYeXNuuLxNIS7IQuvKibgK5Y6nxcL+4t
         a5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537432; x=1799142232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
        b=K2Jjq0JwwqpszwoV7OIQ1Y18iniYkuSXRAwVldqJpjxp0ZATPgUpWOXJzFr0nTx39I
         dkK2bG9ESRvW8ZvnpP6VKhgj/zG7h5UsgoNZgFJv0EV0Y3ZDyB41acKixoS3twGpCGFy
         QwZ51IvX1w+W+wsJLD2NXzQOYyJ6XesBgOlRP0ivQ69fxbxV2O+epI11wvJio/Y9jY/b
         O0D6LQCrnTBYDcBQ1fIP4L9vZGo4jxBd26YZGygZWpE7Rvnx9JxMe7N5tp7NQ5TdHDiO
         pObUgk44qj3mc0CRwoldAFR4UkQy+GayzWi2lw6RExWkUSalbCgE3YLL+Z/a4kM33fnZ
         ShKQ==
X-Forwarded-Encrypted: i=1; AL+hErEaVtDHZ7HzW/Ws6xapKvWP9vAbsnn8zI+iSJz4AO+SAUlZ35U0jpsp804fygJjxF8iSqlDrTGCpeHMzpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJS2ystOiGEgwxIeWqzY3RxdEMmha7fHVXDSVar1ampYMktJbR
	jGX8YQsHVo2yE8zGHQA+2i8gtHK+tgrnW2He+4tTObZ/fK+pZSus4Is85Efo0BvF8HjHzUxNwsm
	YQfOu6yhd/GH7M/sQPnzIGjtY1sbwUy8y19r8hSHmJR8n
X-Gm-Gg: AZFdTZdCxVJx551mQiaV0yP2mXqfNGEOwDnGC+gGy9o1O22+hdMGrov/twDz2Gv/sSl
	dgg+wp47sTJ59Mg9DbtmMY+Gjn8IYIy1Nd4aTMnD4tLL9PIiAuwBZosBxTAeAnjB3pSKtQy7OHf
	cWyhF9FVhwqLfdChgOsFa4NGz0CWsuanaE4nA8g7qr1uxmhFLLVsdz54b3ePrDYbhIR9HsDrABD
	OZeDjDMgnsrK6+WWgMMhWQ7uqfEgLWSV74Bfnsf+IRECSAC+Jr1ljzyk8twe0Hk6aYOms+Ss9iK
	CvEcgrLtPjii9aWjhkeont6mUgQxdj0qRTn59qzEG8thHFfLNX/c5UwcLPzSVJXdjmzeHJo1dCO
	LmIoJDwv8clpM/yQIBCz/2gG9maFpyiwJTd4hVkKFgNbkWHOSWS/3tcN2JeQ=
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id
 5b1f17b1804b1-4bdcf89498fmr233808915e9.2.1798537432302; Tue, 29 Dec 2026
 01:43:52 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229051722.47042-1-ziyuzhang201@gmail.com> <fc514791-b868-4747-a27b-fac9c3079981@linux.microsoft.com>
In-Reply-To: <fc514791-b868-4747-a27b-fac9c3079981@linux.microsoft.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Tue, 29 Dec 2026 17:43:40 +0800
X-Gm-Features: Aa3M54qGdJo1l1xE2IH6mb-lV4_BHP3opGGJIDkZM7OCFlxQnZVBO4d7lZdpxLw
Message-ID: <CACPoYJxcpki3Bo3hK-giQsDsVH9DsGcsgxxubk=x95zcVEMTCA@mail.gmail.com>
Subject: Re: [PATCH] Drivers: hv: vmbus: Avoid channel_mutex deadlock during
 GPADL teardown
To: Naman Jain <namjain@linux.microsoft.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"K . Y . Srinivasan" <kys@microsoft.com>, linux-hyperv@vger.kernel.org, 
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 17:32, Naman Jain <namjain@linux.microsoft.com> wrote:
>
>
>
> On 12/29/2026 10:47 AM, Ziyu Zhang wrote:
> > vmbus_disconnect_ring() holds channel_mutex while waiting for
> > CHANNELMSG_GPADL_TORNDOWN. If the host rescinds the channel instead,
> > vmbus_rescind_cleanup() must wake the waiter, but the rescind handler
> > first needs channel_mutex, resulting in a deadlock:
> >
> >    vmbus_disconnect_ring           vmbus_onoffer_rescind
> >    ---------------------           ---------------------
> >    mutex_lock(&channel_mutex)
> >    vmbus_close_internal()
> >      vmbus_teardown_gpadl()
> >        wait_for_completion(
> >            &info->waitevent)
> >                                    mutex_lock(&channel_mutex) /* blocks */
> >                                    ...
> >                                    vmbus_rescind_cleanup()    /* never */
> >
> > send_modifychannel_with_ack() already drops channel_mutex across its
> > wait on info->waitevent for the same reason.
> >
> > Add CHANNEL_CLOSING_STATE and set channel->state to it before sending
> > Drop channel_mutex around vmbus_teardown_gpadl(). Introduce
> > CHANNEL_CLOSING_STATE to prevent CPU reassignment and concurrent
> > sub-channel removal while the mutex is dropped. Wait for any
> > in-progress sub-channel rescind before finishing close, and use
> > complete_all() to allow repeated waits on rescind_event.
> >
> > Fixes: 192b2d78722f ("Drivers: hv: vmbus: Fix bugs in rescind handling")
> > Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> Hi,
> Please check [1] as this has similar fixes you are proposing here. You
> can also test this and share your feedback on the thread.
>
> [1]:
> https://lore.kernel.org/linux-hyperv/20261222125904.95118-1-ernis@linux.microsoft.com/
>
>
> Regards,
> Naman

Hi Naman,

Thanks for your review. I checked Erni's v2 series and see that patches
3 and 4 already address this exact deadlock as part of a much more
comprehensive fix.

Please drop my patch. I will take a closer look at Erni's patches and
share any feedback directly on that thread.

Regards,
Ziyu

>
