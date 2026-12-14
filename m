Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272303;
	b=3Mk8jjt/vkHEIQ80+yCh0bRrfGPknakW9VoAfcA4wETU7KN0tA8vrdgIdf/tzZuWhsCc
	 bAwY3XdnFBSQogr8Iry/HfpBbdeaSR0iZwR2EDgnIQnG308PvChqEpVHCeXGW5TzcUAH8
	 Yv8rSY1k/bAbV4fRoI+mR2Cs+MfBfUBev3lR14jSNRfIMRb5JdpPkWAUFEZfLwjQ6yJxo
	 JVaOIp5NKZgh5HEZjrTHVdJ6aKG8i9bjerjSrzfCwSua7KMH0i8GA2kqykOuxn1lSGMwy
	 z4V9bgXSRXKJqxYmAzI+FIEQHa9KJLUslVswTtFinkm+KYg7XLHIqxA+GuUwoO1SPSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272303;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5idVf7xKU1vrXoXI7QZTIfIEhC16Z6GQYqgfpdGGt28=;
	b=iUXORhBL5eQrSW0kv/hy+IE77UqSCClLDVdAB4uhzOPvkva5KwwW273V5lOMqjboMw0o
	 bt+gfLFdkLcihD1skWPTiIxsZlyPPdVBZ2S1BI6waF7PkfPGzW4MiwBFnLEVxX5BK3Gmj
	 5M13zcHezDdl6Zn28IDulBluXi3nrxdMQGMXYRcKz/xs5afXM6+LZCgPYNAiW8Owezp1s
	 XhhImH5+Bis87pviO/BpT/+i7r2dhdYS8EoGgrb52slTinSESbSE2Gx5pD6CyUnzi6Ef8
	 YZrkGtcy4wjTj+HPLqT6m87s+krs/blfWBTLqoibN+NTjk52nx4LP8cGXW10p2udcPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DKtx/4fR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D1D606A31D
	for <linux-hyperv@vger.kernel.org>; Mon, 14 Dec 2026 18:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKtx/4fR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 084891F01569;
	Mon, 14 Dec 2026 18:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272303;
	bh=5idVf7xKU1vrXoXI7QZTIfIEhC16Z6GQYqgfpdGGt28=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DKtx/4fRd4F39Tku74tXm+lAM2YlADWi9YfKRrW7VKkiL7AEybiLe3cviom6rYvsn
	 n/EbeZUlMx0DgpMIqh2DWv9qhnO/2FQufT3PNq+LUUzW/8Y8kn5ibMjiE7x2GpP4Wn
	 iSw2pMcU/H5siSEr5MHBN+WC9mYWeCeaxr9MzxWF+gCJFxPq0ZiyMswhfdZ6nR2GUC
	 zKrukvPeJLe392tXrZyoxCo2cjGYIHBY6b8O1va2GEgWwHsmpkv4Rivk9AEfEtZQ42
	 j3zXf5BqBuG+cMGjyczIjM0IWeci89ZZtJDzq767CMogk9XQcyHXltsvpwz9l3Y4+o
	 ySnBv0gC9Q2qA==
From: Hamza Mahfooz <hamza@kernel.org>
To: linux-hyperv@vger.kernel.org, Hamza Mahfooz <hamza@kernel.org>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
 Muminul Islam <muislam@microsoft.com>, 
 Anatol Belski <anbelski@linux.microsoft.com>, 
 Will Wright <wwright@microsoft.com>, Chris Oo <cho@microsoft.com>
In-Reply-To: <20261202221340.334560-1-hamza@kernel.org>
References: <20261202221340.334560-1-hamza@kernel.org>
Subject: Re: [PATCH] mshv: add ioctl to get hypervisor system properties
Message-Id: <179727230293.979864.3164666819462915922.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:18:22 -0500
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

On Wed, 02 Dec 2026 17:13:40 -0500, Hamza Mahfooz wrote:
> VMMs need to know about some of the host capabilities before deciding
> how to configure their guests. For instance, before creating SEV-SNP
> isolated partitions, a VMM has to know whether the hypervisor supports
> them, which the hypervisor reports through the SNP status dynamic
> processor feature system property. However, there is currently no way
> for userspace to get hypervisor system properties. So, VMMs have to
> have to resort to probing (e.g. by trying to create an SEV-SNP
> partition).
> 
> [...]

Applied to hyperv/linux.git (hyperv-next), thanks!

[1/1] mshv: add ioctl to get hypervisor system properties
      https://git.kernel.org/hyperv/linux/c/5195e9cbd13d

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

