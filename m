Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646990;
	b=wrvKGxrWu41LRU9+IKDI1PSLNaEXDpWHDDoXRd+8gVH04Rdc4ThT4MdkfLJb3JCth2gs
	 GxpC+ycUuosyBoPVunt6gKIHhus4gx/mQZ3DQW+k46+iq2bQM+tea2qh4mCBm3JxX2vov
	 dqxBYH1dy2Dhvjehu3msMpVH+YtwMN/5NqB89tfoHrMwmoZDL9a9ubVkOGXtFQRI3vAH9
	 w/W0jnIRfb0lgOOe8sfjVrwKCQMcN96Sd537KrGEFLYIoPauhBVFAZR6m/pNQyR1Sny6F
	 cApocPtPc5cGvB5N8VAY3qPNikjMNXopowVobOnnAIgRMfpLNrZRxK4onWo4Pd0W4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646990;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=LVm9EB/foTLjtoSLPC9ZrmhsAQhOyFqgyBTkCQZ06Y0=;
	b=EKt4vm60sYaPkkiN2y4uI6nS8h6AEOs/0rDBGY2gM2A1SYDPPBQaNoasWm99i4G03Ves
	 RkT11g8Mgs7A7xek0rynqR1m4a/B+6fX8j43tV/oaTY4zNIO6Ey01IVHPEKAFZZPvjfYS
	 8X/O01cW83WjcDWO+uiPaz77j6VuKoA5lrvT82PI+H2884deYQSRh2xvcjg91qoLLboqn
	 M3NtffSEon5/Zx/UaFRfs/t/C3DPy6puUZNbcfEChK1xDsD2/gE6jGoqXAICLjn7ld3/+
	 KbZ9IN0V3EzLyNN9kBQt7ecs5BsnAsLwip2GvZpvKQQLASW5h/gv3VZj95PqG1/xqtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXdUOtgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75581606A333;
	Mon,  7 Dec 2026 12:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXdUOtgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80EBD1F00A11;
	Mon,  7 Dec 2026 12:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646990;
	bh=LVm9EB/foTLjtoSLPC9ZrmhsAQhOyFqgyBTkCQZ06Y0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DXdUOtgZ+6r+BDsHsq75ZE/dNbnmLy9wWLCeVTArkoH81H7u3INrIjyUZajGJgcz6
	 Oy/S1V8904lD2oQh4EZ4wfUydKvSoBNM+DKxBZj4NCtVd4lJ2t3cdq1wxeUtdFgMle
	 kyBx1OGJT+NGPpy/okvLJW4ksaA15IDIG++Qd5qyqWxDVOnXZPBvxjlaDVpqErtmru
	 iU8Pqe+PZOm4SmOJbO/Wgrn1r5vZT8dMqfTQSqV/SMJrzFrqqqEKdBSieK3YDSYfo2
	 rjWlr/ryF1YWrjC6XxjWMr37j4yA4L612KoAuMfHaLpUH/PRB8n4+haeMKSE23O2oA
	 +WYL/W/5DJS5w==
From: Hamza Mahfooz <hamza@kernel.org>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, 
 Shradha Gupta <shradhagupta@linux.microsoft.com>
Cc: Shradha Gupta <shradhagupta@microsoft.com>, 
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "K. Y. Srinivasan" <kys@microsoft.com>, Dan Carpenter <error27@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
In-Reply-To: <20261102102953.432924-1-shradhagupta@linux.microsoft.com>
References: <20261102102953.432924-1-shradhagupta@linux.microsoft.com>
Subject: Re: [PATCH] tools: hv: Zero unused bytes in KVP pool records
Message-Id: <179664698942.446781.10858007894101529637.b4-ty@b4>
Date: Mon, 07 Dec 2026 07:36:29 -0500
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


On Mon, 02 Nov 2026 02:29:51 -0800, Shradha Gupta wrote:
> KVP pool files store fixed-size key and value arrays. New records copy only
> the supplied key and value lengths into uninitialized storage, but the
> daemon writes each record in full. This can persist uninitialized heap
> bytes in the unused array tails. Shorter value replacements and
> string-based deletion compaction can also leave stale data in those tails.
> 
> Zero new records before populating them, clear values before replacement,
> and copy complete records when compacting a pool after deletion.
> 
> [...]

Applied, thanks!

[1/1] tools: hv: Zero unused bytes in KVP pool records
      https://git.kernel.org/hyperv/linux/c/897c1d85422e

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

