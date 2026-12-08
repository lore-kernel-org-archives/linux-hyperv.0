Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709933;
	b=smqgH8MyQXaTlb7o0T4V0VMpf85HeGT6wv/1krPi5DmE3zOvLeNqDBmfESUF0D5M+j16
	 hcUqrbMY2jYpgsUngTBviX9YlkQlJRiTwYdvxK3kCmzSJxIOAhqZBDtdkYGxDYzH0aWwT
	 aWkqJk8hEJSNDhk4Dh/UlVfpyDQFrElZH74wLWWgxk9FE60OnUbUqTzfloHU0DzlAWK6X
	 LxhiZ8rcvqim9t7yMJ9bPTzRa1Cjq53vG16JpDZDPyO0rRThB8troChfQ2/jf/Jp2Bi2H
	 ej4v9nidPyw/6WR7vDBx3wqXVdrv66J8hMYHlWlTbpZ60M8yugUClbe68giDhPSem2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iTPyvTZMma0P4yBpMxG+yfLvhJU2bNrcKyfwMjXmgXg=;
	b=faY0nAOea7zxWplv8zAnYXPRwvG8JGEbV+qQmR1f0EgV6XiRMaRvT/kZe8ngxDkRsnfR
	 8FdknUbh/Y7Yl9kp5JKwwqRzaEfYlYvU8eX4yNuxJfaloVKyncwh0T6qs4NJxi2psLSUE
	 XWnjGpVo4BLt2E/q2iOMrfLwW7nxgAAqWMtFbtQG04jRoS4fiN/xpqjVZ9mljv3S1z2Rr
	 1gURMID8IeE/D7gwAygJOFp9FYXzPdQZ73/lhuN+p/7JcMXOW3eR1XTDaWsapfuIE7GHa
	 Z0C9GPePkncXuPThKy0KC2QHn+rBHE+hEG7tSNPaJ1Mmf4b5WGE8hFmLLDGRKvok9fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwizbYRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19B4606A31D
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwizbYRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F071F0092B;
	Tue,  8 Dec 2026 06:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709933;
	bh=iTPyvTZMma0P4yBpMxG+yfLvhJU2bNrcKyfwMjXmgXg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LwizbYRVFK8EfvPcGuCLJ68OnOxzWjZlSnXioZnXyh5YL9CldR4jqFlNaJmgXbwxb
	 jp1WMWScFsBFMBAUIyCncOWProLE7Pv+c0kjwCNJPBPzxyDlcPGiytx82jzMOa3ouz
	 OKjMf0vPEUwl6Z3v0soFWYy7VAoCczQ+SODV0zOabUtFtKUjEj2JS/Km3AGoiZDCd6
	 zbmM8OwgrTVskDAh3ok+YVgbDdQ4VxR+Pv4vGPLpWCf4UynHtr0i65j89AJSYbxD3T
	 GNr2d33SM5TxGNFwwfPEq+G7hFKqNVgOpdZA39Ln/5JcXF4TC88uv0+L1aVDKBxVHh
	 0W8ixQbh0sA6Q==
Message-ID: <sashiko-outbox-255849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] Drivers: hv: vmbus: fix the rescind ownership
 protocol for sub channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-4-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-4-ernis@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:05:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] hv: vmbus: UAF freeing rescinded subchannel before
  rescind_event completes
- [Medium] hv: vmbus: failed_child removal leaks
  nr_chan_close_on_suspend and hangs suspend
- [Medium] hv: vmbus: final sweep leaks ring, GPADL, and requestor of
  newly opened subchannel
--

commit 78d6b700eafd46f6127d1adcf72636c248e4d2ea
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

Drivers: hv: vmbus: fix the rescind ownership protocol for sub channels

This commit adds closer_owns and setup_failed flags on struct vmbus_channel
to coordinate subchannel teardown between vmbus_disconnect_ring(),
vmbus_onoffer_rescind(), and vmbus_add_channel_work().  It re-reads the
subchannel list across sleeping operations in vmbus_disconnect_ring() and
adds a final sweep to release claims and remove rescinded or failed
subchannels.

> diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> index a0883ddf32e2f..76e65beb5267c 100644
> --- a/drivers/hv/channel.c
> +++ b/drivers/hv/channel.c

[ ... ]

> @@ -1168,20 +1195,53 @@ int vmbus_disconnect_ring(struct vmbus_channel *c=
hannel)
>  	if (channel->primary_channel !=3D NULL)
>  		return -EINVAL;
> =20
> -	list_for_each_entry_safe(cur_channel, tmp, &channel->sc_list, sc_list) {
> -		if (cur_channel->rescind)
> +	while ((cur_channel =3D vmbus_claim_next_sc(channel)) !=3D NULL) {
> +		if (cur_channel->rescind) {
> +			/*
> +			 * The channel is claimed, so the rescind handler only
> +			 * completes rescind_event rather than freeing it, and
> +			 * this wait always makes progress.
> +			 */
>  			wait_for_completion(&cur_channel->rescind_event);
> +		}
> =20
>  		mutex_lock(&vmbus_connection.channel_mutex);
> -		if (vmbus_close_internal(cur_channel) =3D=3D 0) {
> +
> +		ret =3D vmbus_close_internal(cur_channel);
> +		if (ret =3D=3D 0)
>  			vmbus_free_ring(cur_channel);
> =20
> -			if (cur_channel->rescind)
> -				hv_process_channel_removal(cur_channel);
> -		}
> +		/*
> +		 * Free a rescinded channel here, including one the close
> +		 * refused because it was never open: the rescind handler left
> +		 * the teardown to this thread, and missing it leaks the relid,
> +		 * so the next hot-add of the device fails.
> +		 */
> +		if (cur_channel->rescind)
> +			hv_process_channel_removal(cur_channel);
> +
>  		mutex_unlock(&vmbus_connection.channel_mutex);
>  	}

[Severity: High]
Can hv_process_channel_removal() free cur_channel while
vmbus_onoffer_rescind() is still using it?

vmbus_onoffer_rescind() sets channel->rescind =3D true inside
vmbus_rescind_cleanup() without holding channel_mutex, then sleeps waiting
for channel->probe_done before re-acquiring channel_mutex to read
channel->closer_owns and call complete(&channel->rescind_event).  If
cur_channel->rescind becomes true after the unlocked check above (or at
any point before the final sweep below, which never waits on
rescind_event), wait_for_completion() is skipped and cur_channel is freed
immediately:

CPU0                              CPU1
vmbus_disconnect_ring()           vmbus_onoffer_rescind()
  vmbus_claim_next_sc()
  if (cur_channel->rescind) // 0
  mutex_lock(&channel_mutex)
  vmbus_close_internal()
                                    vmbus_rescind_cleanup()
                                      channel->rescind =3D true
                                    msleep(1) // waiting on probe_done
  if (cur_channel->rescind) // 1
    hv_process_channel_removal()
      free_channel()
  mutex_unlock(&channel_mutex)
                                    ... RCU grace period elapses ...
                                    mutex_lock(&channel_mutex)
                                    if (channel->closer_owns)
                                      <-- use-after-free

Because vmbus_onoffer_rescind() sleeps outside RCU without a kobject
reference, cur_channel can be reclaimed before CPU1 resumes to read
closer_owns and call complete(&channel->rescind_event).

Removing the ret =3D=3D 0 check here (and in the final sweep) also allows
freeing a newly offered subchannel before probe_done is true, which can
cause a use-after-free in vmbus_add_channel_work() or kobject_put() on an
uninitialized kobj.  vmbus_disconnect_ring() needs to wait for
rescind_event after observing rescind before calling
hv_process_channel_removal().

> +	/*
> +	 * Release the claim on the sub channels still listed.  A rescind
> +	 * arriving from here on has to be free to tear them down itself; one
> +	 * that arrived while they were claimed only completed rescind_event,
> +	 * so those are freed here.
> +	 */
> +	mutex_lock(&vmbus_connection.channel_mutex);
> +	list_for_each_entry_safe(cur_channel, tmp, &channel->sc_list, sc_list) {
> +		if (!cur_channel->closer_owns)
> +			continue;
> +
> +		if (cur_channel->rescind ||
> +		    (cur_channel->setup_failed && !cur_channel->rescind_ref))
> +			hv_process_channel_removal(cur_channel);
> +		else
> +			cur_channel->closer_owns =3D false;
> +	}
> +	mutex_unlock(&vmbus_connection.channel_mutex);

[Severity: Medium]
Can this final sweep leak cur_channel->ringbuffer_page, its GPADL, and
cur_channel->requestor if the subchannel opens concurrently?

Drivers such as uio_hv_generic and storvsc open subchannels asynchronously
via sc_creation_callback() -> vmbus_open() without holding channel_mutex.
If cur_channel is not yet in CHANNEL_OPENED_STATE during the first loop,
vmbus_close_internal() returns -EINVAL and leaves it listed with
closer_owns set.

If vmbus_open() then completes while vmbus_disconnect_ring() sleeps
closing other subchannels and a host rescind arrives, the final sweep
calls hv_process_channel_removal() directly without calling
vmbus_close_internal() or vmbus_free_ring(), leaking the ring buffer,
GPADL, and requestor.

> diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
> index 989eb0f588e3e..1683707d9ee5a 100644
> --- a/drivers/hv/channel_mgmt.c
> +++ b/drivers/hv/channel_mgmt.c
> @@ -456,8 +456,16 @@ static void vmbus_release_relid(u32 relid)
> =20
>  void hv_process_channel_removal(struct vmbus_channel *channel)
>  {
> +	bool failed_child;
> +
>  	lockdep_assert_held(&vmbus_connection.channel_mutex);
> -	BUG_ON(!channel->rescind);
> +
> +	failed_child =3D channel->primary_channel &&
> +		       channel->setup_failed &&
> +		       channel->closer_owns &&
> +		       !channel->rescind_ref;
> +	if (WARN_ON_ONCE(!channel->rescind && !failed_child))
> +		return;

[Severity: Medium]
Does removing a non-rescinded failed_child subchannel here leak
vmbus_connection.nr_chan_close_on_suspend?

vmbus_process_offer() increments nr_chan_close_on_suspend for every
subchannel, and it is only ever decremented by
check_ready_for_suspend_event() in vmbus_onoffer_rescind().  Once
hv_process_channel_removal() unmaps and releases the relid while
!channel->rescind_ref, any later rescind sees relid2channel() =3D=3D NULL a=
nd
returns early, leaving nr_chan_close_on_suspend permanently positive so
vmbus_bus_suspend() hangs indefinitely waiting on
ready_for_suspend_event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D3
