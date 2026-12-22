Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965729;
	b=i+B8KTSkI+/eNISZ1EyCBZq/0XETOc3ZBKRmQStMtkJ4JHPkSCWmU0sDUpMcfouc2RaQ
	 b7TGnG32t6tEn4VP3vOYdcBvfRgzyko6Gl9UPgbA7xhi53PpG7a83ihZwDdnqAPfR/dPI
	 doJK/Mtc2s0FiQgJ0Lacr1HXTJpEC32malndmgrzdfvrrFxb23E268Kzmb+vrQjhX7ZbR
	 gf68Kc7lYP6iIxzUe7dvq4idZQgvjPYSqC4jq7hhWc9B0xXTy0FFXWPCInKw5ZW9pSjmm
	 rh75vrrS2Dxh4cwq8sReeKZ7y0jrLq82RyLXYYiidmDBraUquvG231x374flOJHHrQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965729;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RiavWvxX+LLqH2q2wEBDKuwk/Bb1240/IVm/FryVVPI=;
	b=H4tMateEU6WYoGwWI79SB2nJK9xjvH1Q7DEMNrTfz0wUvkLkqoKu8BE5uASYfl6gjzEI
	 Fcv5zFd4w1TwO1oTRQlHFfY3hXakS/n7t0U408T3qzqut2mW0oJPSPCBf0otnonXaL58V
	 IZ1yEVpyqTjvl7/xiY+uhDpF1iVwQu619knND2ARbqJ6G8QaDDNJuoVIad6crhvUqgcsI
	 vz5XrTX9+U4AP4L5y+BW7xQqnvL0/B65prsMpaCEyTk4qSEwfeKMQ3hlRqcV7AtROFsFK
	 3PYxVTa/qTTM5uJI9Ex4w5/KBFWpYrLo2d7dCcQ4fk8nNadfyAx14wD6CIWgbHkoy5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRdcyFmh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149D8606A31A;
	Tue, 22 Dec 2026 18:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRdcyFmh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADFDF1F000D9;
	Tue, 22 Dec 2026 18:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965728;
	bh=RiavWvxX+LLqH2q2wEBDKuwk/Bb1240/IVm/FryVVPI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RRdcyFmhD9p003HMScR8PXf5bTw/3MZXcVUMFaz+NkSU1Ou2o+IrfnvyxDaYzB2HC
	 /mdTV4GmL8WBz3awUcTdPhTggNLSBPovdPCJic6rbKI6aA1dbbznW5fgU1wi/A5eLW
	 0pRdA9hNEXU9nQpQi/s0BQMPTFLM75szfr2bNSuEPd1tLU2XeTRttUE/VfPRe9whN/
	 YElG0pbln1QN4fLR2S8sFKtAh8gntM5qXnfMARmOiEcY3nj7yabmDs91/y5AaNL0UV
	 2o/MDncgjMUrmlDCuWH3UOSElUYhGe9uvlhvF7WdQpA84v7rK0Quuk4WfMpKByRVHX
	 qXERePoB3FgnA==
Date: Tue, 22 Dec 2026 10:55:26 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, juvazq@linux.microsoft.com, linmq006@gmail.com,
 gregkh@linuxfoundation.org, kys@microsoft.com, stephen@networkplumber.org,
 mikelley@microsoft.com, shradhagupta@linux.microsoft.com,
 parri.andrea@gmail.com, julius@bairaktaris.de
Subject: Re: [PATCH v2 6/9] net: hv_netvsc: give up sub channel setup when
 no sub channel opened
Message-ID: <20261222105526.0c47e6d4@kernel.org>
In-Reply-To: <20261222125904.95118-7-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
	<20261222125904.95118-7-ernis@linux.microsoft.com>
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

On Tue, 22 Dec 2026 04:58:57 -0800 Erni Sri Satya Vennela wrote:
> Failed OPEN attempts count toward subchannel setup completion. If all
> OPENs fail, setup can still try to program RSS and wait for a host
> response while holding RTNL.
> 
> Count successful OPENs separately and return -ENODEV before programming
> RSS if the host granted subchannels but none opened.
> 
> Share primary-only cleanup between the setup worker and synchronous
> attach. Drain the creation callback and clean up all registered child
> NAPIs, including those for channels the host did not grant. On
> synchronous fallback, publish one RX and one TX queue.

Acked-by: Jakub Kicinski <kuba@kernel.org>
