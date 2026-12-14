Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284371;
	b=hbPnIeiMU11vdqIMTm0zuIH1lpyQxseTd6+Z2pfq5TXJpQ7mqwcBL0kHsAVqVz+q7p6Q
	 Tgr5JU69wmDVki3qpdSdYnyZrCyh0kaUTZbQl3s6CE0CiXbv/90knclmaA4r1bgm5g9gB
	 if9gLHW1i19RiXAiRtlp4/ukyvqXVVX/BSTOHkH41lcArYb8LcpDumEIDgTP+2IYSafq1
	 DUUeNhTOxyF/sC1OQkaIjbbYL3l2jckPNItmKnKOuFdkz6kCxU/9otALSdilTo6t3Dop7
	 o38CPZVrKZEEjvIAg41Q1Drl9Q3ulSlRpEqskb5p/KzHbUk1mBwkzw4NJSKUSzu8hPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284371;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8Hv5ri2KK7ejDO9BKiwltSzXOfRy40SoJlByx34m2GI=;
	b=0JN1SUW1Osh1KtE+3IcB0v9bOMVs6T13gSWPDB0O1qGILGYXO5hxWUIsuzyFgV6rHeAC
	 tF9HqpImldrFqk31CETyyY22AT33RvrXmLXUXBFjoTCeNDMxvbx7Qpgqv136uHKkyk3Xe
	 K7VT/rtGChIZKgBkfPtHqNJ6utfoAShIiSs/9NNdFI5iruZ922NVR4DDKw8OZjyr9Zgq6
	 mUbtvQc6NjYufQDrdvGzuHScpEREgBYYc8bjP24eSBTkyZL0TiHMAfYUw/+GPgl9v6Rxp
	 qhrhtD3u4Pzu5JaDwOSJ0AscS3fFgMDQaPShoQvnRyATXjJAIaAk0nTz1aNxG6Jtl+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WNUQS/PZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0F4606A69E;
	Mon, 14 Dec 2026 21:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNUQS/PZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1DEA1F00936;
	Mon, 14 Dec 2026 21:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284371;
	bh=8Hv5ri2KK7ejDO9BKiwltSzXOfRy40SoJlByx34m2GI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WNUQS/PZvf4kS/EY6RqfI7GG9X3dy42DU8VeWR3L0LiRd6HyIMtxdmSMrrEYHooW4
	 NctmdbSbXcX47JQ5ppEO35DqVGTxuuAmdC024+DWQoy5wOzv0omCkQDYCpwKpGz9Dk
	 ktuyqDvmyCcoK5DUgX++fYHX3my3mhDGc5+3FLkANU4y25Kzv+Nm3myblCAQCkFsM0
	 U+DtMVyqGevvlY4KKK4DkZre+puYBj69nJa7AhgFxayzLJGDt2xS6GNc4EWXJYM/+V
	 zfsgZExNXfek4kVcOI0LwXojV996GC4coOjCGeSr4sBUBm+j3OfyJyjeKPKhYoGXMQ
	 XVL/w8t0FBklQ==
Date: Mon, 14 Dec 2026 16:39:23 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: linux-hyperv@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	Jake Oshins <jakeo@microsoft.com>, linux-pci@vger.kernel.org,
	Michael Kelley <mhklinux@outlook.com>,
	Laurence Oberman <loberman@redhat.com>, stable@vger.kernel.org,
	Asher Kariv <askariv@microsoft.com>,
	Mukesh R <mrathor@linux.microsoft.com>
Subject: Re: [PATCH v3] PCI: hv: Hardwire PCI_INTERRUPT_LINE and
 PCI_INTERRUPT_PIN to 0
Message-ID: <94e5647d-3ea0-47e1-9482-a3b1c84fbfe5-hamza@kernel.org>
References: <20261202144345.275647-1-hamza@kernel.org>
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
In-Reply-To: <20261202144345.275647-1-hamza@kernel.org>

On Wed, Dec 02, 2026 at 09:43:45AM -0500, Hamza Mahfooz wrote:
> Hyper-V Discrete Device Assignment (DDA) does not support legacy (INTx)
> interrupts.
> 
> The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
> reads and forces a zero value, but only for 8 bit reads. If a 16 or 32
> bit read overlaps these fields, they may be returned as a non-zero
> value. Fix this by recognizing such overlap, and forcing the
> PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while retaining
> the adjacent bytes returned by the host/HW.
> 
> Cc: stable@vger.kernel.org
> Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsoft Hyper-V VMs")
> Co-developed-by: Asher Kariv <askariv@microsoft.com>
> Signed-off-by: Asher Kariv <askariv@microsoft.com>
> Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> Signed-off-by: Wei Liu <wei.liu@kernel.org>
> Signed-off-by: Hamza Mahfooz <hamza@kernel.org>

Ping?

> ---
> v2:
> - Fix a compilation error
> v3:
> - Capitalize "Hardwire" in the subject. (Michael)
> - Add description/comment clarifications. (Michael)
> - Also hardwire PCI_INTERRUPT_LINE to 0 for 16 and 32 bit reads. (Michael)
> - Emulate 16 bit reads of PCI_INTERRUPT_LINE/PCI_INTERRUPT_PIN, and clear
>   the low 16 bits of 32 bit reads instead of writing through a char
>   pointer.
> ---
>  drivers/pci/controller/pci-hyperv.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
> index 824cf27e85e6..05a528df7a51 100644
> --- a/drivers/pci/controller/pci-hyperv.c
> +++ b/drivers/pci/controller/pci-hyperv.c
> @@ -1213,8 +1213,7 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
>  		   PCI_CAPABILITY_LIST) {
>  		/* ROM BARs are unimplemented */
>  		*val = 0;
> -	} else if ((where >= PCI_INTERRUPT_LINE && where + size <= PCI_INTERRUPT_PIN) ||
> -		   (where >= PCI_INTERRUPT_PIN && where + size <= PCI_MIN_GNT)) {
> +	} else if (where >= PCI_INTERRUPT_LINE && where + size <= PCI_MIN_GNT) {
>  		/*
>  		 * Interrupt Line and Interrupt PIN are hard-wired to zero
>  		 * because this front-end only supports message-signaled
> @@ -1256,6 +1255,14 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
>  			mb();
>  		}
>  		spin_unlock_irqrestore(&hbus->config_lock, flags);
> +
> +		/*
> +		 * Make sure PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN are
> +		 * hard-wired to 0, since they may be included in a 32 bit
> +		 * read, which is skipped by the above emulation.
> +		 */
> +		if (where == PCI_INTERRUPT_LINE)
> +			*val &= ~0xffff;
>  	} else {
>  		dev_err(dev, "Attempt to read beyond a function's config space.\n");
>  	}
> -- 
> 2.56.1
