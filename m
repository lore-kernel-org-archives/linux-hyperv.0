Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180993;
	b=0bTqQ1+wSLy+KZCFfCZ2VFJoi7U9ICvJH/IlTKq/i4FHnv+pm6wL0C4wZjwWkQEOnSY0
	 2buvQpZe5MUvALXuL0eErg09y23s9jmKpkKtRX1ggXIXGqujLZDYZyjx+mwT10NXOHMQT
	 5v3J80kP+bB/dAky6fPzk7q6zSr7CU18GII4zSQrg5tjrMzaim+GObdTRh22ZH48rlKfW
	 aV+R7xZOodwdkSCSAUXBPyiUWvwYgY0n6UikwUxNlYXpYOs8y0glH2su/631ZZEQwiAuj
	 du95YJFQZf/RPQwRPevI0yxf0G9DjYW1/6v33isTijHkduUqbbvj713fneLKs2YJoVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=bYkmmNqVnkBYoMR1iSq3TQGTQxQXdw23FRlbJNECaIMhQGEep8FKXmneUAak+zym2t2k
	 PUw2TH5txvh6lkBgV2qqY9hirCzYY86XZUQtbs2PRm5a3xaiLRAWzVNMDqxlevk2ybkJe
	 9enKktPFcv8ZmjAfrIuaCHmDZydkFiwrNZY8X/0ti57mkbjm4d1bHEZ8s+jhj5d3HQPmd
	 +SmkZX9BesktRy0+6hKCg3vA+S4KrWHU9po3/tBUOySGeFmEyLzuRPn44aCdhsJzyYlJV
	 V4zPsLq3r2mgR30oYtQGHrJNE0KpiEcgWWGnBd1wyGRphd2+7ljlRKHZW9fMOhx7AyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+QAPE5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9E2606A323;
	Wed,  2 Dec 2026 03:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+QAPE5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9E31F000C1;
	Wed,  2 Dec 2026 03:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796180992;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z+QAPE5x6XgCHKNyMofSaLQncTo9BeiZEgkYUAx6TXlS5R1Zos+sfUVPPuYr+vCmT
	 HLznopMVNImuBlAiWDGJYMo1Fk9N8INyKTL3pecOCy94aH1aQ0pRjIu0lZ08l0aCYJ
	 XrHvKypBe0yAY4Gc3RBgEts6a8hPIuhuu+tXNG90UJGmUdeBBL2ZRtXv9FWTW9b3G9
	 P2d+HjPxPwds5GJ4hOsLPcUdebVkszfNluMIQDjDQnNxAu0oF8b0xaPsqvsVz3GGp5
	 TpTLsXGiudIlAT2BVY7Jptk8Nl4iQxlC1e1wZzBkcFyrZ5+bPWoPNWfarHM5h5UAey
	 kJnsQhE8BRRUw==
From: netdev-bot+sinfo@kernel.org
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: mana: Handle CPU-less NUMA nodes when assigning
 IRQ affinity
Date: Wed, 02 Dec 2026 03:09:51 +0000
Message-ID: <179618099162.3305.14943192357429817825@kernel.org>
In-Reply-To: <20261202030600.416477-1-thnkslprpt@gmail.com>
References: <20261202030600.416477-1-thnkslprpt@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
