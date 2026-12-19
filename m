Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673208;
	b=GYFEl6xoW5qR89xi8yFPSKHBpdVoM9oZ0CdwPLwM6Yp4GxA7tAIwLTT0i8AOv0uECvaI
	 uh4KyMTNFkXFWVjeMX2qV7Er3csoF0hyAcW0ER11Oeh7TXKqNVDnp2M6wiZuNv+bNgY/p
	 6MiDZtMqkPjpo2x7keu/lImzHMxj4rIhENorie6Cigt+iCreEGU+PPH33XQK/U5lW6BTO
	 R/wBbX5aHzmJbR/QuipDjNCMeIqyS6j3BuvSktDYWG6lAW6t+uNvkTP8TgMmWJwS2NEiZ
	 6qkUMWRH0d23ux8FcP6s9BcScgk9GieyumkTh4CYYZIpg4vsF4a4QplFxh+8O4sHPKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=L7FGxGvInB9kwCrdVy3Ew9r50r2s6USezdPxSuCWSeA=;
	b=pzIGN/xFSX6plEUUdHQT+cg+7P+FwTsNb56hy+ihe71YbVYE69EqHf4oNXIoxkwmw9TW
	 lRjTIAIoz6KXIjxEyAi/5OCP5QCBrQzrY6II3hoAvI2tcKzqjGYoEDhdws+Ys4C9gzvBB
	 MY585hAagnY1JDFMPjMe498nJo8aiysb6y0++791kDKkL1auRRCgbAQ6DNFaaXNzxi6Di
	 B1QMkiIaVwqrtrxMhicWkKMziZ/sHnnTzrx9uNs1WMKIB42Sg2/WoF01WRi0cLPwLnfGu
	 0pAAfIniadEGE15K8hR+pLeGJJ1nGWi0pJDxeql5EonlRh73+DjQDL/vODHeNenHP8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WavFFwwp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0919606A32F;
	Sat, 19 Dec 2026 09:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WavFFwwp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C011F000D9;
	Sat, 19 Dec 2026 09:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673207;
	bh=L7FGxGvInB9kwCrdVy3Ew9r50r2s6USezdPxSuCWSeA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=WavFFwwp++BXHny2l7E3G5rFoO5Ku4O6uwz3A7bjDf11Cjq66BG2LHyhpi2VZEUem
	 aanShW2RromfzRsWHPAdcBNIw80iXL7knemJ6DAKB5sUqqfZ2X+Wpq11zAVlGeM5ZQ
	 +u0ua5pvbuai7PjsxN1Li1h9g1FJuSFBb0mLv/KdGoQqBbU8DJBF7yUTijU/KD9VKp
	 obDskw+yI2U+T163WdpkvlFovOJXTKCLLh3N3g3FtPJ71CD3828Npr+UagB2VighIV
	 mHzAMI8r7cqkAt8mMhJYAwzj+IeZDnAuu/sAu/NlbSF8nNKfnaG6Tz+LTkSWjPtmSc
	 HYjoeLagdYGWQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACD1E39302CD;
	Sat, 19 Dec 2026 09:40:07 +0000 (UTC)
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
Subject: Re: [PATCH net v3] net: mana: Clamp the recorded RX queue in
 mana_select_queue()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179767320650.2238846.5584201052914490499.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 09:40:06 +0000
References: <20261213232829.3313276-1-jmaxwell37@gmail.com>
In-Reply-To: <20261213232829.3313276-1-jmaxwell37@gmail.com>
To: Jonathan Maxwell <jmaxwell37@gmail.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 ernis@linux.microsoft.com, dipayanroy@linux.microsoft.com,
 longli@microsoft.com, gargaditya@linux.microsoft.com,
 hamzamahfooz@linux.microsoft.com, hamza@kernel.org,
 stephen@networkplumber.org, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 14 Dec 2026 10:28:27 +1100 you wrote:
> mana_select_queue() falls back to the RX queue recorded in the skb when
> the socket-cached TX queue is unusable:
> 
> 	txq = sk_tx_queue_get(skb->sk);
> 
> 	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
> 		if (skb_rx_queue_recorded(skb))
> 			txq = skb_get_rx_queue(skb);
> 		else
> 			txq = mana_get_tx_queue(ndev, skb, txq);
> 	}
> 
> [...]

Here is the summary with links:
  - [net,v3] net: mana: Clamp the recorded RX queue in mana_select_queue()
    https://git.kernel.org/netdev/net/c/48a871a505d8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


