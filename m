Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030778;
	b=eu+djKeCqIW3oR2CkqGY+cNdNHvGuxsFvdOaZj/auy/QFsHRbN1MDV5RNCDibibvs/Ag
	 XetC0Nu5jD6sdGRloFC2tPYbprrncayNB/dKK/6kBgBi9Km2J7gBDOTpo4R1vHboN7PsO
	 g4/GUnlivnWqIQ0NnqD6Y+TyKXhRLsF/b39WxK59+3N8Y3FQUcVlHdoaDqVgAsI87gcFi
	 RRgaf/BKmUz9H5gTcdSXYNUt1uCcNmsYvWDZF7VV3AzizkmudiaQsa7lzM02ozdOsgqRt
	 jtaHe6EvbFf9p0ocjhxfqiMEK7QvO2wPytoJ3sY+Jl8L9aAJhK2SvzCgMUMV75Z7Qeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7VoPCRxCRsdrUoeexAUzsoEM1LvrSRNvG9P9sHQFHwE=;
	b=TQxu4eaEUNmQ5+uwOWF6pbSxdo39tbu1m9pteV030elR9lnnIB7+RsfxDGlqBOLpbVGW
	 lfS3jRBRYKBIiOPfx/b+1jDc5i3XTzf/JDaLczmED34I3fxRTgkxVDSW7FP37h2ViW14f
	 4xZCLruxfEdEpdcRaEylzD6PnIGGrcXY8OFFpMrYv9mwNnwXLjhyycQUKxVZJmgSVDPCd
	 A7oSC2iytfh8jrXvlKermYlCVloK6TgygMFpCrlghwPaq+VkyXKAPc1ZGbksVNgc5xNHk
	 RWmBtu0vAnRFXBtRk+VgHIuERiJ40/uHDyQuu56Isy9vPK8K+xHiCkqf5JS4kBfBJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9ViHvWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D129A606A68C
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 12:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9ViHvWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994C11F008B0;
	Wed, 23 Dec 2026 12:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030778;
	bh=7VoPCRxCRsdrUoeexAUzsoEM1LvrSRNvG9P9sHQFHwE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Y9ViHvWNOmn7oiUg6/9KDXnZpiG9ePynYSK5ETUODiuwqizXrmZ2IyTE9caPs4XZn
	 WBZljymCfGM+FvXcE0D/U2V7Lcn0hOfpVCUfV1CogDUg+qKkz9qCz0vLXYOQYljXyS
	 xKusBJM7iJHXKAU2UGM2mvynHUTOIT7jkHIPmjjtOlDT+dvrxEtXZclC7V8PDv2uKN
	 wB8CiMewXKyjTe4kq8MWtxuG7Ot63YUR5RA9wIBN6W6k5In53EbELPbWiCCWGq08r6
	 ob/62myMcec/EUtQaK8CFw/L2HO/bnUp58mkq4y2bu/wUfwL66oT8Kfuo+0WrkY/qG
	 KgTk0u2pLZAsA==
Message-ID: <sashiko-outbox-286186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] Drivers: hv: vmbus: allow rescind messages to be
 handled concurrently
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261222125904.95118-5-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-5-ernis@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] hv: vmbus: !dev->channels_kset check rejects subchannels during
  probe
- [High] hv: vmbus: UAF of hv_device on device_register() failure
- [Medium] hv: vmbus: RTNL deadlock on vmbus_device_register() error
  path
--

commit ca4475b22b3a465a972a123116b1740eb2245cc1
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

Drivers: hv: vmbus: allow rescind messages to be handled concurrently

This patch switches the VMBus rescind workqueue to an unbound workqueue
with the default concurrency limit so rescind workers for independent
devices do not block each other.  It also holds a reference on the primary
channel until subchannels are released, adds sc_lock to serialize
subchannel setup against device teardown, and drops channel_mutex during
vmbus_teardown_gpadl() using CHANNEL_CLOSING_STATE.

> diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
> index 7968f3c3dede8..b91117b1b56e4 100644
> --- a/drivers/hv/channel_mgmt.c
> +++ b/drivers/hv/channel_mgmt.c

[ ... ]

> @@ -538,13 +537,22 @@ static void vmbus_add_channel_work(struct work_stru=
ct *work)
> =20
>  	if (primary_channel !=3D NULL) {
>  		/* newchannel is a sub-channel. */
> -		struct hv_device *dev =3D primary_channel->device_obj;
> -
> -		if (vmbus_add_channel_kobj(dev, newchannel))
> +		void (*sc_cr_cb)(struct vmbus_channel *new_sc);
> +		struct hv_device *dev;
> +
> +		down_read(&primary_channel->sc_lock);
> +		dev =3D primary_channel->device_obj;
> +		if (primary_channel->sc_creation_stopped || !dev ||
> +		    !dev->channels_kset ||
> +		    vmbus_add_channel_kobj(dev, newchannel)) {
> +			up_read(&primary_channel->sc_lock);
>  			goto err_deq_chan;
> +		}
> =20
> -		if (primary_channel->sc_creation_callback !=3D NULL)
> -			primary_channel->sc_creation_callback(newchannel);
> +		sc_cr_cb =3D READ_ONCE(primary_channel->sc_creation_callback);
> +		if (sc_cr_cb)
> +			sc_cr_cb(newchannel);
> +		up_read(&primary_channel->sc_lock);
> =20
>  		/* Pair with smp_load_acquire() in vmbus_onoffer_rescind(). */
>  		smp_store_release(&newchannel->probe_done, true);

[Severity: High]
Can the new !dev->channels_kset check reject subchannels requested during
driver probe and deadlock hv_netvsc on rtnl_lock()?

vmbus_device_register() runs device_register() before creating
channels_kset via kset_create_and_add().  During device_register(),
netvsc_probe() schedules subchan_work and releases rtnl_lock(), allowing
netvsc_subchan_work() -> rndis_set_subchannel() to request subchannels
and wait for open_chn =3D=3D num_chn while holding rtnl_lock().

Previously, vmbus_add_channel_kobj() succeeded even with a NULL kset, so
netvsc_sc_open() still ran.  With !dev->channels_kset, any subchannel
offer processed before kset_create_and_add() completes is dropped via
err_deq_chan without calling sc_cr_cb(), leaving rndis_set_subchannel()
hung forever with rtnl_lock() held (and silently losing requested
subchannels in hv_storvsc).

[ ... ]

> diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
> index 87cc9940d65c6..8862381ae8145 100644
> --- a/drivers/hv/vmbus_drv.c
> +++ b/drivers/hv/vmbus_drv.c

[ ... ]

> @@ -2217,9 +2220,11 @@ int vmbus_device_register(struct hv_device *child_=
device_obj)
>  	return 0;
> =20
>  err_kset_unregister:
> -	kset_unregister(child_device_obj->channels_kset);
> -
>  err_dev_unregister:
> +	down_write(&child_device_obj->channel->sc_lock);
> +	child_device_obj->channel->sc_creation_stopped =3D true;
> +	up_write(&child_device_obj->channel->sc_lock);
> +	kset_unregister(child_device_obj->channels_kset);
>  	device_del(&child_device_obj->device);
>  	return ret;
>  }

[Severity: High]
Does returning early when device_register() fails leave a use-after-free
of hv_device in vmbus_add_channel_work()?

vmbus_process_offer() links the primary channel into chn_list before
queueing add_channel_work, so a subchannel offer can run on
handle_sub_chan_wq while vmbus_device_register() is still running.  If
device_register() fails (for example with -EEXIST on a duplicate
if_instance from an untrusted host in a confidential guest),
vmbus_device_register() returns without taking sc_lock or setting
sc_creation_stopped:

handle_primary_chan_wq              handle_sub_chan_wq
vmbus_add_channel_work()
  newchannel->device_obj =3D ...
  vmbus_device_register()
    device_register() -> err
    return err  /* no sc_lock */
                                    vmbus_add_channel_work()
                                      down_read(&primary->sc_lock)
                                      dev =3D primary->device_obj
err_deq_chan:
  newchannel->device_obj =3D NULL
  put_device(&device_obj->device)
    vmbus_device_release()
      kfree(hv_dev)
                                      !dev->channels_kset  <-- use-after-fr=
ee

Taking sc_lock and setting sc_creation_stopped before clearing
newchannel->device_obj and calling put_device() in err_deq_chan would
close this window.

[Severity: Medium]
Can setting sc_creation_stopped before device_del() deadlock on
rtnl_lock() if kset_create_and_add() or vmbus_add_channel_kobj() fails?

After device_register() runs netvsc_probe(), netvsc_subchan_work() can
acquire rtnl_lock() and wait in rndis_set_subchannel() for subchannels
to open:

handle_primary_chan_wq              netvsc_subchan_work
vmbus_device_register()
  device_register()
    netvsc_probe()
      schedule_work(subchan_work)
                                    rtnl_lock()
                                    rndis_set_subchannel()
                                      wait_event(subchan_open, ...)
  kset_create_and_add() -> NULL
  sc_creation_stopped =3D true
  device_del()
    netvsc_remove()
      rtnl_lock()  <-- blocks
                                      /* sc_cr_cb skipped, never wakes */

Because sc_creation_stopped prevents vmbus_add_channel_work() from
calling netvsc_sc_open() and channel->rescind remains false,
rndis_set_subchannel() waits forever holding rtnl_lock() while
device_del() -> netvsc_remove() blocks waiting for rtnl_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125904.9511=
8-1-ernis@linux.microsoft.com?part=3D4
