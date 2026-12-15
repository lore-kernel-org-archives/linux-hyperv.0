Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294333;
	b=ihtV5FSiT87SxT4uVAGn4U1Z6V+eXzIiSHQDND4ocNVcHr/BKIXCRg6sDGAAY8h6jFtM
	 hhJaqhpqnWotjiAF6RQdyu3cca2EeRT6IRr9V/3HZ8Dti9ecsDsLKKLbMly7jFILyWJLj
	 Dg6eVQKQqlry/BjoxPrH0cKo8UARJSxOL4udDsrXEwkIZTGOnZHqHgUAFQlrW9EyHc/oG
	 GGJgGZPXNBFUPb3XcW+trsHELNn02Rlr+/+nGuHCXo5MiSvfIo8nw7QAbl89G2gGDGyek
	 Dc9HPXGK1QcdYeB6jUzwQjWyz1fYFFbINkgXW8dtoYKCmdmfh+N9Ms5l/+6CrFBy6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VcR1NT3ykEy3opmxxQL84/LKGZDeZEESVgx2pzxnO68=;
	b=pkYwjsw+XXxUjljnbqo1U/sAI/2IUYOkRakdVGdl2S7xbTDJ+Zvig15RRII7jnv7WlqS
	 nnwT5WkgEKWVTANi5qQcm9kv+tfCE6kv0Gwr2Y04sglqncGab5laHQjSwCMR8xUhJkFYi
	 /WdtuVRsjFGtfNxulM2/omn0MJMHrVUxff2c2dG8Znh5wESvEpFHMgAX6vUOOC2j1lBm3
	 yeiin9aWcoLAVQyJh3MlYBba88ZjCkyGRwhjFItz2RdE6wKQbkXuDgySIsk0XsMaZtvsr
	 gFbo7fAUyqY24ueLgc64nkdRxIKbv++Gqf8OnNHO+qVfo4PAnHfDv4I4Ew5w+XvyTWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0DRZGZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D94C606A31D;
	Tue, 15 Dec 2026 00:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0DRZGZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 726BE1F00936;
	Tue, 15 Dec 2026 00:25:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294332;
	bh=VcR1NT3ykEy3opmxxQL84/LKGZDeZEESVgx2pzxnO68=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e0DRZGZvNrWPQAUwf1yhLR6rl5Zazh2GVi8jaD7fnNwC6j7tw6V+7xO3GNeDUU/4D
	 3Unk5V6IU6NLL1N3Fn9QC4Hi5rilU9WQBgkYuFSCYv/AIHjBFKlcy3QpxgYHUfOxaH
	 +RQbMd0uFr79iothpm5w/03nBtPALnjQIcXDRcFXlKZxdZ7gVyxbrF118GF+TVk9fD
	 SryIvTOyOwYddQIgw4Pf6URs0SR0HCzRRlGRHcKr6y8Bty3D8/ZZUGTVvENK4obWeT
	 H5K4eD2iRXlQsSuesGtegSHg5KuqwHVc5APKPK6OB5zHwY52ufmqzWtC2Qy7GNwS+C
	 scat1BGbJiEVA==
Date: Mon, 14 Dec 2026 16:25:31 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-kernel@vger.kernel.org, linux-hyperv@vger.kernel.org
Subject: Re: [PATCH] clocksource: hyper-v: Drop the non-x86 compatibility code
Message-ID: <20261215002531.GB2903366@liuwe-devbox-debian-v2.local>
References: <20261204-hyperv-clocksource-cleanup-v1-1-a4f1fd3c6bdc@linutronix.de>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-hyperv-clocksource-cleanup-v1-1-a4f1fd3c6bdc@linutronix.de>

On Fri, Dec 04, 2026 at 08:20:50AM +0100, Thomas Weiﬂschuh wrote:
> The clocksource can only be built on x86.
> 
> Drop the unnecessary compatibility infrastructure.
> 
> Also drop the now unused driver-specific define from
> the architecture headers.
> 
> Signed-off-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>

Applied to hyperv-next. Thanks.
