Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318432;
	b=U4N78n+tctAGWTRk9Wf+H+d4kQ+P/g6i9dLxFr1anDG2e7xdsCWS0ALBR8NQveh1IrGx
	 B7Pmvqx8RAZA/if5q/ZMy5aCbnuDyijsKvzL5aSXA6UDFZ6T3R1D7e4UO9Qq3ydtd+30q
	 MHXnm52Jz27n9pTFvrvnd8hUWOTJP+bLTtw03934FFfdX3oB9xfcVjOqdOXMXAky6ORo5
	 2A/8LHdQbFzhR4MsKhKmT+diIfvYiAFeS3XPAzSV2aSzfSHnQ9Kqg5JXp+bhwxltPa8DD
	 KryWGmZCEAZPOhjEnfY1msa+amEcGwoxIwIPrxrLP0eeWlVNaqeyy+JE24wj+WqHFXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318432;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0ga9guZzuNZCpAHt308mcc5Vlf4dJh5V6DR8CXpNHGg=;
	b=g5/2QhOIzg64db91FYdib5sFBtDuvyYrwVVLQi87hpaWWtsP1h1iSAhROLu6sNuHrcjk
	 pWgXeQJfX8LjCh135C/yDf7+bzVVyUfliceXpBB4HGfhbIoTH/GqiXpjDyaibhXHMPGag
	 vgTLsA0ZVo6Yzo1DhiBr4auOVMzj+d0Tq1rhF2YuqtjEmp7BwinDCFAMW08KEVvp7HyLu
	 9pM7QWbmir4L5UrJiqewKvjk0hnbKhb2+wpuhT2JYynlzaHo8GFmLaemBIYa3gwQnqQu6
	 qXSgjftpxkjKbeze/TF9mvec/J7fNLi2F+0Cu1YzlMdLz6EYtot1whXDkzoIN/t9ouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dS2zvk+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D236606A31A;
	Sat, 26 Dec 2026 20:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dS2zvk+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B121F000DA;
	Sat, 26 Dec 2026 20:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798318432;
	bh=0ga9guZzuNZCpAHt308mcc5Vlf4dJh5V6DR8CXpNHGg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dS2zvk+Sg3Wd5+cZAnJ9kdVzomvXKB4cPzkMsFkuzthmwTmN8CBR29DJxCkhWXNJP
	 Fvkl3gDOhp6TkzA4kXj5yG8bhjZC3zyBOaUVz/a+ijvrHIID/k+fTSJt23esW/18NH
	 ACoGi8gIMcXSoGp0RsPHJqpVrWi75a9/oGfU2VrZNZ5eoR7rkTbv94MuHmz7ndqrgR
	 al0KF5yeWA/qIHbGyofvjznljdJWDTIP1Ku1itdjUqqcSehTwDDAPrN2RsiLo1w3xJ
	 gqlqR2S6t7omPo6i8sTOWeTMNFtf5rrmpIjFHe22eIcq97Cy0KTynhnRU6qk/Vjt45
	 wR2PEmypRMALw==
Date: Sat, 26 Dec 2026 12:53:50 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Aditya Garg <gargaditya@linux.microsoft.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, shradhagupta@linux.microsoft.com, horms@kernel.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 gargaditya@microsoft.com, ssengar@linux.microsoft.com, Amir Boussejra
 <amir@boussejra.com>, Sahil Chandna <sahilchandna@linux.microsoft.com>
Subject: Re: [PATCH net v4] net: hv_netvsc: Preserve RSS indirection table
 across device recreation
Message-ID: <20261226125350.154e8bf9@kernel.org>
In-Reply-To: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
References: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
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

On Wed, 16 Dec 2026 22:28:29 -0800 Aditya Garg wrote:
> +		/* Validate the saved table against the granted channels. */
> +		restore_rss_table = netif_is_rxfh_configured(ndev) &&
> +				    dev_info->rss_indir_size ==
> +				    ndev_ctx->rx_table_sz;

There's seem to be a number of checks for indir table size in this
patch. Please TAL at ethtool_rxfh_indir_can_resize() etc.
-- 
pw-bot: cr
