Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833170;
	b=QrDv5wRb1sk0BjMtzFRejAB2UDMEcy1anY++f92p2jacCax0/jZrSvB5MkkpXJ0U8d3d
	 meZSdRgtCz+pfP1SS+d6mlg/CliLQorKYxFl7oqw4R9mlcjZHLXDvG608JFb5w42IPjjy
	 5wwxaXKAbZhRcBOMVRa+NYa9SxVZL9j5+NhAvZV8aAHfTDbVOORIagf6rD+ji5/StdlQM
	 3avLxIQxGTsesIgwrYRNlmUhr1ACMzIo78lfs2MBBbod3tFX4SeagK5HLLc53bN3QQKrW
	 4K8UtzUwpko9ZJlf9+I9eUUwiwQwtvPBm5RKmMLxaJGqxYMuMxE8Ah87wUHq+RifjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KCjdYGc0zxjCaYndWUIlxK7Ds4pQ415JLtUTeERfvRU=;
	b=ws3LFUezgZOmHBHzTpE+3uwXZIfjnSRC7JlLOZerrTtqLF65Szex7daaW+1pcWZs+0qC
	 avAwbItZNA6mUPupFt6mlHyh32hSU1+LDA8X7R6a3LL+1ATyPhA3zMnyM85+h7cUqbsEJ
	 /3bkCXM2aZGAD8rKjNyF03ORdUq6tW28k36p6e8GIzVIlRTk+sH7xRWgh1sT4n3gCkoTx
	 GyrwsxEqvHGe4boMcxqoJ5qKiHUTLNFc4Pro9ZFlyiLcefcQaVSBHzua4nIkSyMkoGwV+
	 /7YCq4QFUF9Mn5vwVqaHz5BQ9mUmiYP8hWQh5vvFJ7MCHxiWcqDY4TrC6ZN+1iWClsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmENmJem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FDB606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 19:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmENmJem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B402A1F000CA;
	Fri,  1 Jan 2027 19:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798833169;
	bh=KCjdYGc0zxjCaYndWUIlxK7Ds4pQ415JLtUTeERfvRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DmENmJem1kgFOg0ESMbM3EzvWJE6kGdsrGu7lvln1RcVSKDbA10buF/azyHiTYF9u
	 BAB8Ga6XkLXxuE1MxBMmYHX1K4Q09HUnFPLLEgn3o8EnTiys7eWfXlh8BY4fQM2Emx
	 ibfMKHLVL/vtzF3Me1vC3Q/tQMaPqYhp6Uahctbdwmr2apq2tlYicWcD4XdOokigd4
	 yHQltY2R1OnpyRDojUa5nJn2NbcsANCQTkHgs1OALgjTWJKNoi9oM9Thais7VFVpdc
	 dcMqFDVN5AjHU6R2gUZy+QF/wuQ1/Ie32HPicO84YNZDrRxVzpyQ0zQre18UH68G12
	 AACg/wq40V0Ow==
Message-ID: <sashiko-outbox-294985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261231195222.4076988-1-tristmd@gmail.com>
References: <20261231195222.4076988-1-tristmd@gmail.com>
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
Date: Fri, 01 Jan 2027 19:52:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mana: false commit message rationale and unwarranted
  Fixes/stable tags
--

commit eb12b52bee1397cf48e007f51a317ebe4c2e13fa
Author: Tristan Madani <tristan@talencesecurity.com>

> net: mana: prevent integer overflow in DMA buffer allocation
>
> mana_hwc_alloc_dma_buf() computes q_depth * max_msg_size to
> determine the DMA buffer size. Both values originate from the
> hardware channel initialization. When their product exceeds
> U32_MAX, the multiplication wraps around, allocating a buffer
> much smaller than expected while the subsequent per-request
> pointer arithmetic writes past the allocation.
>
> Add a check_mul_overflow() guard before the allocation. This
> mirrors the fix in commit 0c5517452422 ("RDMA/mana_ib: Fix
> integer overflow during queue creation") for the same pattern
> in the RDMA path.
>
> Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network=
 Adapter (MANA)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Is the commit message accurate in claiming that q_depth and max_msg_size
originate from hardware channel initialization and can overflow u32?

The only call chain reaching mana_hwc_alloc_dma_buf() is
mana_hwc_create_channel() -> mana_hwc_init_queues() -> mana_hwc_create_wq(),
which runs before mana_hwc_establish_channel() and passes only compile-time
constants (queue depth 1 and 0x1000 message sizes).

The hardware-reported values returned later by mana_hwc_establish_channel()
are never passed to mana_hwc_alloc_dma_buf(), so q_depth * max_msg_size is
always 0x1000 and cannot wrap around (unlike 0c5517452422 ("RDMA/mana_ib:
Fix integer overflow during queue creation"), which bounded userspace input=
).

Because there is no reachable overflow, the Fixes: and Cc: stable tags would
unnecessarily queue a non-fix for stable backporting.  If the check is kept
as defensive hardening, should the commit message describe it as such and
drop the Fixes: and Cc: stable@vger.kernel.org trailers?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231195222.4076=
988-1-tristmd@gmail.com?part=3D1
