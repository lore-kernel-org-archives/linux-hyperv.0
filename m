Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294824;
	b=T4K4ODbJtPVGjx54kNB4TonMWtbCyvk0WIzMDUg73XtFRVIAugXYU8q9dFStsAs9e33J
	 ydrVK+yyoBkisbPNgI6gu1zLRA9iUQc7x7eHMBPtqSYlnkisDAnThVOloVdG5K/SgIe2c
	 i5LgBsG8BxiEcvdk58wrN2uCYCp9cH3ZsqHjcptOlrDsQmGTB5ukdf4yn9QrwBc7kjH2o
	 GyTizHY3f46fKOLxT4eDhtFSlYsxgVbKB78G5meZ7uoWzwCDEEaXWIRuDRwHihdn3b7Cq
	 +fPV//Yk3wodi/te4T+QZCDzIK6j/gTMYw3P74iTXB4JW4OtbnPlzBVNC3suyyz0OtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294824;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2Fi0iT7HgnjNqV+EB5RDfE2kjM5nvw1Gws5KmBUBWv0=;
	b=YiEkP6bC3kcasxYrMgWh7WecMlSeI5kbzIpAEA/Ok9tn4gdP5sRNk/Xg9fzYvcM5Cr3z
	 N9ukQkSn/P8EDaFIaytNf1WQmuSx1XY0VCGMEoscV1eqKDXvEdVwKtjB+g7enLqwBU6+B
	 3e/6JvGKeLbplej/2ZyKfees3mBQ/yPfLOvnVMM9iurstlraSipvRVBZBdAhGc8IPAofC
	 x4tHISjDAfKp2OsOCusMjNZEr+QMU5j5mIYvM1T3FPjwVdDwuRnYAj+UiKSyw41B+IW4m
	 cKORhQAWvCOdbrVqE1uft5a0OBcHcXecgVQLgVfmB49sXC93qD3+JSHO4pamV0+qA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fC267imF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5578D606A31D;
	Tue, 15 Dec 2026 00:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fC267imF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6AAB1F01565;
	Tue, 15 Dec 2026 00:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294824;
	bh=2Fi0iT7HgnjNqV+EB5RDfE2kjM5nvw1Gws5KmBUBWv0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fC267imFpRyyj0k8kgQiAvOEiavciBe8C3NofxNDbCiPJowWLDtUwPeDdlvqjdvfp
	 0EfPo7w+mUgT0Pn7z/S10cr0rLnVWEwfpgBqIHQL4JLweVkqp3yN2uJkMveorWVydP
	 4vQy2C+vfcDv7vz3gtVHlwy0Z8XCxxkM9kDDMF07NTy0+ENda3vt5eipQwwy9M2PBM
	 fCDSbcrSVZ109k8FmAg41QoWRbf3I0siikXhsUjvMQhK4ZEDKNpPTAGLsDsYDD/Uls
	 I7MoOZJSRsfRPrI3U3EXtjNpRXx/DAQD9L9ULSD97rxjUnS56tyXhR21U8zjmH8UfA
	 iAxg/9G1iJkqQ==
Date: Mon, 14 Dec 2026 16:33:42 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Hamza Mahfooz <hamza@kernel.org>
Cc: linux-hyperv@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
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
Message-ID: <20261215003342.GC2903366@liuwe-devbox-debian-v2.local>
References: <20261202144345.275647-1-hamza@kernel.org>
 <94e5647d-3ea0-47e1-9482-a3b1c84fbfe5-hamza@kernel.org>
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
In-Reply-To: <94e5647d-3ea0-47e1-9482-a3b1c84fbfe5-hamza@kernel.org>

On Mon, Dec 14, 2026 at 04:39:23PM -0500, Hamza Mahfooz wrote:
> On Wed, Dec 02, 2026 at 09:43:45AM -0500, Hamza Mahfooz wrote:
> > Hyper-V Discrete Device Assignment (DDA) does not support legacy (INTx)
> > interrupts.
> > 
> > The current code recognizes PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN
> > reads and forces a zero value, but only for 8 bit reads. If a 16 or 32
> > bit read overlaps these fields, they may be returned as a non-zero
> > value. Fix this by recognizing such overlap, and forcing the
> > PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN bytes to zero while retaining
> > the adjacent bytes returned by the host/HW.
> > 
> > Cc: stable@vger.kernel.org
> > Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsoft Hyper-V VMs")
> > Co-developed-by: Asher Kariv <askariv@microsoft.com>
> > Signed-off-by: Asher Kariv <askariv@microsoft.com>
> > Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
> > Signed-off-by: Wei Liu <wei.liu@kernel.org>
> > Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
> 
> Ping?

Applied to hyperv-fixes.
