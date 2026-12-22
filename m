Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906837;
	b=yLsVvjj3RYUrsboKgNrLR++RJ8V68vUs+TO53SUDdUjq7XXH7ZJ4Eg72r/5gMxRUwSuO
	 Cgk5FijNOVzTc2j++ElLeFZM7pI/4yZVEaBvSI0oki/H/Eb7LD7f6U/2jxLvrQkUyrosk
	 c9M+e1jerxWFfZyT3ZXcq5NT3bAUE+qgQeoSMrBHC8ZoGcsPnTl8urqrcFCcmf44tocHY
	 kl0dudGCK6kPpJHowGPL448QJMANLvvaQ5w0Czl2m9DK48PrE3G/6osiSPhEWXCWfCY9h
	 OxmZJoQ2I6mZ+0JjbOC80zhRPP/Br55dxeZL9zI3kG/ko5SmAzG0b2zAfgljembZo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BVJtsPMhL+RxZpi5S8qIWejDIPpBx4KSa9wiS9oepyQ=;
	b=Xq66EK/h9GQRcRsnNsM78HheptmYXz0kQvZwYJma06uJDFVy/VTovKtR9XVsGGsrH+hT
	 2rXkfqHsL5ldsrxkMn7Z2PjpHQkwWqdj0I8oDVf8JngJuOiHczt/8uPdcJuljgBI7QKE0
	 lVe/nrj3Tr3X2/0WMobyVR3YoPvzj9mNpcrftBg42EukrCWwee+8VK0RYNahJw4SkJgha
	 lgC7ore3ExdG55etdhcOcMCXl5WAEVU3aVrpeFaq3360HiChLTajbYX/Vxkd4ollunEfd
	 Yx+NKgzs/jCiBVUoVK/zmD1k1sV2bL8x8vHhRk2HQQiRTQdxYL8SE4zT1Mov36Y/Qpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hwaKmo/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF6B606A31A
	for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 02:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwaKmo/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6712D1F000D9;
	Tue, 22 Dec 2026 02:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906837;
	bh=BVJtsPMhL+RxZpi5S8qIWejDIPpBx4KSa9wiS9oepyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hwaKmo/Vcf2Av2RzKLx+K7Mprz76q/hbD8M9N/jN1rz6/6U8e1ySatupgBpUMY31N
	 0fUHoScmyw/bJFK931N6aitBktLn3p6cGZQZ8ZU3fTtfl2IEK+e5R4BpY0m/6cDNsY
	 h3u9i+er/YKSsbWh+RTsqGq4ha/KNqel2uc/HDM5cMZcznsutEQhOeQ5ENdpFx4jVr
	 pKvDvgtKgjHrTKdzljF/qev/N0fcwpZPwDVEIIfTrvXRg/SHKl2+oPhcjahuK4jm/q
	 oJ6r134tbZAlGvlfhWOMvuD+m0WachX2MWXodZn7rWUrraJEN5aoDEz+Wx+u/Rmgt5
	 vZMrSj86CZzTA==
Message-ID: <sashiko-outbox-283630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hv_balloon: Disable the channel callback while removing
 the device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261222021952.1156521-2-oss.patchbox@gmail.com>
References: <20261222021952.1156521-2-oss.patchbox@gmail.com>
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
Date: Tue, 22 Dec 2026 02:33:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hv_balloon: tasklet_disable() across sleeps in
  balloon_remove() causes spin
--

commit cc8276a618ecf99e3a6795daf40b3815e76e22da
Author: Yuho Choi <oss.patchbox@gmail.com>

hv_balloon: Disable the channel callback while removing the device

This commit disables and re-enables the VMBus channel callback tasklet
in balloon_remove() around cancelling the balloon and hot-add work and
closing the channel.

> diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
> index 39c1b793a8934..1f4ba43767f98 100644
> --- a/drivers/hv/hv_balloon.c
> +++ b/drivers/hv/hv_balloon.c
> @@ -2017,6 +2017,8 @@ static void balloon_remove(struct hv_device *dev)
> =20
>  	hv_balloon_debugfs_exit(dm);
> =20
> +	tasklet_disable(&dev->channel->callback_event);
> +
>  	cancel_work_sync(&dm->balloon_wrk.wrk);
>  	cancel_work_sync(&dm->ha_wrk.wrk);
> =20
> @@ -2036,6 +2038,8 @@ static void balloon_remove(struct hv_device *dev)
>  #endif
>  	}
> =20
> +	tasklet_enable(&dev->channel->callback_event);

[Severity: Medium]
Can holding tasklet_disable(&dev->channel->callback_event) across
sleeping teardown cause ksoftirqd to busy-spin at 100% CPU?

Between tasklet_disable() and vmbus_close(), channel->onchannel_callback
remains set while balloon_remove() blocks in multi-second sleeps such as
cancel_work_sync(&dm->ha_wrk.wrk) waiting on hv_mem_hot_add() (up to 5s
per memory chunk).

If a host interrupt arrives on the balloon channel in that window,
vmbus_chan_sched() schedules the disabled tasklet.  tasklet_action_common()
then re-enqueues it and re-raises TASKLET_SOFTIRQ in a loop, pinning
ksoftirqd at 100% CPU until tasklet_enable() runs after vmbus_close().

Setting a stopping flag or clearing the callback (as
vmbus_reset_channel_cb() does) under a brief non-sleeping
tasklet_disable()/tasklet_enable() pair before cancel_work_sync() would
avoid the spin while still preventing work from being requeued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222021952.1156=
521-2-oss.patchbox@gmail.com?part=3D1
