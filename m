Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486341;
	b=tcEequ9fEhd/fL48007Oq8ChZGddtfDqksiKmWW0Ps6aJlOvTDe4YhAPbdcTiQDhFkdM
	 2+eVktz0C0HREsONp8u3U1xt5+OrH0pgW4LfUo56wn2b/gRh8GDjFXKm145wSoIZ2Yoc+
	 iTwsMbQygSraqv3Tf4jjykNSBhMMlV4sBJxSe1JzNpOGv/qfEpoDnMibwTxjP7eqFfGEa
	 kg0E0zrUIt+KcDpLbE1mOvTbOedLad6bt+/SOMWHJQETh7oYUGHWMf2SyrY5lNRBq1VeA
	 hvPDLHTURKg9LVWelp2gvcCH0EEHllgSYJxKxXmyofYwYOWMIowNbCS164zLKKQguuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486341;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=+by+HoGu9EAOu9B/tOy+8No93J+piOP+hssxa6gkBz4=;
	b=NtIo2aS/JB0JV+0NIN+jDVEVAdFp7/t+Ej1k+2zP58nNSN4Tux6JNNqKc7VDcHZswFXb
	 APx34OfX7ohr80aH3/6VwfkcxYLvjGVXwHSNnYIu57s3Uud5oKlEHQmWI+0O5jYIbaEsv
	 YnDvy3UGB+EYgl6SLn94I/+HePL99dTqiM1OUvhzv5ZrZgr8/wBplVSyAynQndJZaviE7
	 ZjQmn6fXXwoID0/70j6k1/Qbjy6cF5Rtf/R4I0SsEjvPHNdudPQuABoAe8sceFjmiyMA0
	 spfvWBwv58cWVwHkMrF733oTBMu3r+offbP8tUDcKracZTk4QBEgjnkRorA97S1E0nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3h9VTuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B15606A697;
	Mon, 28 Dec 2026 19:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3h9VTuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7B11F000E4;
	Mon, 28 Dec 2026 19:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486341;
	bh=+by+HoGu9EAOu9B/tOy+8No93J+piOP+hssxa6gkBz4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=f3h9VTuRIvbszbR8IJ4xsgw/WotlnwGsmWeBvnsG5xuccFzFQ3SlYpIE2efjThk+M
	 UZVIT2Evu7nNimzdSfIb/Ep4JIHv6Z2V9hXQdx2DnHhL7Tlv4ss/iQEGGMa9oyElIC
	 KBGbGzLhVMIIbvfg5eAbolBLHHvkqfrvAHOR/I2ireqd/CTmGfSO3/REo/Hto1rhoS
	 uLqTAc7rjhmCsyLoChzIWFcLvj5rvc5DJEkAKYic4lje08OUHM1leAGhYaKv3+nqYF
	 eHM9sEsJkHAEgIrRFawsYABJwluv6HJcotUv2rFaM11QbspvXui/N31OIx7IWTHgPk
	 WKwk9uMbswfdg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5CEF23931061;
	Mon, 28 Dec 2026 19:32:21 +0000 (UTC)
Subject: Re: [GIT PULL] Hyper-V next for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261226121130.1869931-1-hamza@kernel.org>
References: <20261226121130.1869931-1-hamza@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261226121130.1869931-1-hamza@kernel.org>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git tags/hyperv-next-signed-20261226
X-PR-Tracked-Commit-Id: b5bef1bd5ef1193537ad32ed14ed35229e07aa94
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 256ab066618e6a2d747aba4747cc0ab08d82668a
Message-Id: <179848634014.1943044.5312256406237471313.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:20 +0000
To: Hamza Mahfooz <hamza@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Wei Liu <wei.liu@kernel.org>, linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, Allen Pais <apais@linux.microsoft.com>, Dexuan Cui <decui@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Hamza Mahfooz <hamza@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 26 Dec 2026 07:11:30 -0500:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/hyperv/linux.git tags/hyperv-next-signed-20261226

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/256ab066618e6a2d747aba4747cc0ab08d82668a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
