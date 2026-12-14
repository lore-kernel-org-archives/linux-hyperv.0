Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272758;
	b=i3YfKhvCvlHboyy+NlSQ72tF0w81/vNw+0tOaXAE0rOPq6On+81qiKnIur44fYS3MqeP
	 LCvJAWLIWlA5Sv4/CAV1n1ulEtbP+QwayjB5bbJ4uZnu/4sGYPCUs7R9nUlVbrXgHkSi+
	 mVXpuvje4WVx1VhkKx+fGR+kGKe01yN4MY4vTgmPiFteGyGJu00sRBKUG8Tf86ylH1SyZ
	 u/3YXqihHMSEZ0BdwRm0widv8JFr0i3Z3Df1kFuduvrAG23zGXkZS3KbXKUBETWxohfpu
	 fSg7O2m8tJ9UCZ8HQv38TrXE74s7YoPsXtOb0pAgba79eGqrwYQJqikmmP5JTJJSvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272758;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=aYd0ax2ZH3Hj4qLc3DnqOhKNubV1vR3oqCZa39Lam5Q=;
	b=X+KU10gAdKW2tPXf030VIxLMT81CGY1Keow40ZziYLZQEt2XJ7umvx5umwU+5Bl1G8MG
	 VTtWKUiCab8gdx3x5uZu3NzHNFZLl75IVrwpJeg1674nGrdy/ejKzBef0VCG4hCzN+j+G
	 iKCOEike52fGDKDyUBLcpdaGHMcJh3+drf9bq7a/+Na3/7N9Bd8Pjoi+9MYhhPSUK6qHl
	 GUxKeFeKnP18cJwJAOM0nSPpUekr9JCGkpvJ8zMkz55XvfhUopJagnZ5mqSysyIWpELEw
	 fwzrVCFpX5CK939Ktpyqb20g+v29wzNrkk80ErBk+7hUsWKUKSSbZBok3ydNR9i9B3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZsFbY1p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63BF606A31D;
	Mon, 14 Dec 2026 18:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZsFbY1p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766A51F00936;
	Mon, 14 Dec 2026 18:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272758;
	bh=aYd0ax2ZH3Hj4qLc3DnqOhKNubV1vR3oqCZa39Lam5Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fZsFbY1pA7pp6l26T9jAeGNUsrZPp20PzoOKoJUAxUjODMMqs+XreuM1XD5PGhbpX
	 325P2SSnSlbixy/XMwZF0wd5Dlnh/myf/SXRMInUcAccqwDaCx99qq0FhgbOmrh+1A
	 y+fIiN5S05ITQpQPlLOa/t1t5KTCBiioVMdSD6FaokGt6kz/InnOvugDlMmGMuOHcf
	 GumEGecL6TJLcZLc/cVEtOJ2zf71Upl98wJtkxPvyraQeR6mX0h/A5IK3tbT7PGdhh
	 g7bpPuDUUlItswq97aaN1naUehLmXFoLgERQAQXFs/ZhfXUUQfrlAPSOl/j+26IuOq
	 5bMj1bm1iMbmQ==
From: Hamza Mahfooz <hamza@kernel.org>
To: Linux on Hyper-V List <linux-hyperv@vger.kernel.org>, 
 wei.liu@kernel.org
Cc: mukeshrathor@linux.microsoft.com, magnuskulke@linux.microsoft.com, 
 dblanzeanu@linux.microsoft.com, John Starks <jostarks@microsoft.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Dexuan Cui <decui@microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Nuno Das Neves <nunodasneves@linux.microsoft.com>, 
 Muminul Islam <muislam@microsoft.com>, 
 Anatol Belski <anbelski@linux.microsoft.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261029062801.28598-2-wei.liu@kernel.org>
References: <20261029062801.28598-2-wei.liu@kernel.org>
Subject: Re: [PATCH] mshv: Add an ioctl to scrub partition state
Message-Id: <179727275739.991049.2509511357597618007.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:25:57 -0500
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

On Wed, 28 Oct 2026 23:27:54 -0700, wei.liu@kernel.org wrote:
> Userspace VMMs need to reset a child partition's hypervisor-managed state
> without destroying its VPs or rebuilding its memory and eventfd
> registrations. Exposing HvCallScrubPartition through generic hypercall
> passthrough would bypass the synchronization and cached-state updates
> needed by the driver.
> 
> Add MSHV_SCRUB_PARTITION as a no-argument partition-fd ioctl. Hold the
> partition mutex and try-lock each populated VP mutex in index order,
> using the partition mutex as the lockdep nesting lock. Return -EBUSY
> without issuing the hypercall if a VP is busy. This excludes VP ioctls
> without waiting indefinitely for a running VP; userspace must stop its
> run threads before requesting scrub.
> 
> [...]

Applied to hyperv/linux.git (hyperv-next), thanks!

[1/1] mshv: Add an ioctl to scrub partition state
      https://git.kernel.org/hyperv/linux/c/b2a1e55fcaa7

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

