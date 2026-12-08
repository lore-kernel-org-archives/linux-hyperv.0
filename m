Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709932;
	b=HXqGx4CU6JDRV3/h5CzGw90uGLMtbLuz2wGqb2l1jA9ZT3iFBftEVDyP/2iqwY2+AHIm
	 mb4/oGy/vntt+IWf4Oo5vl4RR8/2YdycIMrAHvqmoWxCdhmZQY3/oEH13ENIzZUW08zaK
	 0fGnp8s90QYdnqZDb+NHJIMp4XXm8yg9InqIC/pbjpR5uZvUjNMzauTirHFTRjKj8FLzi
	 gA+kgbpm7q9Pqypj0zIxAAI+bEMCWqMvJCSRp2TxZFoCSqKr3grP3gnfpZmG05o5qxQpp
	 anZzymFvlpOQ9yuoLRVtIoDpnv37810Rz90urXBJWn0Ntksr9Tu3sQWpfw/sHVbI3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XsHktM6DRL5f3S9M3y5/M9HBMdC4USi2dV81oJ8+pGk=;
	b=3KBH7MDXgYMkMAdiRaJ020ZU9e7waTHDeI7sOHkQPTPw+8ICnOMPHbXEJ8Vk1CEIiriO
	 bEUpKIM6kw4sbEtERd5+Ac5aCnvfWu+fY/17VQpvHUe+aCOLUeru5BD5EoOtDh86auCvd
	 bPSHGo/w5vTP5i1G8ZF3RBLn4lemSviKLxOD0bS8sydwHM3dydIJBHGR14VylPybHdKH4
	 wrsDpr6dvp2fiq61LmWxzwHTEQddOEJ0LRbq0kITh56TO1lvaPZYY9I2RDa25KqWC0zQe
	 5jSEDU3MUNM2Hk4Vg02pxLnT98thSyX5dqI/9nqmDx1/l1gfIZX2oxMJhrpiTSAagWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ok/5zwd5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACB5606A31D
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 06:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ok/5zwd5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A596F1F0092B;
	Tue,  8 Dec 2026 06:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709932;
	bh=XsHktM6DRL5f3S9M3y5/M9HBMdC4USi2dV81oJ8+pGk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ok/5zwd5fD30HtXmekc+nF+l77pg2VeyyBUD1aBxFFnaeb8dTkN9gu/6OGPKWWhfG
	 liCzEty+c+/efGFfUoM+1UzIP2o3uxlsij2sNawfd2lCIj/Uc7cDdiZBBXcc3iw/MI
	 jVSMr0SwzluTN/dITzIzsEAmJLVEBG6daXScHseoHS/NmOCUnENFPdKsH5P86nh4xa
	 WyBsC1NLpL2noQ+SlgbG+i34oyK1F7RC1T+9YEwtJWE9iqdWpYaEwErZoUWLx5omrk
	 RuHi0zgID8/zh9ysJEn/lKdB60S7WDK4ph7N23i/Oreko+vHUxGVSQMiwOjlSQrvvv
	 1Asgyy30Nh5YQ==
Message-ID: <sashiko-outbox-255847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] Drivers: hv: vmbus: fix double kobject_put() on the
 channel setup error path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erni Sri Satya Vennela" <ernis@linux.microsoft.com>, linux-hyperv@vger.kernel.org
In-Reply-To: <20261207060510.511998-2-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
 <20261207060510.511998-2-ernis@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hv: vmbus: use kobj_type.default_groups instead of
  kobj.state_in_sysfs
--

commit aae4c88b69717d38917d4189acca7f9d93554ab5
Author: Erni Sri Satya Vennela <ernis@linux.microsoft.com>

Drivers: hv: vmbus: fix double kobject_put() on the channel setup error path

This commit removes the kobject_put() calls from the error paths of
vmbus_add_channel_kobj() so the caller's cleanup drops the channel
reference once, and guards vmbus_remove_channel_attr_group() in
free_channel() with channel->kobj.state_in_sysfs.

> diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
> index c42def04ac417..d7c91d890dc5c 100644
> --- a/drivers/hv/channel_mgmt.c
> +++ b/drivers/hv/channel_mgmt.c
> @@ -377,7 +377,14 @@ static struct vmbus_channel *alloc_channel(void)
>  static void free_channel(struct vmbus_channel *channel)
>  {
>  	tasklet_kill(&channel->callback_event);
> -	vmbus_remove_channel_attr_group(channel);
> +
> +	/*
> +	 * The attribute group only exists if vmbus_add_channel_kobj()
> +	 * completed successfully.  Removing it otherwise makes kernfs
> +	 * complain about every attribute in the group.
> +	 */
> +	if (channel->kobj.state_in_sysfs)
> +		vmbus_remove_channel_attr_group(channel);
> =20
>  	kobject_put(&channel->kobj);
>  }

[Severity: Low]
Can vmbus_chan_ktype use .default_groups for vmbus_chan_group instead of
checking the internal channel->kobj.state_in_sysfs field here?

With .default_groups set on vmbus_chan_ktype, kobject_init_and_add()
creates the group and rolls back the directory on error, while
kobject_cleanup() -> __kobject_del() checks state_in_sysfs internally
before removing the group.

hv_create_ring_sysfs() and hv_remove_ring_sysfs() update vmbus_chan_group
via sysfs_update_group(), which still works with default_groups.  That
avoids reaching into kobject internals and drops the manual
sysfs_create_group(), kobject_del(), and vmbus_remove_channel_attr_group().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060510.5119=
98-1-ernis@linux.microsoft.com?part=3D1
