Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647522;
	b=eKI26LnQXt9V7Scke7H1tmKaxRQplR85/rEgi1IuC5CUiVG7hGb3M6trr1y1VLltK5h9
	 rgc8cpaTDvD7Tk+rb6E5UbzVUfl1JAOIUtHQZy2aRS7dontAzgUstW95fne8A9mFeEDuQ
	 ZdmobjrSkudjHt4ZEI+zsilgmwKtU6VNkFMFfQ7EjJh9FLiIZ9t5ApiaOG90VwHgUisC6
	 llUamez1Vd67cNGSJYjXWFcZPDDw31JDmWUWctcBdE+PmxXhhl3oduWwPZ5mPIQzwEnF3
	 7VgBsl3EZ6Gg+WJ/0kwNIK3+6p1vJ2swLZiC2k1WNjsB4ADJdO4IrGjxgdFGgizLFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647522;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=0PjSc2lVooL4DVpsdUkscsluUWHB+VJp6LIdnLEOytE=;
	b=Qrj0CYJ2Km7yy1v2lpB7ZDDpaK1degNlBrJuIOPS5JFKMbSRKoIQ4ymNf5wdGbuHT8Ep
	 qJUPr8euexCHmch4YTmF1inbWkZOrqt/i+roDgBoy8XCA3lqInNfnIlfaDjayxHANez76
	 RcFESpqPorXNqfwK2qjjGDxXcmrI665Q3/MCPiubr5+cqQol0wcFpDB69CghUk1t+18yE
	 xnLmTDsZOxe0wq+w2pZO3GNlxMeIeBTaNudxqcjpJ1IH4H5F1RSKMCBmDO70uTCxLQRxZ
	 ESzyJqTtd/wgj6rMen1k2CVynsgH/TvgPz3I/wo/UWzQYDKH05s4Ljf2oGUMVeyRBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkMlOblr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56666606A324;
	Mon,  7 Dec 2026 12:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkMlOblr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759591F00A07;
	Mon,  7 Dec 2026 12:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647521;
	bh=0PjSc2lVooL4DVpsdUkscsluUWHB+VJp6LIdnLEOytE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CkMlOblrWdxniutYFnB7EHOawSsEahf3OfldVs5yNNtCQiyJqrLqkxYhWkKgdsI8r
	 99wXYCZd2LdOHG7u9UBxwe4GZx7SESmDMe9o+qgkid04AIHCX/Jc92XLgbHDa+9rdk
	 x150b1q6VQUHrCxieO/g5WvNGZFXbCV8gG1OPWdMZQ8HYEHcUAOPlAEP5YcOUgz98g
	 kwzXPJx//XTzEouv/dwju0tpm/K105AoUvOFVtuM1NyeFG9gHntFdM5txhQX2sSVoy
	 0xNcsmGxmrKaEyeYkEUFyLuFlo4yX/r5bwF4ufHV4joKJrUOjYo6ehIPF6WXXfe0gv
	 Bzw5nsOqJUxtA==
From: Hamza Mahfooz <hamza@kernel.org>
To: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, 
 mhkelley58@gmail.com
In-Reply-To: <20261107003303.3897039-1-mrathor@linux.microsoft.com>
References: <20261107003303.3897039-1-mrathor@linux.microsoft.com>
Subject: Re: [PATCH] mshv: Change parameter passing to
 hv_call_create_partition()
Message-Id: <179664752137.457364.15070841251287832717.b4-ty@b4>
Date: Mon, 07 Dec 2026 07:45:21 -0500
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


On Fri, 06 Nov 2026 16:33:03 -0800, Mukesh R wrote:
> At present, mshv_ioctl_create_partition() for unknown reasons passes two
> aggregate parameters by value to hv_call_create_partition(). Change that
> to pass them by reference.

Applied, thanks!

[1/1] mshv: Change parameter passing to hv_call_create_partition()
      https://git.kernel.org/hyperv/linux/c/e1c2534a4440

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

