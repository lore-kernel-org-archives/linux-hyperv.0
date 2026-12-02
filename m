Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183611;
	b=yYlVmdpOO9FT3auRgZoEB/X/Q+vTMj9IZaQ3YRO/gIzoAJ6yHh/+bFvaK+o6Nv/fpxAx
	 vZajfUz7u/pTRvsyzj9sB/lT7pU85AHIqoG99L9A3fhACQu75pWNFd0DqTM9kwCHHzvqz
	 GhsnuOoueQ1ayfaPIpZSEt+gMVeLleHN7xNQ3K67zQmsxzgoSJGkZ+wZfaljtVrVmVsji
	 eM4IFLWbHGqRLI9meOsTvTQ4Cq1ppLpW6+LvF9ww+zqExJWzXVsBPkcrqbVfoGQmdWO6F
	 YGCR9/DYplboR82oZpwUw6HSe+S3BIDXFnAAtS2CqhlKJwxJsr39/Ozt0oOz8I3okHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=tF3vqZApJFQXcknujpIyAxlEciLRTm9S3yjX1B2cDKOtuFA0YF2ZbCkl1c6p2zCa679U
	 bzBDm3GxRYHk1YbV2elLT09nM81CugJbqEPvO80agjjzTBNWsAzouqgINzO1Ao7XPsWGm
	 HWUp0ZGsJ2U8RnId7rsv6u5vMJXOhdKx0wAyGuIxKE6Dui1UKZLrboyj2j2EOlDubERIP
	 gHGIO2i4WsEGJBtN6gh2lrrOnvcNjRuBiGOZ6iEoEXnIzEDmQW28FHXSJmAgKp3VgKuma
	 zPhSJ7h6c7p0AWChg9w5Q5jZbQuFEsgEUhOPcY1ZEzx5AvtM2mNl1TAa/16MOt2jDvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A4A606A32C
	for <linux-hyperv@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A4A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde827b7b95so4526428a12.0
        for <linux-hyperv@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=WeV2zWvqby1qA43WwtsojPQlmqLrYKpl+G34Nte9lZyQlRKTnGCW9bvdJkQ5KRAR2o
         i7Fru077fqPpqC25bAUlfM76Tr7y03HoOM1Klh2WUKT/PioVaFU833C7UNk5nr7WURc7
         K5PpfI6e142vdV6XphFFMp6nm1xXJL2RFrMpsH0YK8s80BFUGU1i/MNy8PPHcWlhUpFk
         kG/fMuj0aRp7gHQ+CnXFTqbXvsBfTB9xuTbcU0n8hM7F7LsSS0VCV1ToO8b83DEchy91
         R2TKpqLBYt7U5Zciyi8lvwkJOSZ51EGBgXXSry/F1XMBMCWBPCFzmXndjRTXk/Xt9p/+
         pq9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=vw690dpvz411Eib/freOUQVVcje6OMxvp1CrQBTCMlc=;
        b=qtbSYxqYVznDmFI6ID8tyvlbIw8RawN5zL2+vmhGFPNrI1ujjKJDuIp0sG8z7AtwpY
         RPYE1vb/5Vfj9ZFoKppBKBpTrpcfBBSHh6d0uoJ/5SkZdI7SiMHFkN9f573yt9XPL45Q
         yKS9YP2IlYqRVXRGDSLXFLNsqGlMq6NCd3+c/LLoFj/E0Wh6yef6KPyR2KHdPfSe5JLQ
         mfFJxRHHcfESHduukUL8Ac/b+M3cDdjBSJPmtsJKGlcuiunhUJl1iOLyc6qvzEC5VwI/
         dmuddvpTUTd6gBqv0m/lxqlVH3T+d50M8TVOefapa5ISmzAPusVJCSI+6amtv067iuID
         1xRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=BhbR4PG7gPOBcN4UYdwzAeLifDHfwUi60yMVvx56O3C9jCONPTxaHltcUSTGFewLTY
         JXqHEXuo6K7e8kLT5L5JDkE+y4tgV8tIyTqhCJNSKmgh90K4InvN1OKmO+PtzcDu7eMP
         b7RDW1tHw/BwQZnX5zQt1hk7cF48Yco/XNFW5Lv/4CuR23NnK154zvYI6RuQcHPAHqVL
         me3AHjf3MhdlIQxlVtuKn8zE1Qm1JSYYI5WNKLfdv0WbHkxNi2WxE395iWIPwGS6acML
         /E8NBjl75slWzVfdRhFmdFnsNiBI75nlssGw4ZI/fyytDkm9osZ+AzmwJs5/HB9pkFmW
         4/HA==
X-Forwarded-Encrypted: i=1; AL+hErHxgXTrbvDzaMV8blgIqdLsMraxbTKPXiqp5Nde2giGKfPYQG2y+1cAK4qH/LTYXEmgH0HcjezdSRjlYJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sCDOtcEf9f4M0M4eFoaVJMmkPOyAFn2dvW/G2eDG/p60Y5cwT
	9uwwxRE+vEMa0uuuUzgWa7hFP3EwQTZz4cYmpvEuIlhGmu34Xsq44DmQe6s08Bz3IZAqmmO51Gg
	SjF3nVzZt6kx9nbwvYADMZzw6buVdCSTcNcSi26ix
X-Gm-Gg: AZFdTZd5QacTjT101Zo/DQOKg6TBiqYWnysq9nRr9h9ZwhaPnL9mZr/ZEFKwf2jbp/z
	sPQ3EvGUR57GUrlzWrzMxL2zsWKEjUe5Pf6eWMkg0dCBblq4ePsT/paP0204HRP9HE/HhHES6Z4
	HHefVF0I/VnyjgHp8uVkbEymDtNHfybpBFeIdUf4JPRSQKLPLHvc7WemedD9053zNFASH6JfBYE
	phJOz6rqq7NEL4mN/vlUAonEgell+P8w99oS25BncgrslhYaWYqPxkkYM8cc2zbwCDEX0R0RLEk
	rTTgxn0W7cQ3jdre4V0BXnyyyIY5D/688s95yxt+bgFC6pYnoiM+vlAMFK6tNn90CSPPNWum/bF
	ot3jV18BsnwyKfPo748WWcVozkmFhA2o84AcPvC0NgPOheQJGACu99qY6f3eekizK+IfB
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
