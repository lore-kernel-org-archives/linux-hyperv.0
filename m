Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435311;
	b=4MqTiw3TbOrv9am+ytbDDRbIogfzpjK2ep3vS7OT7JGDXFzhutMTlfTcqYcmrL31ux5B
	 h1R1LUaXazt2Y0g1e/xZ37Xqiq5RNiMgxBT+W7nZOVj/EbsJXKVC1Um4REKVGVB+Hx5rs
	 nCTHZO+bZGUEoGPEMWPr/Uy9vUgqQzHujAYYnFNZ2g8J2EbLcTxGGBKwoNL4qVnq4LacD
	 4KG5GJl8f/0qu8/253hBCd1WIXeL2gbSDeJVNzVDz+snN0TcGbpqYz52pa2xDxT5H6ZMO
	 vVJIY08u41vihJwNeNnmVexcFPqDP6mkn+Jz9HO3cctUQH93VQJ8S4//G5r9KS96Adg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435311;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=BvicPu0vCh5Ws/RBkwflQYjtDOX5xnKr/gBJOQnc47w=;
	b=13nrVDlbj4ivmI3FEpNnUef+tpViYVUDOyo3qPera7goYNAOWzM1VRMSfNJzBL0+GUoE
	 ReS6yJx99km+6pFaUKz5cOif3wlNXQuXhtglgKMOIowVzrP69ONp7UYbB0XO6PUnbDU7a
	 M0/OwmtfRtzw+0esau0OAGdQgeU6eHmHhwk3mWzJK4fbMB5jPHWt5VsPP5sSXbHO1GHl/
	 dBILifrs0hT+nstd7Yl36FszUEuxlEJEkKU2QoxYnSm0hFHhX7ueHCY+6h8duGe/F8507
	 HU54+T0tLzqitQj6Ln0FPLVgdLsyeYuY1s7pUiVCo/IiyMvUOC+ZPyyKnxM72FzmJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1X8RPH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56215606A320;
	Wed, 16 Dec 2026 15:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1X8RPH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E94C1F01567;
	Wed, 16 Dec 2026 15:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435311;
	bh=BvicPu0vCh5Ws/RBkwflQYjtDOX5xnKr/gBJOQnc47w=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=o1X8RPH6ztIm97EsHO9PG7EV4yAI2469lqEzjpdc9KK0FSlTBYwwNHpROmMI3xO3e
	 /jn2Bu9zvZQHjf32uyVtDKamEeEYze1fWnae9VtLszL+RjpimQTm+TTsyda1baI/Op
	 Uy7sxaNjGM+9W9euzu0OhUf9305Pp6W3GeFnZKqY5qRoaeFg6s/B0628yALywjEZAh
	 Icm9Lf4ba8quoUro6hI8eTCkDp67gOXLsP/fHFcpSjqJjWlNGhbasO0ueTslkMBghv
	 tHdcf3ObrEzovQ1h4IpC322Y8MBha/OT0MT192HI/IW6rCvvS0qTTo2oV5sa/sY++Y
	 zCtHGDyqZKXXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC433808236;
	Wed, 16 Dec 2026 15:35:11 +0000 (UTC)
Subject: Re: [GIT PULL] Hyper-V fixes for 7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261216073809.GA3482128@liuwe-devbox-debian-v2.local>
References: <20261216073809.GA3482128@liuwe-devbox-debian-v2.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261216073809.GA3482128@liuwe-devbox-debian-v2.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git tags/hyperv-fixes-signed-20261215
X-PR-Tracked-Commit-Id: 93a045ac0282ae8ad66f6d8c17858cc489bea762
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 519faac31df2a7c48000b2ba3710b6703ee5990d
Message-Id: <179743530961.1240636.848864347001586915.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 15:35:09 +0000
To: Wei Liu <wei.liu@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Wei Liu <wei.liu@kernel.org>, Linux on Hyper-V List <linux-hyperv@vger.kernel.org>, Linux Kernel List <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 15 Dec 2026 23:38:09 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git tags/hyperv-fixes-signed-20261215

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/519faac31df2a7c48000b2ba3710b6703ee5990d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
