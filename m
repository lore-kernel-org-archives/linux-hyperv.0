Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735518;
	b=HbnI52beEpjG1Yu4FnBuWOFk6qP7n4zIIBm1GW9SxjXiljdZ1zG8luYJ3ZJzv0EelfiU
	 Ga7vpss3+JQI+scOjGcVCrgMX1ErPQVUt31D/rU2S/2dsuZAXElH2TvcZoeRB0xiucple
	 4hJqkLgjZdMCb07BxbhcqYf0G8+5pfgEen9SVtm1A5Vdt5cEbd/MEfWx12X0viawoCNWS
	 3M2gjAAJSF4SzhtuoGxlnL8w5FhyTfwhQHc8PsZaGIpnvq9gM+o+Quh6Qybswn+apnvf2
	 OBSlcl8jOhrT1RO0n2VOA5U+ko8EKiEtgPDOfFiPtzQ197ZNYPfa8xqIrQZvKHUtOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=A2shM+wRH4nPpI7OlnFZbODjh/pNYLPeJtIHLk32uBfhw51l204YlRywQ9f5e+zPv2Ng
	 t8r4DX3//wguaKyS0pC7uP8t0BKD/vtgsxEFHB7w9BDVJ1IlEDI4etgRAXWJkCNa8+rd4
	 2k/O/sMreJaKM6VrFTuBV90RZd4iOA7nCTMfN5iSCXzD2sJd5wlWqfHu5xAv5KLbzvONj
	 V1yYyPBc8rUeZ0EVSlwLHsBT8SAukwe42rHfFK5n9YnidBAlGS7kTwXLuFgYUSkq9NYAW
	 ozYZN6JUnhCzog5lJ5rsauRBSaEIujrNP/m9TOdXm7AyLkh6KKGBnBTc4qRwovVWXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBAXIuyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDD3606A31D;
	Tue,  8 Dec 2026 13:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBAXIuyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B673E1F0092B;
	Tue,  8 Dec 2026 13:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735518;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QBAXIuyW45V5o1n5YbZDfbFvhOCcNgqvZduLmPH3m/UkWUbGBKBMfQPlyP6056mKZ
	 TfkH0IHny0uCKdtH65Qq9XWBTw6DykaRkikwQ+kPlli0BAfw+6Oneq3hNUA99rAHub
	 o2b4X4KBuLiiLcfdkWNZ2vKrzv8+G9NBJfxTHNj+ham6xUjN4ldlx91GAEOtua9ylH
	 q/tm9k4qNSWrLEKX2oKYXQo10IRFL6cAkx+XzIQ4SN1v2uuYCIqCF+ZPOTCsHv+XJg
	 GgSOPcG2JWvsN9+nZvRGzYLLs21s/i4eeHrtmcMx8teOFJekM1BhMt6KWEdh+Chq83
	 0LNCHIjcyZ41Q==
From: netdev-bot+sinfo@kernel.org
To: Zizhen Liu <pointerliu@126.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] hv_netvsc: fix dma_range use-after-free and SWIOTLB leak
Date: Tue, 08 Dec 2026 13:11:57 +0000
Message-ID: <179673551732.3307.3093319405212367708@kernel.org>
In-Reply-To: <20261208130836.3872274-1-pointerliu@126.com>
References: <20261208130836.3872274-1-pointerliu@126.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
