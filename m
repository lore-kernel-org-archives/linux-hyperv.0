Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425568;
	b=JXK+PZbpk0JLDd7La6kt0pii+QKc4DXTg28ZTfn6q6s4op2loPsl6H6xd92SWkWGEVDu
	 jcodkxCTp8AWu10DY1l88U/lbLZEBQzvyYtQLNedjnq+tIODrB1IHhHhtMB+qHPVBCNn/
	 NvDHM5NimhUq3NCu9hnwL79+PEGJ+W7gHdQ39oR1ARDFr2I5UNkxnnEXMO2vgHgk/3ipK
	 tsFAOV8iGIEWDutAYUvrP7eE7sOeBx6Ra8c2+waUREl6JPW89lpIm7vxwDKZNw9b0UBpd
	 ErH8tXOzS/ciM4WQG6B6yY9pVOQPlqChWYTmGkmrDqIUd+9r7GaymMRZe9CJWHlZ83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425568;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=o491QUwbGked0HqzqQdIbCxutTeloMczqdZiHLiw5y8=;
	b=EPQEPCk/7ALDygmtiNyIvL/Kq5jNWDd6mcBJaZAil2P4OCNAu82e5hFYF9u0RYVSpNYr
	 iID/XFOjX7wKN8yV8LMkFs/4OOXIwt7TzNBDgBy2U6OTf3H/xnTmkWKVhnPz3m4djDpqI
	 GV7gCHfqdPFyWDRuGjUk/wWaHqlEGgPSXf4OJQMvMzGAaNfBv3M44neFgUNlQAUre05xU
	 RCaVPm8rIm0y8hKUMkfnbKk4FOOOGB7/k84PD+OSASJbw2FPq2uhg42658RaQuXXETxHr
	 lD/uMUYQt9ZoT8i5QhUCmPThvJ3XSBI/TQXJ9vRrpsocn8AEcv6lpbQc+zRCWY1G5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROKDkZtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0680D606A324;
	Wed, 16 Dec 2026 12:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROKDkZtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C93C1F01562;
	Wed, 16 Dec 2026 12:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425567;
	bh=o491QUwbGked0HqzqQdIbCxutTeloMczqdZiHLiw5y8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ROKDkZtpmT67Ne/DFoI7uvblvPUll61u36p9rsWAT+EUMDqfsdq66rL/bM7A8nfl0
	 9OmNfx23mOUN941C6O0kzKF3IoNQfDPWrTCr8XdIEzj9SgIBY9M9mD5bIBs6fxlzyk
	 ROymktt0Dk8qzvgBy4Yrr1PDRuAh7/8McQe5zOwnRgvcYptbMwny6bhLMEOZ+5jWwT
	 rpqFNKfqdg0bSulEJWFJRRS0v0nHWFlgZ/gZOZIQ0SNYSqSUaTxvJpE9eAknBhLrfR
	 uzM6pZxcveix56wqilEXnUxrnmgg6PUDNzhaOujVAj3NAObD4n7X/SXxD4a6C97eBS
	 P9L8pJXhNgAvg==
From: Hamza Mahfooz <hamza@kernel.org>
To: akpm@linux-foundation.org, linux-kernel@vger.kernel.org, 
 Roman Kisel <vdso@mailbox.org>
Cc: namjain@linux.microsoft.com, linux-hyperv@vger.kernel.org
In-Reply-To: <20261216105648.3962183-1-vdso@mailbox.org>
References: <20261216105648.3962183-1-vdso@mailbox.org>
Subject: Re: [PATCH v2] mailmap: add entry for Roman Kisel
Message-Id: <179742556734.1554621.13528535274313383126.b4-ty@b4>
Date: Wed, 16 Dec 2026 07:52:47 -0500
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

On Wed, 16 Dec 2026 02:56:48 -0800, Roman Kisel wrote:
> Map my personal email to my business email (now defunct).

Applied to hyperv/linux.git (hyperv-next), thanks!

[1/1] mailmap: add entry for Roman Kisel
      https://git.kernel.org/hyperv/linux/c/47010d47026b

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

