Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080467;
	b=xdW7LVSIDI919yuX7H6oXBW8RtHzHksMZFexxVO7mSBRtAABDZXvSLNublYt9so3XBZE
	 GqvFzDPKkWnYXKS90NAbTQyu9mGqv5uWFlis/WiaOpo9WisNLP/1FcVdPMNCeL6afQd5g
	 7F2hQXj4Ycz7XGEoVTXFxiT494L2mT2zXNt1d1ZD38b9amj7sbHSth3XQIzC+XRiKV6F4
	 Xr8UTdnWOa2u0xdjWFLTVPlI5ckyvQKxfo/OPxPeRxALI/6iJo5WpyDtTMDf4+Dubhn1O
	 NllweRZrdCu2VmB2z9Tetjm1CL1CHEJ7M4iUewN+EYm0h4Hb8Mx3Q/bCxQWG5llr3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jZmE+DHhVad0MVx3FHgJkC9N242l60n7vQ7iuPBAPuk=;
	b=FOoONb9QqKfJK/e7xTGxFnNhj5BoQhPsXFPqWYp7RGKgBVNwFNTzw03fSEtR2XmFgqqC
	 xaK4RlkBeKVKesZOQXvwmDgrx9a38FfQzYm9CSmymmtwJZCcGhlXwtAAf3/YucdKVapK/
	 Hf0ReJi8oL0YHeIimvYPB2vt2NlHlcKq78D6G2GNpwpZoF8YEpF38yUdJGfZ+aakjEgXh
	 Xg734/1F3wwuhArCof6t+5mMs4gPaSBfeqbMCigrWIs7cdAe30vxT6D5Nt6a/TUf7tUFf
	 vpOCk8nhSr6v6AA+wQPXnVIVsX9Fv2JKoU7SC8s+Q1dWhA496wMWBhwm8CFoEJZF+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBuokeHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D5B606A31A;
	Sat, 12 Dec 2026 13:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBuokeHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A461B1F00936;
	Sat, 12 Dec 2026 13:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080466;
	bh=jZmE+DHhVad0MVx3FHgJkC9N242l60n7vQ7iuPBAPuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DBuokeHwvkB3gruWVQg4Ov4m/HMbmcg95viw6clZ1ANKW59T0yqp6ywpOaVqZqn2G
	 OcEY26/3Al8F1eY45lTLth6ZjndR9JiYy13eD666bFTeIhR4wvL7oj20NXxEJVI5P0
	 GiEN/Xjbfr1VEmvs6Z5nvP+i3WEcepKBiHVp/Eog4WjSGU7OyQGAWUsJQ52IDZ/Yj+
	 YrspZq4upFqL1gVS30bIaFCK7FaA3RsdkG4asMoXap+60U49ospBWaZUI2QmVE49Lm
	 FkCdJYgV5U5hC5J2l86mBkOnaPvEKPjHOY8+1u8iv/eKG51Vt2yAlaHFuHMIP/3g1v
	 lA1LB3zJ++bgw==
Message-ID: <sashiko-outbox-265560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/7] x86/mce: Set up the online hotplug state on
 several CPUs at once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Saurabh Sengar" <ssengar@linux.microsoft.com>
Cc: linux-pci@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <20261212124607.1623011-12-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
 <20261212124607.1623011-12-ssengar@linux.microsoft.com>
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
Date: Sat, 12 Dec 2026 13:01:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] x86/mce: global threshold_mutex defeats parallel setup on AMD
  systems
--

commit ccc6c8bd407404a74d02b5aab34cf8d9a316b892
Author: Saurabh Sengar <ssengar@linux.microsoft.com>

x86/mce: Set up the online hotplug state on several CPUs at once

This commit switches mcheck_init_device() to cpuhp_setup_state_parallel()
to run mce_cpu_online() on up to four CPUs at a time, and adds a global
threshold_mutex in mce_threshold_create_device() to serialize AMD
threshold bank setup.

> diff --git a/arch/x86/kernel/cpu/mce/amd.c b/arch/x86/kernel/cpu/mce/amd.c
> index 35c6fe4251124..e46ce1edff269 100644
> --- a/arch/x86/kernel/cpu/mce/amd.c
> +++ b/arch/x86/kernel/cpu/mce/amd.c

[ ... ]

> @@ -1273,11 +1282,13 @@ void mce_threshold_create_device(unsigned int cpu)
>  	if (!bp)
>  		return;
> =20
> +	mutex_lock(&threshold_mutex);
>  	for (bank =3D 0; bank < numbanks; ++bank) {
>  		if (!(this_cpu_read(bank_map) & BIT_ULL(bank)))
>  			continue;
>  		if (threshold_create_bank(bp, cpu, bank)) {
>  			__threshold_remove_device(bp);
> +			mutex_unlock(&threshold_mutex);
>  			return;
>  		}
>  	}
> @@ -1285,5 +1296,6 @@ void mce_threshold_create_device(unsigned int cpu)
> =20
>  	if (thresholding_irq_en)
>  		mce_threshold_vector =3D amd_threshold_interrupt;
> +	mutex_unlock(&threshold_mutex);
>  	return;
>  }

[Severity: Medium]
Does holding threshold_mutex across the entire bank loop defeat the
parallel setup on bare-metal AMD systems?

When per-CPU bank_map is populated, threshold_create_bank() ->
allocate_threshold_blocks() performs the MSR accesses, kobject creation,
and kobject_uevent() calls that dominate mce_cpu_online(), serializing
all four active hotplug threads on one global lock.

Because cpuhp_invoke_parallel() reaps CPUs strictly in ascending order,
a higher-numbered CPU acquiring threshold_mutex ahead of wait_cpu
head-of-line blocks the sliding window from even starting
mce_device_create() on the next CPU.

The shared globals can be removed instead of locked: pass a stack buffer
to get_name() instead of buf_mcatype[], replace the runtime mutation of
default_attrs[2] with two static kobj_type definitions or an is_visible
callback, and update mce_threshold_vector with WRITE_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212124607.1623=
011-9-ssengar@linux.microsoft.com?part=3D3
