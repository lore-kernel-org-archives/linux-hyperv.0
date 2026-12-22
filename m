Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965825;
	b=O00VUpNpMHxzrcv8JSivWL8T1EDHhY4Ob5M/1xBf3hzddOdveeyLELOb4YrvJCg23as/
	 GeuAyHeB/AZ3CbUL2GLLCV6DvCRzDLMCxwCqCD9OBBf419pPItz90jq6vm11dNmSbCpml
	 XaQiqs6MZ7mZcsRs1MWXPfF2xnxoVATKSnHCgKZ8aT6ptRT3ZjIFwaxIfXxXB0C8k2Dxm
	 nsxMeOzwxRji6rVfpFzKK079A4/vp2vyAfsZAgKV3tDAXseJqYrf2BLp+2ELH2ymxHeaE
	 rNudc8H3KfB7GlIsRlvZghuKq/Y9VwNRJaQFVN0Ydoqqa6MyNxcZmdvDX7W5estS4uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965825;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7a4nj+9UOEnugYbHzFLbh1YhyGqutxvOYzZ74s+5CVo=;
	b=oDhz9j9b9tltpLs7HxWCJ4QxzPRqIRH4jGs4fQ/iL4JsDx7QlyF7DBZNjr7zGvPoHs5s
	 QmE9n3TTNYBHEAvkO4uGYvOGEFd3aOAoKVWOPtSnTrXaiS3OJFcoUhMyESd50xdjUtwcG
	 FH6JGXfyeo3GAtIJ8bWa1617++goI+32Gd2SqQu1A90rQ4jDUP1zhc70RDfK+0Om8f9lU
	 x+o1DDw9O6DbAXN8kwt3zLrsG/lAQVjnzhcrbSv/590vcGzLrO1UO89xvlcgktdsk4vi4
	 63VC6zYLoRZWl3H+h43MG5FNmKOXbbmpGPPQ1TVbnW6T2tdkgj3Pmxi9PVFxEpa1xbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTAkKfdt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA51606A31A;
	Tue, 22 Dec 2026 18:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTAkKfdt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418711F000D9;
	Tue, 22 Dec 2026 18:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965824;
	bh=7a4nj+9UOEnugYbHzFLbh1YhyGqutxvOYzZ74s+5CVo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JTAkKfdtiIb5OIupsuLdXdfuhp5ud6Ey0cM1W877soqkxv6/LkmEnZVMYkC/YJufz
	 hTzXPkkOxq/+QBjrbgJIAVstXvRRoyJ2+XS386Rn+vwBPvfS2OdOxx1H2jumtCdsp5
	 +9HrgBQBn+zEieAAC+PSbJ0jDXwNK/2swUx4tOK3XIeXlyf9Rc2xBKcK+HCOxfkaFr
	 ZUW44JjeR6nclmcWV8xuiSzcGpYL9BPslcGzZxP3/aCb83A+zK4RcQr4HLkm62bT6w
	 VG9h0/5yWihzePackeJsH/p5+vdtqLR7Nsl3wrZ2f/6oQ+s4G3Va0hlKKchKBiZERw
	 Cyc+ElM074vgw==
Date: Tue, 22 Dec 2026 10:57:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, juvazq@linux.microsoft.com, linmq006@gmail.com,
 gregkh@linuxfoundation.org, kys@microsoft.com, stephen@networkplumber.org,
 mikelley@microsoft.com, shradhagupta@linux.microsoft.com,
 parri.andrea@gmail.com, julius@bairaktaris.de
Subject: Re: [PATCH v2 9/9] net: hv_netvsc: do not wait forever for the host
 on a rescinded channel
Message-ID: <20261222105703.1b75f6e9@kernel.org>
In-Reply-To: <20261222125904.95118-10-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
	<20261222125904.95118-10-ernis@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 04:59:00 -0800 Erni Sri Satya Vennela wrote:
> RNDIS requests, subchannel setup and send draining can wait forever
> when rescind prevents the host from completing them. A waiter holding
> RTNL can block removal and prevent release of the channel ID.
> 
> Check for rescind at one-second intervals and stop waiting when the
> primary is rescinded. Return -ENODEV from request and setup waits, fail
> synchronous attach rather than falling back on rescind, and skip
> rescinded channels when checking for outstanding sends.
> 
> Stop TX and multicast work before RNDIS teardown. Keep RNDIS requests
> alive while the receive path uses them, and unmap request DMA on final
> release. Discard unsent batches, but reclaim outstanding TX SKBs only
> after successful ring teardown.

Acked-by: Jakub Kicinski <kuba@kernel.org>
-- 
pw-bot: nap
