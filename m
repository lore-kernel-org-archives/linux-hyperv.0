Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030778;
	b=z7tVD4NG7sixNtX02HNtxfUDb9c0Pn0KIlUbNkPQ0QL3XS3Lr4YryHWXGKv7Y9tsWDYM
	 2my2VDSBnJ4GjD9UuU/uFnp68XjQ61EHWnVpHetirLUeh6VAZOeWAZ5vGSwYlFWdZFAmg
	 x5kjoli7DrERGnJzyXRfe4+IlbGKTlZdD5Y06K0S+1AfEfpefpgnHK17aS7G1J7wo0plc
	 Yji1aFP4f7LtFatK/T4OO3JBrp/4iEBq2k4cjysX/twTzDToj5oeei++uke8XxhiyrcQT
	 M3iDC+VcfTnXs7sBwL+SBgmdJVWt6MWxITfHgsPjHj9HLi3Shu+RwhHmE/Ja6Ic+cCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M3IRwCxVQnctrIyPmVAur0Nq+JDVtbPnos3/sPSdpIM=;
	b=VGkhZONuUnJ4EI0bNn0/onioxlQPfq88VEWjMsidTksErywmFZtOEajhUdPwb+6YMoAh
	 qZC1JMBsNHxqSVamcYvMt3ek8Si4tBMJVvpt5tvbs2DT8uJt4o6Mwvqi+zz6yl/LAUAqN
	 gje8UDhIXg/J4BA3UjLEILJ8zVblO6xztKwQ2sFMku109jpP5UOPJlPPzFmKvaDwhx6yo
	 ShRpqjwLjOsdQmDRMWAdUaqRC0lNoXphMryTF9HjblVDlCplMxllUNCrX+MjjQA4HdcHX
	 ZlXCn1/VAmluCsLLK69s5rmXC7A1Fy+CX5Q0dZKlpoXhO8gfI4JEYbLtiaUPlqPVAlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XddjZ5Gd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1056D606A686
	for <linux-hyperv@vger.kernel.org>; Wed, 23 Dec 2026 12:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XddjZ5Gd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A431F000D9;
	Wed, 23 Dec 2026 12:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030777;
	bh=M3IRwCxVQnctrIyPmVAur0Nq+JDVtbPnos3/sPSdpIM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XddjZ5GdiDiUlZTcZeN0Tsy1zIvslYW9JqBirpxuzKdO42pZVeclDJQ1mNJoD5VQf
	 BdnoSAWNeXWmvABeHHEH8pMQYYuvtcGYqXLYs8P+uVhE+0/Tcyntp1jPa48x80237Q
	 S6yXHoNOhzR0j5645ABy/BbegHLchAxxVn49pmkEzMHhsXDN0d03lLaT+CFQKxiLY7
	 1DecIvH7s0CV4KqLu82zY7QOUV77fpWMH1T+UY/ZMNfc/uTY2G7ky/fteyZnuaoosl
	 AgfjhYY5cbiU891OF1BttKMJ1ES4g5nbZm1pE5m+Bq01ydaEu36gPj8Yc24dVxUVJx
	 UwPOFREfwxxxg==
Message-ID: <sashiko-outbox-286183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] Drivers: hv: vmbus: fix double kobject_put() on
 the channel setup error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261222125904.95118-2-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
 <20261222125904.95118-2-ernis@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vmbus: lingering sub-channel ring sysfs UAF under
  DEBUG_KOBJECT_RELEASE
--

commit e937b4bdff470c16b85b081fca7f680f5390b60e
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

Drivers: hv: vmbus: fix double kobject_put() on the channel setup error path

This commit initializes the channel kobject at allocation time, registers
channel sysfs attributes via default_groups, and holds a channel reference
for the lifetime of hv_device to avoid double kobject_put() and invalid
kobject puts on channel setup error paths.

> diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
> index c42def04ac417..3a0b2a34c7745 100644
> --- a/drivers/hv/channel_mgmt.c
> +++ b/drivers/hv/channel_mgmt.c

[ ... ]

> @@ -377,8 +378,6 @@ static struct vmbus_channel *alloc_channel(void)
>  static void free_channel(struct vmbus_channel *channel)
>  {
>  	tasklet_kill(&channel->callback_event);
> -	vmbus_remove_channel_attr_group(channel);
> -
>  	kobject_put(&channel->kobj);
>  }

[Severity: Low]
Can removing vmbus_remove_channel_attr_group() without calling kobject_del()
leave a sub-channel's sysfs attributes active after free_channel() returns?

With CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_release() delays
kobject_cleanup() and __kobject_del() by 1 to 4 seconds instead of removing
the default_groups attributes synchronously.

In uio_hv_generic, hv_uio_new_channel() registers hv_uio_ring_mmap_prepare
via hv_create_ring_sysfs() on sub-channels.  hv_uio_remove() only calls
hv_remove_ring_sysfs() on the primary channel.

If a rescinded sub-channel is freed via free_channel() and uio_hv_generic is
unloaded before delayed cleanup runs, mapping the lingering ring sysfs file
invokes channel->mmap_prepare_ring_buffer() in hv_mmap_ring_buffer_wrapper()
and jumps into unloaded module text, causing a use-after-free.

Calling kobject_del(&channel->kobj) before kobject_put() would tear down the
sysfs entries synchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222125904.9511=
8-1-ernis@linux.microsoft.com?part=3D1
