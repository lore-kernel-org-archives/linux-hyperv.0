Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903718;
	b=Wd2KLYEepQEDhxBvbkw+V/ksBtXsqZ4jMXqcQ6syPCRA/j7P9K/zqPZZV9KB1pWihwJW
	 sDt/E8J1XuBRoNGsLtxoQ8FrkV9uRCArliaHNDTxb+bFUY0732hNYQkkYfz9f2qG9cyKP
	 jPtllYCZHSKwX1sNkS4mK+ns/wkO496AIwZtnB2h8Qc0TflsiNpC20qz6rZQbmSBjy9kc
	 YgLbUqG6bBtPNF3iii78uvsLOj9+8E2pwJBWiJl2++uIKcZvp28eVj+sks2A91yG7+SFD
	 qR+ancGQevxQHAmWdwhd0cRAgEcOJ1ALI+LDxcHT7BJFN1hkndDhKK3KgxlmG5+TskA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903718;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Y6T7og3QfTOfwaqSjJ5PQdMJYzoZtwJDNl9L+dmtWy4=;
	b=uhfc8jGelPjC0/3/n880CiX2MCeujnp80cAfsipPwOMdXuVLylfGWDV38ImZHnLirxbz
	 tYBfgFlFuy+rjni3vXa9PWw3gkOJL3RMps1a1XY6Bom3mmIoXhYh1ozt7MbaeEj1v/vHW
	 lVWZTP9ejr89WlzbEdKJR+jdgrKHyhlo4Rt9FdeDu7xE4fBdgeVjb6OOoLJGcSWiBI0r8
	 Kz/8ClJ9ClaFJ7u6bKm9GzZ5u7IJ2bFgJUGHBWsIsES3AlfrK9hm3yt78zaQgCFqStQKA
	 cETDdcuUxDIfTPVdmLOWpv6oURdYdmzuzviKf5QRimxeBcmU5hfrriM4PQNcHg/x6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwtZeRvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D10606A325;
	Thu, 10 Dec 2026 11:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwtZeRvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273BC1F00936;
	Thu, 10 Dec 2026 11:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903718;
	bh=Y6T7og3QfTOfwaqSjJ5PQdMJYzoZtwJDNl9L+dmtWy4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LwtZeRvkf2YOHCek0BkqP7j7QUBpDR7cfp0/AqnvZ50fa5RvY/21CpaOw5dnhrl8k
	 9OWX8R14xiZGq4W8eWL1daej56OsRQIaZY7Qif5WfmcTYewQYcwPJe93ycKX0sgf2G
	 6JOUgKNh/Qob4CWgxDIY496Io7E1eSsaefi0modehYlPxu+bvAZH+eKTS2VQvxXH1Q
	 hXOOTBzJzUk0TBwwklHFKgJT8dTR+53vLP5TStFqsrRTiNvQA7TMnyHLaAtFuiFp/W
	 WucKXo1iYpJ84j23KFfnL0CC2igsWE74TsTDcJ5NNwttMu/0dEaQJNFeMesl17Mh4m
	 HvU434X7J+TsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA333811966;
	Thu, 10 Dec 2026 11:55:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: mana: Handle CPU-less NUMA nodes when assigning
 IRQ
 affinity
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179690371674.3049574.4888947113890167700.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:55:16 +0000
References: <20261202030600.416477-1-thnkslprpt@gmail.com>
In-Reply-To: <20261202030600.416477-1-thnkslprpt@gmail.com>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 05:06:00 +0200 you wrote:
> mana_irq_setup_numa_aware() uses the device NUMA node as the starting
> point for for_each_numa_hop_mask(). The scheduler only builds hop
> masks for nodes containing CPUs. If the device is associated with
> a memory-only node, the first mask is NULL, so the loop assigns no
> IRQ affinities and the function still returns success.
> 
> For such a node, use numa_nearest_node() to select the closest node
> with CPUs before iterating the hop masks. Leave CPU-bearing nodes,
> NUMA_NO_NODE, and invalid node values on their existing paths.
> 
> [...]

Here is the summary with links:
  - [net] net: mana: Handle CPU-less NUMA nodes when assigning IRQ affinity
    https://git.kernel.org/netdev/net-next/c/74dc3c318989

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


