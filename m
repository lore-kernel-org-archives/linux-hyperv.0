Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709934;
	b=UTsEjNp3J6YZuHw1V51UstAFm/WKnWYkREAYrivRrbDBqXcpbahBpSNeBhghPoPP9Zfr
	 gvbw0FoQUTsWebqoNomD8caRFT9TQ6Lm8Gvm6hupc8ETkCkfvB8jKzlrt3FxjSjwa1nak
	 vz4sZ9vofIi9esUOe9BNUePTsOEA6Y04aQjXVYGZ0Nv/ndLA2jaPsgVp3Yc+AcYr1CXrG
	 NtAjzDHlRZ81AQK4RqrYnyPu2LMo8cznv6FBqQ0BZ8Bs6IPC2/tij4jQpZyh68/GA6lkB
	 LW8woR70jhrwP7CNePqSD6RO+UB9f0zARjoGKq/zhKKyErtIS2lOrrm+t78ovNTEtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AMjKrlNGthU/A5RMMOL4G/pIcWMABnab8hVDV+zBC64=;
	b=LMB9igjqpkJe9RbyBMA7YhmvTYjSMCmqcNw2LdbsQa82hZ/c3U0F8EEAi4/S1R9Lz0Dr
	 jkPd9Ehqb4fKPwq/jWtotSFxynBHe1ZO1qHPspBnvCTj/WZ8FesZXZaTl0uyGaEUq2e8j
	 Orpjlf04ysUrbX2W441TVMLS8oLdWlr5dOjUmG4IXGjMnCPxvVjFo0MYJKOAqFwuzfAS3
	 wEf0P7//wxxGBvne7VnaSz6UvUFYmtAd5QaqS4hpH4ImD/5PpBQZzSCc5Yt5TxqiIQ3bL
	 2LgPd9A8VX3LS+FdVV/k6S7IDsglPEDxTUBWRDL5SzsRPIwTYJBReU51WSZbxyzzKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OknyJIf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0848606A330
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OknyJIf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA93D1F00A06;
	Tue,  8 Dec 2026 06:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709933;
	bh=AMjKrlNGthU/A5RMMOL4G/pIcWMABnab8hVDV+zBC64=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OknyJIf+Rk3jRdriKpGboSkLPwDTBMNI1FbRigHjIWAGelq86o3A9L1ONCDf6bJLb
	 2OdUbbeqwRoQ/8QBMDIl+RXAYYUpbV6e4WgZXmuF0eKDq1KjhRla1B7pG4AbkjcJiv
	 LTBGxHcmwMRBNaka7Y8SeOQNxIPGvhrd9y1ihpkedDKubSaWWgyd0r20YJrxFCuC3c
	 Cnst6RMDti5z2yk+ewEX0CZ2SlAja+T/LlFJw20qXNh3TEdbbm/wq3FY6FoDGJUA/H
	 eTyH3kfx9GeXyAyE0V3V7vJzq5Zwp8TBJI5gNflT1rINIIQd3cNos7HyEzYVgWb6PA
	 nSgMe/GvNHMvA==
Message-ID: <sashiko-outbox-255850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] Drivers: hv: vmbus: allow rescind messages to be
 handled concurrently
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-5-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-5-ernis@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:05:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] hv: vmbus: concurrent rescinds cause primary channel and device
  UAF
- [High] hv: vmbus: vmbus_disconnect_ring() frees sub-channel during
  rescind
- [High] hv: vmbus: concurrent rescinds deadlock on channel_mutex in
  teardown
- [Low] hv: vmbus: missing Fixes tag for commit 52be93558a9b
- [Low] hv: vmbus: inaccurate unbounded concurrency comment in
  vmbus_connect()
--

commit 5d9ad9e719783fa95c7cd58c372510c515cbd451
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

> Drivers: hv: vmbus: allow rescind messages to be handled concurrently
>
> A rescind worker can block on RTNL held by another NIC's probe. The
> probe may be waiting for an OPEN response that will never arrive after
> removal. If that NIC's rescind is queued behind the blocked worker on
> the same CPU, neither path can progress.
>
> Create the rescind queue with WQ_UNBOUND and the default concurrency
> limit so these work items can run concurrently. Omit WQ_MEM_RECLAIM:
> removal flushes driver queues that are not reclaim-safe, and the rescind
> queue is not required for memory reclaim.
>
> Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

[Severity: Low]
This fixes the single-item-per-CPU deadlock and unnecessary WQ_MEM_RECLAIM
flag introduced when rescind work was moved off system_wq.  Should it
include:

  Fixes: 52be93558a9b ("Drivers: hv: vm_bus: Handle vmbus rescind calls aft=
er vmbus is suspended")

> diff --git a/drivers/hv/connection.c b/drivers/hv/connection.c
> index 818667ef9c74d..ea6d74d345141 100644
> --- a/drivers/hv/connection.c
> +++ b/drivers/hv/connection.c
> @@ -199,8 +199,15 @@ int vmbus_connect(void)
>  		goto cleanup;
>  	}
> =20
> +	/*
> +	 * Rescind messages for different devices must be able to make
> +	 * progress independently of each other, so this workqueue is
> +	 * created with an unbounded concurrency level rather than with
> +	 * create_workqueue(), which would limit it to one work item per
> +	 * CPU.  vmbus_onoffer_rescind() is safe to run concurrently.
> +	 */

[Severity: Low]
WQ_UNBOUND means workers are not bound to a specific CPU rather than
making concurrency unbounded; passing max_active =3D 0 gives the bounded
default limit WQ_DFL_ACTIVE, as the commit message describes.  Could this
comment be updated to match?

>  	vmbus_connection.rescind_work_queue =3D
> -		create_workqueue("hv_vmbus_rescind");
> +		alloc_workqueue("hv_vmbus_rescind", WQ_UNBOUND, 0);

[Severity: High]
Can running primary-channel and sub-channel rescinds concurrently free the
primary channel and device while a sub-channel is still on sc_list or
being added?

Previously, create_workqueue() serialized all rescinds queued on
VMBUS_CONNECT_CPU in FIFO order, so sub-channel rescinds ran to completion
before the primary channel's rescind began.  With WQ_UNBOUND, primary
channel P's rescind can overtake sub-channel S's rescind during
multi-channel device hot-removal:

CPU0 (primary rescind)            CPU1 (sub-channel rescind)
vmbus_onoffer_rescind(P)
  vmbus_device_unregister()
    vmbus_close(P)
      vmbus_disconnect_ring(P)
        S->rescind is false
        S->closer_owns =3D false
    kset_unregister(...)
    device_unregister(...)
      vmbus_device_release()
        kfree_rcu(P, rcu)
                                  vmbus_onoffer_rescind(S)
                                    hv_process_channel_removal(S)
                                      list_del(&S->sc_list)
                                        <-- use-after-free write to P

If S is not yet open (or closes cleanly before S->rescind is set),
vmbus_disconnect_ring(P) clears S->closer_owns and leaves S linked on
P->sc_list.  kset_unregister() immediately drops the parent reference on
device_obj->device, so vmbus_device_release() frees P and hv_dev while S
remains; when S's rescind later runs, list_del(&S->sc_list) writes into
the freed P.

In addition, because primary rescind no longer waits behind sub-channel
rescind's probe_done wait (nor flushes handle_sub_chan_wq),
vmbus_add_channel_work(S) can run after P, device_obj, channels_kset, and
driver state have already been freed.

[Severity: High]
Can vmbus_disconnect_ring() free a sub-channel while
vmbus_onoffer_rescind() is still using it?

vmbus_onoffer_rescind(S) drops channel_mutex without holding a kobject
reference or RCU read lock on S.  When P and S are rescinded concurrently,
vmbus_disconnect_ring(P) can skip wait_for_completion(&S->rescind_event)
while S->rescind is still false, then observe S->rescind =3D=3D true after
vmbus_rescind_cleanup(S) sets it and free S immediately:

CPU0 (primary rescind)            CPU1 (sub-channel rescind)
                                  vmbus_onoffer_rescind(S)
                                    lock(channel_mutex)
                                    S =3D relid2channel(...)
                                    S->rescind_ref =3D true
                                    unlock(channel_mutex)
vmbus_onoffer_rescind(P)
  ... -> vmbus_disconnect_ring(P)
    S->closer_owns =3D true
    S->rescind is false
    lock(channel_mutex)
    vmbus_close_internal(S)
                                    vmbus_rescind_cleanup(S)
                                      S->rescind =3D true
                                      wake vmbus_teardown_gpadl(S)
                                    msleep(1) / lock(channel_mutex)
    S->rescind is true
    hv_process_channel_removal(S)
      kfree_rcu(S, rcu)
    unlock(channel_mutex)
                                    lock(channel_mutex)
                                    complete(&S->rescind_event)
                                      <-- use-after-free

The same unguarded removal also happens in the final sweep of
vmbus_disconnect_ring() if S->rescind becomes true while closing a later
sub-channel.  Since CPU1 sleeps outside RCU, an RCU grace period can pass
and reclaim S before CPU1 resumes and writes to S->rescind_event.

[Severity: High]
Does concurrent rescind handling deadlock on channel_mutex when
vmbus_disconnect_ring() tears down a sub-channel's GPADL?

If primary rescind reaches vmbus_disconnect_ring(P) before sub-channel
rescind acquires channel_mutex, vmbus_close_internal(S) calls
vmbus_teardown_gpadl(S) while holding channel_mutex:

CPU0 (primary rescind)            CPU1 (sub-channel rescind)
vmbus_onoffer_rescind(P)
  ... -> vmbus_disconnect_ring(P)
    S->rescind is false
    lock(channel_mutex)
    vmbus_close_internal(S)
      vmbus_teardown_gpadl(S)
        wait_for_completion(...)
                                  vmbus_onoffer_rescind(S)
                                    lock(channel_mutex)  <-- deadlocks

Hyper-V does not reply to GPADL teardown for an already-rescinded channel,
so only vmbus_rescind_cleanup(S) on CPU1 can wake info->waitevent.  CPU1
cannot reach vmbus_rescind_cleanup(S) because it is blocked on
channel_mutex held by CPU0, permanently stalling VMBus channel management
(and RTNL when invoked from netvsc_remove()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D4
