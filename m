Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599616;
	b=mGVoXjy0+blo3QHypGSv+Rgdpd63NsCBdaUUE9Cmkicqgs95kwvJo7TVcOYicVh6APIe
	 toIvt7faeei3RZnnph+5RXtvo6WwVfaBYu1wA/Nh5m4Mqw3EquSKNYMTknqq3oXsJrYzP
	 gHc/+miY1Kvvh1wVRV1Ql8ZDHV4HtDF2qXPo2MI0VtN3uDLidzV19Gyv/4Wj0eWPQzaMD
	 i8aSp6NFhIyiq7T4PgH3nduTI9k3fg0g1oVjwI5nLCfrx+uTq8kXwdS7DYu8xOIj7gvrf
	 AOFWgszbcNxdy4mhFUAOIVQjSkHGs2ATyAPBr0FM9IERSvssS4OfXV386sNXMwBmqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5C+OKPF/+AfTvgRpSTVj67r6zA/y01d+dBACU+8gh9I=;
	b=bYKqBBxbho+/ejTRG6113YsMv7tlhywptBIOiE0ngK47UiEN6Od+/B+WklB4KnyOwGnK
	 qY2N4HJ5+INsuC7+msTQrL0kX3B6VMMUIPx9HdYFz0/AjeU2rmTnK0a4ClE0OSZBviPoz
	 tQ+J1b479XyssxSos9pbGi/bUYVZYsi/FwY6a9g+PL7ix/Kdt1cQilV2e6sL5c+xV37e9
	 xt1RndH3jM+TuXjbYxre1jLFf9NGmHCx3Ao0ap7d6G9QmTIFhFXx9cDVstj/qaDk7TZE9
	 O7Zm47dQjgt+kLYFNlZDBYaF4Ir8hO6wWae7zmtByBHsuNmJZlBmmdestjrZ2xOdsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orqdizsJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16CA606A31F
	for <linux-hyperv@vger.kernel.org>; Sun,  6 Dec 2026 23:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orqdizsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2F51F0092B;
	Sun,  6 Dec 2026 23:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599616;
	bh=5C+OKPF/+AfTvgRpSTVj67r6zA/y01d+dBACU+8gh9I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=orqdizsJEtCN8P1c1DbwpOFRVmOOaj/IIKZOfeS+U1/uw3uRelL73LHO+I4mjbH1T
	 9xjb8avMGF8FNzd76wUKeOuA2c38sEYmFSuL2WZawE3D77DMQiq3JgWjZpWZZ3jQy0
	 7DYSz4olujEUeDhZZiPa6xtHJLIDo1aJMcLeE6gkIGl64ZDw7xPDEzPxE3mRafBNez
	 mL4GFyPR/6lO/DQjOL4gLkZ3jw+Zy6mpnJwLQ8rHwHjREFSeOZ9M2JAHVNifOvw3+I
	 f3HuqFULRDM+ch+87aNVVXsyF1m2mUxqc64bDLrb5Q7pNM2TwlxIc+jDClqpkDm9ZP
	 Vuqb5GobcRj5Q==
Message-ID: <sashiko-outbox-253033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Drivers: hv: vmbus: free a channel once when its sysfs
 setup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261206230514.631151-1-julius@bairaktaris.de>
References: <20261206230514.631151-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:26:55 +0000
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hv: vmbus: UAF/double-free between vmbus_add_channel_work() and
  rescind
- [Medium] hv: vmbus: detaching channel before device release races with
  vmbus_match()
--

commit 6df15a4fcaaa062236cb6f19977c0778e0419ac3
Author: Julius Bairaktaris <julius@bairaktaris.de>

Drivers: hv: vmbus: free a channel once when its sysfs setup fails

This commit initializes channel->kobj in alloc_channel() so that
free_channel() drops the reference on every error path, and detaches
child_device_obj->channel on vmbus_device_register() failure so that
vmbus_device_release() does not also remove the channel.

> diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
> index c8330fffb138c..bfdd942caa88d 100644
> --- a/drivers/hv/vmbus_drv.c
> +++ b/drivers/hv/vmbus_drv.c

[ ... ]

> @@ -2218,7 +2226,12 @@ int vmbus_device_register(struct hv_device *child_=
device_obj)
>  	kset_unregister(child_device_obj->channels_kset);
> =20
>  err_dev_unregister:
> -	device_unregister(&child_device_obj->device);
> +	device_del(&child_device_obj->device);
> +
> +err_put_device:
> +	/* The caller frees the channel, vmbus_device_release() must not */
> +	child_device_obj->channel =3D NULL;
> +	put_device(&child_device_obj->device);
>  	return ret;
>  }

[Severity: High]
Can a concurrent host rescind race with vmbus_add_channel_work() on failure
and trigger a use-after-free or double free?

Once vmbus_process_offer() maps the relid and unlocks channel_mutex, a
concurrent CHANNELMSG_RESCIND_CHANNELOFFER can enter vmbus_onoffer_rescind(=
),
look up the channel, and wait in its msleep(1) loop on probe_done without
holding a kobject reference or rcu_read_lock().

CPU0                              CPU1
vmbus_add_channel_work()          vmbus_onoffer_rescind()
  vmbus_device_register() fails     relid2channel()
    hv_dev->channel =3D NULL          while (!probe_done) msleep(1)
    put_device() -> kfree(hv_dev)
  err_deq_chan:
    newchannel->probe_done =3D true
    list_del() / unmap_relid()
    free_channel() -> kfree_rcu()
                                    get_device(&channel->device_obj->device)
                                      <-- use-after-free on channel & hv_dev

On vmbus_device_register() failure, put_device() frees hv_dev while leaving
newchannel->device_obj dangling, and err_deq_chan wakes the rescind path and
frees newchannel without checking rescind_ref.  When vmbus_onoffer_rescind()
wakes, it can dereference both the freed channel and the dangling device_ob=
j.

Initializing channel->kobj in alloc_channel() also exposes this channel
use-after-free when vmbus_device_create() fails, where free_channel()
previously leaked the channel.

On a sub-channel vmbus_add_channel_kobj() failure, the waking
vmbus_onoffer_rescind() sees CHANNEL_OPEN_STATE and calls
hv_process_channel_removal() a second time, causing a double list_del(),
double relid release, and double free_channel().

[Severity: Medium]
Does clearing child_device_obj->channel and freeing the channel after
device_del() race with vmbus_match()?

After device_register() adds the device to hv_bus, a concurrent driver
registration or sysfs bind_store() can hold a device reference and call
vmbus_match() without device_lock() or rcu_read_lock().  Because
device_del() -> bus_remove_device() calls klist_del() rather than
klist_remove(), it returns without waiting for active bus iterators.

CPU0                              CPU1
vmbus_device_register()           __driver_attach() / bind_store()
  device_register()                 holds struct device ref
  kset_create_and_add() fails
  device_del() -> klist_del()
  child_device_obj->channel =3D NULL
  put_device() (ref > 0)
vmbus_add_channel_work()
  free_channel() -> kfree_rcu()
                                    vmbus_match()
                                      is_hvsock_channel(hv_dev->channel)
                                        <-- NULL deref or use-after-free

vmbus_match() unconditionally dereferences hv_dev->channel->offermsg in
is_hvsock_channel().  Reading NULL causes a NULL pointer dereference, and
reading the old pointer before the store can become a use-after-free once
free_channel() frees the channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206230514.6311=
51-1-julius@bairaktaris.de?part=3D1
