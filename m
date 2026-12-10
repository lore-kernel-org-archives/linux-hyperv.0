Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919534;
	b=RcrxpyJJTyR440EeMna+hjgZOgQMVraDOSnUvhDg2Dep4jw0J5WH6onxdu7E4bj9TcrU
	 sR04TOXFxO8QpxXwC+ghmqnSLktr2d0WnLTVbGD8MWTjrJbQQmgxX4I98eO9474MO5DAv
	 taSQsr6DjhJSroFvTKMYcpipfIKfvwpRvDKK5nc7raESFoDXVAXAmu93Nt+X8zfNJmC7U
	 AqewxY3tCOretkRIZx1yjwBucrLi81xoLyFDf2mILNL3MvfHyIDTme4eX3rnoh28BHOKL
	 NeKBR+xj1VWWPtXxuiT3VgO+IbkhlowCNpj2jgj+Lh4pywmERZsCRqs2X40H6/y8O4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919534;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=hsG8+2pmUFqgPZZxipPCXB2Xv9prdSt9kQuzjd8XlBs=;
	b=15lxJkqYXm6hSseqz46LdoxISCTxUyxg5swV/bKfLKmTslSxAnmY82mbb1UPmkvsJ3Q8
	 RZ+pYAiDEKuKSOwB+dmwAkTZZjaHtv20s50HUhAUvL6E05guYJALi4FoyhPwzepMnwUCS
	 I1VaCuUogxotE/FCAysKYGlxox+CgzYQ+AbjvHX574eeCKBjMGtdg+ZRv7HXD8RQNmMrw
	 Tlrjj6CcN60rN76oZni9aurvrUSKtMgqotpti7eYKQVPJus9C045E9ozTaKOx8gG8oVJ2
	 vU4q2+XTQv9sbLJvztyjsYYVJFB6BgkzgeBCQJiPy/c1q4BgZfumHboOm5zCnpFmgBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCM1uRir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97927606A31A;
	Thu, 10 Dec 2026 16:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCM1uRir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9BF1F0092B;
	Thu, 10 Dec 2026 16:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919534;
	bh=hsG8+2pmUFqgPZZxipPCXB2Xv9prdSt9kQuzjd8XlBs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XCM1uRirnt3p628Jn7D57HHNJHBOcUOUNMf+IL8Uct1AUTUrpnKWgNm+4IXxz/ZQu
	 fsyX3J0nBQ4Kb/kgWSmmGPDx/xjqiaHPtE3FZYXlQ6f4Wdf2DVWAI2oo7gWqlr693A
	 xCDOUFwvZWgpZIq3V0gI/4UioE9QZiMLq8Io7lJVMN7CfsePRn6dYRVvsDyojmXTA0
	 jMVsOFmNqdDTgSq0AzFZUSI19IqJtuu0WpgdomzoGYkUy7btxzEspLKK/NJnClpDNi
	 WRMkpUf/V/1XVbtITZdhAfB5f31gYbip//5qYuCVw8oD5nw95aVO6YUdHu7gijuCr8
	 y3AeRVHxUfcYQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: haiyangz@microsoft.com, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: wei.liu@kernel.org, decui@microsoft.com, lpieralisi@kernel.org, 
 kwilczynski@kernel.org, robh@kernel.org, bhelgaas@google.com, 
 jakeo@microsoft.com, linux-hyperv@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261206014239.3413261-1-202300460064@mail.sdu.edu.cn>
References: <20261206014239.3413261-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH] PCI: hv: Fix potential MMIO leak on bridge window
 allocation failure
Message-Id: <179691952983.831312.15533044101356812441.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:49 +0530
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Sun, 06 Dec 2026 09:42:39 +0800, Tian Xuechen wrote:
> The low MMIO resource has IORESOURCE_BUSY cleared when it becomes a
> bridge window. If high MMIO allocation then fails, vmbus_free_mmio()
> cannot release that resource because release_mem_region() requires
> the busy flag.
> 
> Restore the flag before rollback, as the normal teardown does.
> 
> [...]

Applied, thanks!

[1/1] PCI: hv: Fix potential MMIO leak on bridge window allocation failure
      commit: 7ee36307738b484c75dd7624878a26942e0d745c

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


