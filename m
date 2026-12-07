Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649618;
	b=hXysLmjhnBTe+BGYNnHze9/7aPNG2yzPOAHgMaBvDPiH7Cjxvy2Dlrv541OOkX3KKr4N
	 H3ODOJ9K1L+uk4epE7xU4o3vQ+1MXyi8vUdTp+C2AuA94tb7UhQyJAyOf5hKfLI0ia8tD
	 pJllorpp8pwHMvAj1C5VWZ/Tal4ks0MdB3x66LYvc4kEosZyJUD+z3SLsHy6gs5T4JPOM
	 V/p7eX4UJZqzOO5YO6tWOL7u0QnIUTa2dhW6TZpfdwFtQYyQj1inS1bhJrmvG9aHUhhNq
	 OLQN+b010Y/ZJrPd9Y3elPRushnxMxGxZTj06VV5lVeJUX6QV8v8yDKf+o0T/NfmbBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649618;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=QmVMAeUkgIQ38diZn8oJ7dHBZh1WiO8gaiQaRE7DpVo=;
	b=AvfMhBkY6HWZNC1dBvabP0LSmMrIVJmwyxnV/F/akWvLeeQqfqr4SPDHq11JjyEGYCle
	 6oW5kDkD0b9hsp4N17mGfKA/MbMsYJdlTUlA6iKMHKIn0uweZpLoTn1UYRHrlSTjkhUcm
	 MAN/vFD3wZmqJKPg/lXHWeTRvRneWzlkv6ep/nCAXrirHZ3ZEcJBKHTFax2FwekrtNi0s
	 B0zFTJxNqQ66IyluAcJAqB8780S0oRQKQatDfIdGntz2DCkliTUZcJ13cB2crcw2fTnX/
	 qQFVzcOjHKHDIBrDj/LA0CUNtZTrlNUwqyi9LcMwhxrl3X6tFuDzeqpo+HWH3zcbgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N+gaX/v4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0D9606A31D;
	Mon,  7 Dec 2026 13:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+gaX/v4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3012D1F00936;
	Mon,  7 Dec 2026 13:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649618;
	bh=QmVMAeUkgIQ38diZn8oJ7dHBZh1WiO8gaiQaRE7DpVo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=N+gaX/v4IFwPUcXeDd+t2oe3D84YqBOuHYhBab/cP4ipeNd/9JjqwFe6V/qq/lPDV
	 hwQFkYDiZMtVHRet5D6NLuzkRkVjGXN3QHv0edl++woEbi3t5h/ZHV7iMEvnPnjwJD
	 J3P45CJu21jB9Rw8Nkkjuu1h7zfzrKtLxMnbDK93Lfx3zQaw403Pf2vGK+sj8eIPI6
	 mb7mM+d/POM/1r6rgV0cxmEz1KdFOiszZsaUHOLQVs0xdwX/u0XPtB5GZVlWjvPxJL
	 lQFNyptQs5U4fuE067NiZAlMTpcb8j8h6llA5OIFwla9615a4qQVJQy4BvAoY9cotR
	 h6Vgzm9L/izlQ==
From: Hamza Mahfooz <hamza@kernel.org>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, 
 Andrey Misiurov <amisiurov@cloudlinux.com>
Cc: Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261104203049.1031148-1-amisiurov@cloudlinux.com>
References: <20261104203049.1031148-1-amisiurov@cloudlinux.com>
Subject: Re: [PATCH] Drivers: hv: util: Fix transport teardown on
 util_probe() failure
Message-Id: <179664961809.485979.1135782965071681115.b4-ty@b4>
Date: Mon, 07 Dec 2026 08:20:18 -0500
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 04 Nov 2026 21:30:49 +0100, Andrey Misiurov wrote:
> Commit 07a756a49f4b ("Drivers: hv: util: Avoid accessing a ringbuffer
> not initialized yet") moved the creation of the KVP and VSS transports
> after vmbus_open(). util_probe() still calls srv->util_deinit() when
> vmbus_open() or util_init_transport() fails, and hv_kvp_deinit() and
> hv_vss_deinit() destroy hvt unconditionally.
> 
> On the first probe, or when hvutil_transport_init() has failed, hvt is
> NULL and hvutil_transport_destroy() dereferences it.  After an unbind,
> hvt still points to the transport freed by util_remove(), so a failed
> re-probe frees it a second time.
> 
> [...]

Applied, thanks!

[1/1] Drivers: hv: util: Fix transport teardown on util_probe() failure
      https://git.kernel.org/hyperv/linux/c/ee553219316d

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

