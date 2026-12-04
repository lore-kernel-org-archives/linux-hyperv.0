Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369414;
	b=0GnlhRYlIh6O968CHYE2caRPpz3Wn63myYHtJ/ET/n4f63H8CsmkBRVoXXKVkQvIPvj4
	 eMFKRu8GafmQirFoMk6zK1vgHgeZRj1EuwdfWOot0DMiOoL4iQoJ77LJ2UGknCpM8SYcs
	 bhujv47veXMOgplnTtPKVt6MJPQG1S8/p8N56DVSEYMMxenpxwd4LjXJqYfXHdzZEDFeP
	 StJG5gOc/C2OwTPKL87zo61Jw1Ud8KLtDefbxttFAM/qEjtAuyos+yEMmUeom0IhPYC64
	 gpZxi4odbkp6NMCSBOHRUI8UtfrK6RcX1baBLU/GEqIUzRM8AP3E/Wpfzwg1mfe+6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v1+9iCdX+JSk57b8yRU5jQ2rVWJku3cxYRmIIJ63yv8=;
	b=yvsgc7maUAV4WbuA41VenBlKj8B76S3UBYRjzasQJhpT0/3JGXTzfA+wazD8cC7iiqgv
	 zg55SLVVWbdg/5akMV1ckOOmeA9qV0CTF0cSi+524sbgi6MlBuH4Vz9pDH20emnGEYMa/
	 HcRlCsWbrpFw6JoMs4RPrK8cgktwmc6DU/E0eIZBjE/tu+mPNjlfltc7zM5/8JhF4IpPg
	 OYyJaKOb029MLzM0GcEdaXnJjzvlXe3a4Xp83vv/i0d6CFWD/yzx43xbV/erJDtfJgnit
	 2kXRDMUZDxdDcd1s+KQwoU5QzS5SsJrCj1uLjkbRTezqYykFBn63yXu7WGDiy6kxBEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0hPowAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC428606A330
	for <linux-hyperv@vger.kernel.org>; Fri,  4 Dec 2026 07:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0hPowAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FAA91F000C2;
	Fri,  4 Dec 2026 07:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369414;
	bh=v1+9iCdX+JSk57b8yRU5jQ2rVWJku3cxYRmIIJ63yv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0hPowAwjBR2BqhEynmNjtfb2htJTg7nqu3wgERecJvDR88AfUgaeefTgN20W5gMA
	 h2V34It8rA7IJHjlHnqTIxgN81Z6axe6kmUknpFnD85Cyb/fuhufqlX729NoI0z5yy
	 BQlA67BjBqi2DC1ArQG8MonEwvXfRb3khkefE/pukFoJ2aRUHsksZJVq66bgYT/xMQ
	 HmIS+0W1hyDBwbMzEh8ChaedKnaAlbelJoMtYPQdSPEqpH1Fcv3mNIsnoTG85N9XH/
	 io1ELOMnyHJHbAoRC5MiAn2Fr1AeFjopqDSK/e6huBanl2wbubXARlUEZEGafyZTiE
	 uUyqcP/bBqZww==
Message-ID: <sashiko-outbox-249313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clocksource: hyper-v: Drop the non-x86 compatibility
 code
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWg=?= <thomas.weissschuh@linutronix.de>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261204-hyperv-clocksource-cleanup-v1-1-a4f1fd3c6bdc@linutronix.de>
References: <20261204-hyperv-clocksource-cleanup-v1-1-a4f1fd3c6bdc@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:30:13 +0000
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clocksource/hyper-v: commit message overstates removal of
  non-x86 code
--

commit 55a664b1fba1bbf3eea2b93ebb263aa00de4e3e6
Author: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>

> clocksource: hyper-v: Drop the non-x86 compatibility code
>
> The clocksource can only be built on x86.
>
> Drop the unnecessary compatibility infrastructure.
>
> Also drop the now unused driver-specific define from
> the architecture headers.
>
> Signed-off-by: Thomas Wei=C3=9Fschuh <thomas.weissschuh@linutronix.de>

[Severity: Low]
Does the commit message overstate what is being removed?

This patch only drops the HAVE_VDSO_CLOCKMODE_HVCLOCK vDSO guards in
drivers/clocksource/hyperv_timer.c and the macro in
arch/x86/include/asm/vdso/clocksource.h.  Other non-x86 compatibility code
remains in drivers/clocksource/hyperv_timer.c, including the
CONFIG_GENERIC_SCHED_CLOCK handling in hv_setup_sched_clock() and the
per-CPU IRQ helpers in hv_setup_stimer0_irq().

Narrowing the subject and description to mention vDSO or
HAVE_VDSO_CLOCKMODE_HVCLOCK would match the actual diff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-hyperv-clo=
cksource-cleanup-v1-1-a4f1fd3c6bdc@linutronix.de?part=3D1
