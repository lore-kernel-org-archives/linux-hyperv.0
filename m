Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513077;
	b=OW4bzooTc0he4qaYSuAmve11F764CaBRYOUFVbZmaoLkCYY+iiTjYNSPbhtPnsfevF9z
	 QXRn3PGCiHzi2tCFkpFjQojvQAzwR4/hBYNAvqETZj6YvBr2m7GnyQv2rV71afVwhX0bG
	 ppdW+Bk1NR5FQ6XT6cyQJtggUpPVl9Ik8vBY0Ud/qapZVh8KT7AYA+2Y3BrgPeG9uzx4O
	 83eykPiU6B/rYRRGmFQ8tMrx4nhc+YVz4H65COLzbyWhWDTeu6i///jiqdnGz5oJE92tR
	 AYqyDPhOiHtR6mlrRj3YTjgANK+2VCCcWTDiSYHJalI88jkFWlfV7Lucti6xHSG4ILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513077;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hd2e6gFl/wA/JSjezOadsXRMYoriijY4IO0FB1OqqCI=;
	b=m2JAaapH/AqaJCKjObnufJSOvH9WqYOb5j5iOt96W6MX1hrAJHSpEUNJ5a/Vdo6jF8Fc
	 znwvHfOKRjACZ/ovrujHGOdphO1oyhLiSKv/geA+8S0fEQBmq/zgIAkyRyAZ6KPnxFzS+
	 IRNWKpUpwVKRC77k8IH7uJ3QZcAnwNsbPRtlg5c8GeIknHLoeokN/gHDRJtYkU2QJz+MC
	 t5I+EZEmg4SSsjUP94q6c+sYdzCKgEOQc63nYPtW27moftvNbVH7+3w2MX5ru3zlx9yd0
	 mRbzAg0SQIhk0r7EDJVFBXuJzYXB95DE9CLBi9+ox19DQVbwk8LMXUVAbsJmweB+Ctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1GSmDYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC94606A31D;
	Thu, 17 Dec 2026 13:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1GSmDYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80D141F00936;
	Thu, 17 Dec 2026 13:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513076;
	bh=hd2e6gFl/wA/JSjezOadsXRMYoriijY4IO0FB1OqqCI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S1GSmDYI3kQ1hiFMwGmUEMKEsxRCNd4MKA7Squf8gGxpY2J6ytMZgnCaqxJ/d/7PK
	 Y+CkijIMqVdBUc6vTSwT5UrP/ipVVKj5M3krGEi0xV3SdFU5Ppe5xXSpJ2L9c0Fb1I
	 +bBfzY1DAxuPE8zI3CiASRz2G8+xe8317ijyubkK2ztDo12VoShcsWaS+zoANJ15R8
	 iarqjjFifHgQzzcpDZfaBmTcWuLDH3N7Dt9b8KklfHXcu10La8CbBKg4CM+tQj4lvW
	 rvHgi9I5Axvy40VbgSbT7c2F8MwIn2WnSye66s2yWbME/w8oRLUh3MF7xe/vrYQila
	 TeUcXvVFJTQeg==
Date: Thu, 17 Dec 2026 08:11:14 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: wei.liu@kernel.org
Cc: Linux on Hyper-V List <linux-hyperv@vger.kernel.org>,
	Allen Pais <apais@linux.microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MAINTAINERS: Add more Hyper-V maintainers
Message-ID: <841ccdcb-ac4f-4215-9043-c182a28a50d4-hamza@kernel.org>
References: <20261217010404.12683-1-wei.liu@kernel.org>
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
In-Reply-To: <20261217010404.12683-1-wei.liu@kernel.org>

On Wed, Dec 16, 2026 at 05:04:03PM -0800, wei.liu@kernel.org wrote:
> From: Wei Liu <wei.liu@kernel.org>
> 
> Sort the list alphabetically while at it.
> 
> Signed-off-by: Wei Liu <wei.liu@kernel.org>

Acked-by: Hamza Mahfooz <hamza@kernel.org>

> ---
> Cc: Allen Pais <apais@linux.microsoft.com>
> Cc: Hamza Mahfooz <hamza@kernel.org>
> Cc: Naman Jain <namjain@linux.microsoft.com>
> Cc: Saurabh Sengar <ssengar@linux.microsoft.com>
> ---
>  MAINTAINERS | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 38fdab4554c6..d0b3680c676c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12440,9 +12440,13 @@ S:	Maintained
>  F:	drivers/media/i2c/hi847.c
>  
>  Hyper-V/Azure CORE AND DRIVERS
> -M:	Haiyang Zhang <haiyangz@microsoft.com>
> -M:	Wei Liu <wei.liu@kernel.org>
> +M:	Allen Pais <apais@linux.microsoft.com>
>  M:	Dexuan Cui <decui@microsoft.com>
> +M:	Haiyang Zhang <haiyangz@microsoft.com>
> +M:	Hamza Mahfooz <hamza@kernel.org>
> +M:	Naman Jain <namjain@linux.microsoft.com>
> +M:	Saurabh Sengar <ssengar@linux.microsoft.com>
> +M:	Wei Liu <wei.liu@kernel.org>
>  L:	linux-hyperv@vger.kernel.org
>  S:	Supported
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git
> -- 
> 2.53.0
