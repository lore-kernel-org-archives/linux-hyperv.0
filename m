Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753557;
	b=FnUlYN1+1X3LCv4V60D6N/0N3kmOXdbw85ISqzSMr7doSLrNOzI1ntccVBIO+/QC2fMf
	 ecFm8eZTHZMKVM/mkstSE8P2wpLQMmkGuebOqfuhS1F5JqLImeXT3H1CL2drh7yMUYTLm
	 IHXXo99HvTVUsx4yUs72INtANnhlXKoOPNPSOUaTWh1YhhNx/7r0j2xVT5woyQhJnaDEp
	 rniLFJVrlimonSJ46VRv5VQKOCXOmuPbKbgvEnK56NVY1KANEkU0vPRfrqJTYpyV2PjcL
	 Vlj0mrxsjx3Xi2hV6rU3D6aHOBFeLSeCKJ8tR3cWI39HaxUmqrp2jvqVPOMIOTsQY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753557;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4XcynF8AzqVLbJnW6crg9vdC6gSZURIyMbaxSVf6A4A=;
	b=afSpSuuRh3d/UG1USr1M0GDPSD28zBxRivNiyxgV+6N7sRIhbUT97PyDdLuJBfg9PkY+
	 1g+RlMrOFTwMgU3gebyN6ZUIKtr1qN19mM+o8FAypw2pkYL1mpIzzHVkL3OJXfIwG5+kI
	 Bo7VPKEyl8+CTHBdvCGltVTYdGtbIa28nGNJ431L3aQ4GhL1d5Y91ZJYSuyHvAfIaYuN9
	 HrjQ/QNld6bATcOKvDqkMRem0BqrwU8lPcoM/nkOLApVxWO0Ycl8MNfV7WleWMGpEx9H3
	 Qu5J1bYSZpuDFxbeNzAhZTGqoHoFKFKfqSR2hxdt9kqexOJd1tjAMZtJ1n8OYK1F7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=dyTWn2U6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF37606A31F;
	Thu, 31 Dec 2026 21:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=dyTWn2U6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=4XcynF8AzqVLbJnW6crg9vdC6gSZURIyMbaxSVf6A4A=; b=dyTWn2U61Ih0gIAEvqLHrpTZye
	Pyu6/+m5esAHmhAVrIBYQikHqESWIye6LdU0/vMF2uPmkgyg9keigN31736HXycbXKMfZfXG2UKm+
	UnYvQk5+B/iaVCiGvUzD8GwA0Fp4UVfpjf7yprEKHuVfpiKkrZ/CraqsOBR+6zZUR7CY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjNxp-007m2L-8k; Thu, 31 Dec 2026 22:45:37 +0100
Date: Thu, 31 Dec 2026 22:45:37 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tristan Madani <tristmd@gmail.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Shachar Raindel <shacharr@microsoft.com>,
	linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer
 allocation
Message-ID: <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
References: <20261231195222.4076988-1-tristmd@gmail.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231195222.4076988-1-tristmd@gmail.com>

On Thu, Dec 31, 2026 at 07:52:22PM +0000, Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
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
> Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  drivers/net/ethernet/microsoft/mana/hw_channel.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index fb9f38f65911c..9cacbc76fc339 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> @@ -470,13 +470,16 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
>  	int err;
>  	u16 i;
>  
> +	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))

Why cast to u32?

	Andrew
