Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030778;
	b=GPLtClSffO2tkT6A7vznB8Bv+o9aSjnzvYOAt76TFK2NqWsDX16ZHeYAkWgvd8qPOcjv
	 GMYu0w/9UrfBWvqzgQL3tiugRnX2TBHXhlQncp0JvYSpPnkol9bYtY4onqslfxzrbhP1d
	 RKTuohMrncP3CRiaPAWLAbJVJ1h+jPH5Ck7mf/RlWOGNhFGJuAT0zZ27spNsb47ky8N1N
	 Twqx5tN7UUPJIxExONkkXWTT1yjHD7sHmGI5vMsxEfH1ps5iocNBkz7gRehFAXHhTVsnu
	 3ZVYfwGhGcGnQKsmshtEJr1H1POqhj7+habxYue6EBtbqM+mIiR0p62fAnoRwLV2RdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jrRttRZBmJNnZnKJCBESRmeS8t9Sl/znkSb2ImQ+lgU=;
	b=V/K4D69xSBn/Z4/H+t/qMJM/6vznrmIONoKdCdivN9UiM75/dBbb4atjZhBHCLKuyC87
	 CSmsT/rtTDTI2JIEZKfNC+0eyN45i5GYtJW504Mf3ZnoNFvlHqywlVeZjR009ZCHrmS4x
	 8Ilyic2DVFpjIZoozpfAO3JcPPpTeqqNPzZCjXhoT2Aj1NB0kWNNqab6SZoW5uRYtCz7Y
	 qJYl5HHRbDZNSTtBe4bao4VnBpS+Q7DYRFR4VjgSrmAU52dDlhL4o0njhX7eGFzt/Q8zM
	 F4Y8Y+KRaomJOFOnu6A9dnykuZQjh5DRD88jpegvpvAUZIZLXrZ68Zz4mXo4Y12NrXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROtweAoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AA4606A68C
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 12:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROtweAoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D1371F00AC4;
	Wed, 23 Dec 2026 12:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030778;
	bh=jrRttRZBmJNnZnKJCBESRmeS8t9Sl/znkSb2ImQ+lgU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ROtweAoen/xAfKojZeVWE7GfDlritiwG3btkWMYKtfvqRB8eZfb/piZFcHK9IUSeH
	 qSyXkKTJyMkiNxBmxq2JYQ9I3DJmVTgBePJ5VDyZRxl8dqL/tMQnh0oTtQGs6w0lIZ
	 f0EQwM69yMPb6dVpLExny2nRvgGf5kazqxSwaqYccDgyu5VGIm8KwpSCh0Nt2Fpg/B
	 Htz9P1UVwZqYnbAsnsc6kKXvtryq1UVdNjET0IanKcsIQ6EaidgZWAYIWoyFoo2Kqx
	 OsxOrhjcUrbGW69ZEnByMU31esdpr2+Dy/S6/OmYtKp7Er4Qo8woevYttA/BsVwyma
	 2AIDdTsLNhyhQ==
Message-ID: <sashiko-outbox-286185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] Drivers: hv: vmbus: fix the rescind ownership
 protocol for sub channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261222125904.95118-4-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-4-ernis@linux.microsoft.com>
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
Date: Wed, 23 Dec 2026 12:59:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] hv: vmbus: vmbus_disconnect_ring() leaves late-opened
  non-rescinded SCs open
- [High] hv: vmbus: vmbus_disconnect_ring() skips subchannels added
  after Pass 1
- [Medium] hv: vmbus: vmbus_disconnect_ring() clears closer_owns before
  retry waits
- [Medium] hv: vmbus: vmbus_disconnect_ring() removes rescinded SCs on
  close failure
- [Medium] hv: vmbus: vmbus_disconnect_ring() holds channel_mutex across
  all SC removals
- [Low] hv: vmbus: vmbus_claim_next_sc() causes O(N^2) scans and extra
  mutex churn
--

commit 65af6bad2144659b638cb9648842ad6a72585d23
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

Drivers: hv: vmbus: fix the rescind ownership protocol for sub channels

This commit adds a closer_owns flag to coordinate subchannel teardown in
vmbus_disconnect_ring() with vmbus_onoffer_rescind() and
vmbus_add_channel_work(), dropping channel_mutex while waiting for
rescind_event and restarting the list walk afterward.

> diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> index a0883ddf32e2f..1aef6332954db 100644
> --- a/drivers/hv/channel.c
> +++ b/drivers/hv/channel.c
> @@ -1159,6 +1159,33 @@ static int vmbus_close_internal(struct vmbus_chann=
el *channel)
>  	return ret;
>  }
> =20
> +/*
> + * Claim the next sub channel that has not been visited yet, or NULL onc=
e all
> + * of them have been.
> + *
> + * The list is re-read on every round because the caller sleeps, and both
> + * vmbus_onoffer_rescind() and the error path of vmbus_add_channel_work()
> + * remove entries meanwhile, so a cached next pointer can be freed.
> + * closer_owns is both the claim and the visited marker: while it is set,
> + * neither of those paths frees the channel.
> + */
> +static struct vmbus_channel *vmbus_claim_next_sc(struct vmbus_channel *p=
rimary)
> +{
> +	struct vmbus_channel *sc, *claimed =3D NULL;
> +
> +	mutex_lock(&vmbus_connection.channel_mutex);
> +	list_for_each_entry(sc, &primary->sc_list, sc_list) {
> +		if (!sc->closer_owns) {
> +			sc->closer_owns =3D true;
> +			claimed =3D sc;
> +			break;
> +		}
> +	}
> +	mutex_unlock(&vmbus_connection.channel_mutex);
> +
> +	return claimed;
> +}
> +
>  /* disconnect ring - close all channels */
>  int vmbus_disconnect_ring(struct vmbus_channel *channel)
>  {
> @@ -1168,19 +1195,42 @@ int vmbus_disconnect_ring(struct vmbus_channel *c=
hannel)
>  	if (channel->primary_channel !=3D NULL)
>  		return -EINVAL;
> =20
> +	while ((cur_channel =3D vmbus_claim_next_sc(channel)) !=3D NULL) {
> +		mutex_lock(&vmbus_connection.channel_mutex);
> +		if (!cur_channel->rescind_ref ||
> +		    completion_done(&cur_channel->rescind_event)) {
> +			if (vmbus_close_internal(cur_channel) =3D=3D 0)
> +				vmbus_free_ring(cur_channel);
> +		}
> +		mutex_unlock(&vmbus_connection.channel_mutex);
> +	}

[Severity: Low]
Can vmbus_claim_next_sc() avoid rescanning primary->sc_list from the head
and dropping channel_mutex right before the caller re-acquires it?

With N subchannels, each iteration walks past all already-claimed entries
in O(N^2) total steps and doubles the global channel_mutex lock/unlock
cycles.  Claiming under the caller's lock hold and moving claimed entries
to the tail of sc_list would keep this O(N) with one lock acquisition per
subchannel.

> +
> +retry:
> +	mutex_lock(&vmbus_connection.channel_mutex);
>  	list_for_each_entry_safe(cur_channel, tmp, &channel->sc_list, sc_list) {
> -		if (cur_channel->rescind)
> -			wait_for_completion(&cur_channel->rescind_event);
> +		if (!cur_channel->closer_owns)
> +			continue;

[Severity: High]
Can a subchannel added to primary->sc_list after the first pass be skipped
before the primary channel is closed?

vmbus_process_offer() appends new subchannels to primary->sc_list with
closer_owns set to false whenever channel_mutex is not held, including
while the second pass sleeps in wait_for_completion():

CPU0                                  CPU1
vmbus_disconnect_ring()
  first pass claims existing SCs
  mutex_unlock(&channel_mutex)
  wait_for_completion(&sc1->...)
                                      vmbus_process_offer()
                                        mutex_lock(&channel_mutex)
                                        list_add_tail(&sc2->sc_list, ...)
                                        mutex_unlock(&channel_mutex)
  goto retry
    !sc2->closer_owns -> continue     <-- sc2 is skipped
  vmbus_close_internal(primary)

Because sc2 is never claimed or closed, on vmbus_device_unregister() its
vmbus_add_channel_work() can run against a freed primary channel and
hv_device (use-after-free).  On non-unregister paths such as
storvsc_suspend() or hv_uio_release(), sc2 can finish opening after the
primary closes and leak permanently when later rescinded.

> =20
> -		mutex_lock(&vmbus_connection.channel_mutex);
> -		if (vmbus_close_internal(cur_channel) =3D=3D 0) {
> -			vmbus_free_ring(cur_channel);
> +		if (cur_channel->rescind_ref) {
> +			if (!completion_done(&cur_channel->rescind_event)) {
> +				/* The rescind handler needs channel_mutex. */
> +				mutex_unlock(&vmbus_connection.channel_mutex);
> +				wait_for_completion(&cur_channel->rescind_event);
> +				goto retry;
> +			}
> =20
> -			if (cur_channel->rescind)
> -				hv_process_channel_removal(cur_channel);
> +			/* OPEN may have finished after the first pass. */
> +			if (cur_channel->state =3D=3D CHANNEL_OPENED_STATE &&
> +			    vmbus_close_internal(cur_channel) =3D=3D 0)
> +				vmbus_free_ring(cur_channel);
> +			hv_process_channel_removal(cur_channel);

[Severity: Medium]
Does this unconditionally call hv_process_channel_removal() even when
vmbus_close_internal() failed?

Before this patch, hv_process_channel_removal() only ran when
vmbus_close_internal() returned 0.  Now, if vmbus_post_msg() or
vmbus_teardown_gpadl() fails (for example set_memory_encrypted() failing
in a confidential guest), vmbus_close_internal() still transitions state
to CHANNEL_OPEN_STATE and skips vmbus_free_requestor(), and the caller
skips vmbus_free_ring().

In the second pass, a subchannel whose first-pass close failed looks the
same as one that was never opened, and a second-pass close failure also
falls through to hv_process_channel_removal().  That sends
CHANNELMSG_RELID_RELEASED to the host and frees struct vmbus_channel while
leaking the ring buffer vmap mappings, requestor arrays, and
ringbuffer_page.

> +		} else if (cur_channel->setup_failed) {
> +			hv_process_channel_removal(cur_channel);
> +		} else {
> +			cur_channel->closer_owns =3D false;
>  		}

[Severity: High]
Does the else branch leave non-rescinded subchannels open if they finish
__vmbus_open() after the first pass?

If a subchannel is still in CHANNEL_OPENING_STATE during the first pass,
vmbus_close_internal() clears onchannel_callback and returns -EINVAL.
Once the first pass drops channel_mutex, __vmbus_open() can receive
OPENCHANNEL_RESULT and set state to CHANNEL_OPENED_STATE:

CPU0                                  CPU1
vmbus_disconnect_ring()
  first pass: vmbus_close_internal()
    vmbus_reset_channel_cb(sc)
    state !=3D OPENED -> -EINVAL
  mutex_unlock(&channel_mutex)
                                      __vmbus_open()
                                        sc->state =3D CHANNEL_OPENED_STATE
  second pass: !rescind_ref
    sc->closer_owns =3D false           <-- sc left open
  vmbus_close_internal(primary)

Because the CHANNEL_OPENED_STATE check only runs under rescind_ref, the
subchannel remains open with its ring buffer, GPADL, and requestor
allocated after the primary channel closes.  When the host later rescinds
it, vmbus_onoffer_rescind() sees state !=3D CHANNEL_OPEN_STATE, calls
complete_all(&channel->rescind_event) instead of removing it, and
permanently leaks the subchannel.

[Severity: Medium]
Can clearing closer_owns here cause an earlier subchannel to be orphaned
if a later subchannel triggers wait_for_completion() and goto retry?

Suppose sc1 is still opening when the second pass visits it and clears
sc1->closer_owns, and the loop then drops channel_mutex to wait on
sc2->rescind_event:

CPU0                                  CPU1
vmbus_disconnect_ring()
  second pass: sc1->closer_owns =3D false
  sc2: mutex_unlock(&channel_mutex)
  wait_for_completion(&sc2->...)
                                      __vmbus_open(sc1)
                                        sc1->state =3D CHANNEL_OPENED_STATE
                                      vmbus_onoffer_rescind(sc1)
                                        state !=3D OPEN -> complete_all()
  goto retry
    !sc1->closer_owns -> continue     <-- sc1 orphaned

Because sc1 reached CHANNEL_OPENED_STATE before its rescind ran,
vmbus_onoffer_rescind() delegates cleanup to the closer via
complete_all(&sc1->rescind_event), but the restarted loop skips sc1 and
leaves it leaked on primary->sc_list.  Keeping closer_owns set until all
waits and retries finish would prevent this.

> -		mutex_unlock(&vmbus_connection.channel_mutex);
>  	}
> +	mutex_unlock(&vmbus_connection.channel_mutex);

[Severity: Medium]
Does holding vmbus_connection.channel_mutex across the entire second pass
stall other VMBus devices during multi-subchannel teardown?

Previously, channel_mutex was released after each subchannel.  With the
lock held across the whole loop, every hv_process_channel_removal() calls
vmbus_release_relid() -> vmbus_post_msg(..., true) (which can sleep in
msleep() across up to 100 retries under host throttling) and
free_channel() -> tasklet_kill() without dropping channel_mutex.  During
multi-queue netvsc or storvsc teardown or suspend, that blocks unrelated
offers, rescinds, and CPU retargeting across all VMBus devices for the
entire batch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125904.9511=
8-1-ernis@linux.microsoft.com?part=3D3
