Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290023;
	b=4bzEFIBXu762fFtKooi4sDYid6ranXsgxE4r2lr0JlgPp3JCOu4NPmbU9jaF8EYnyG+s
	 HalXW8OZgmck5HpAXvjWsRADcFqS90eRVbRDEKG2OsSNXY7YzkH8drmG4njYIwHU4DHCW
	 WAux0P3+IrqcJMCbjPuAWcOnq2fZC6L3eUP9JmvVwaO7poCX6dab7gV3tWf9rAgr1lDDF
	 88LtloUdtbGDG0PYrXmD0u3OyeXEd0AYsspNmwc5QIAtEFseyDTOh6qZTCDa5EMaAI9d0
	 pcGicklvHii21JCFf70iyZm3hOpNmmB4uH21MXLdl5Gv+FRoel0RSu0LNbIeKnpserg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TZg2yKV7DjH/CO++GJVb94MsOpE3vzYpfTLhHf4uUmE=;
	b=kkhcx25wIRD2JTpAXkUsOBSQw+YFtoasPBYn2bWQc33CntX0UbpeDoZOsDi784vLi7LZ
	 bOW0JnpmlUk5h9EpgIUGP5KDQG4epyhta0PaVvxfHILmd5J3urr2KToNHmAyke+LHEN/K
	 3PoHIMbr78Gu5k0k8kMTyMMLg3VdTcn1VjGUkqFxwecHr30SRyEkMPJDQpk39WTALGxm6
	 WUpaXSHKM2ZD23I1dyOTTiRStnID6yVHu4NAb9h1jDRcI/X+119ckRGw1j0Hj5Lg48YnZ
	 RNndBOmfiZNHMMOnayIz9KJMg0RCCtXWruEgqQadKPozJ/YmieyInhcc5fA0gI6Ciiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/kPPNnb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABB0606A329
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 23:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/kPPNnb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3931F01569;
	Mon, 14 Dec 2026 23:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290023;
	bh=TZg2yKV7DjH/CO++GJVb94MsOpE3vzYpfTLhHf4uUmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/kPPNnb3/88uDmMsg7s//mOB/0IELd7GUR4M0UDukdWxGNdrxI+9KM4PEiPUq5Ah
	 5c0SjwlIZV5Fto/S6X94i2TfrPs4M7lg+nXZ+VsUnBFBbzdTFcRseUxdFtX5wI8Xis
	 mKvmtwzTAl3eaIQvpvLSbbXS1uCU52PH8g0IZXhaEs1eC3Z7/noTZC33GfTveEDfLQ
	 lK3wZQvv2HSx2cYFFJjewIXUZYS3C2QPnKHSzT2RBScrYa340e6ChYig/t7tfbWmAB
	 bS5skuL8oU18m/+gfKqH9dodbbg8IdWgqPuR72x7OndDMxmzdOTq6b7rlsHM0JZsFZ
	 oDzVCWWDqNOWw==
Message-ID: <sashiko-outbox-269607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kameron Carr" <kameroncarr@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v1-1-28251500a552@linux.microsoft.com>
References: <20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com>
 <20261214-hv-rsi-hypercall-timeout-v1-1-28251500a552@linux.microsoft.com>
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
Date: Mon, 14 Dec 2026 23:13:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: hyperv: missing Signed-off-by trailer in commit message
--

commit 102858ab7c3349e18f34f82b87b8e43e9bfe3838
Author: Kameron Carr <kameroncarr@linux.microsoft.com>

> arm64: hyperv: Use a single helper for all hypercalls in CCA Realms
>
> Consolidate all Hyper-V RSI hypercalls through a single helper function.
> This will allow the next patch to add timeout handling logic in a single
> place.
>
> No functional change intended.
>
> Suggested-by: Mukesh R <mrathor@linux.microsoft.com>

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required to
certify the Developer Certificate of Origin before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hv-rsi-hyp=
ercall-timeout-v1-0-28251500a552@linux.microsoft.com?part=3D1
