Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646989;
	b=ETFsZjQSvSp1daxJXZjgGbIHAXzFK7/7i9o9jPrgxu7HP12h3/6othYtB/yGLOl4xiJo
	 IeOqUcdM1XDFkmSI94xPI+UUiN0uy7Z02rbmhm9yScLtGin5GyNMOveFexGd9P8Rkz/4E
	 MTBYqndym743RcV4S1kkLChq8zUuHVW+ZfyPF/ynStFgHEwTjOn/MlSA0/YU4pvzssD0H
	 +b3tkEfBUcDVWBTONs3N6ldU74olqH1jA+d0W8Jz9J078iZUHkCcXqfbsBG9bBp3tV1VC
	 SD67cCRCILScWvx6yjxssKEvRVTU0TVaBiaCZxfw5x5PdyilylIpG7RvGEVh/PGfSjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646989;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=0x/LP5rwbWWp0wE1PNNnOG30Hn1GqA85HHCfQs5hvFg=;
	b=ho6LxV2wbZut1vvyYbsqBw7LP3fszHnC1BkQJ/obPpzldhzeLc9R6ITNuH9f3IkTaCkU
	 1a0lrLZGGSqSLa6IsqIyVo839HykJjZV8UM+R54dYw73HUM50/7exc7PA4OblFwM3oudk
	 IrwpOuNg5InfioD7c7JYngkcHFmeUeYMPiMKLkUUrIXooYU39twMmfjf50x3AsIE+fZhe
	 CwOD3OLiQZUgs/M1L1t7varCaKk3KU0Fjg0o059KDD8m7KEyQkaGnfOblBPCKgIzBoA9E
	 O68n/k+SO1LKosJ0RIXNKdqCLVTov10eGL6j+vBZHip0Nh+Krtxc53dGyYWktkyYjHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hbT/LtIG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A335606A31D;
	Mon,  7 Dec 2026 12:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbT/LtIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBC11F00A14;
	Mon,  7 Dec 2026 12:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646989;
	bh=0x/LP5rwbWWp0wE1PNNnOG30Hn1GqA85HHCfQs5hvFg=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=hbT/LtIGQnSu/wegSlCwPLjnDeZ90JH15FMueUbJqV3iriepeBV8mTakK3JW0Jp7w
	 7M7uO0fi5ez00fxiUN+i61m0MK5p7ESQJPRuuPvOGVcBkAes0MtmlXaS03rkRvVI0N
	 ITQwWoDro1zy3nuNg1Mw4N4x1/b77s0OywYUNgrj0uyT06O8i7X5L0spvI0yAP9wWK
	 xhOaKI3mJx9xjyw41fyvUkDc6GiEQ/hMICAtZSDfh2gufYgI1wkraYcWt1fI6xcFIe
	 IzmwA/oUMnDPDjd/YPNVytAjYpupfmvdtagg3um8HS3vW89kYUc30lRQ1Q1FuXvbyw
	 /t1CDqp80n6Cw==
From: Hamza Mahfooz <hamza@kernel.org>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "K. Y. Srinivasan" <kys@microsoft.com>, 
 Stephen Hemminger <stephen@networkplumber.org>, 
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jiale Yao <yaojiale02@163.com>
In-Reply-To: <20261027065642.2280297-1-yaojiale02@163.com>
References: <20261027065642.2280297-1-yaojiale02@163.com>
Subject: Re: [PATCH v3 0/2] Drivers: hv: vmbus: fix dynamic ID races
Message-Id: <179664698861.446781.1247628017052907043.b4-ty@b4>
Date: Mon, 07 Dec 2026 07:36:28 -0500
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


On Tue, 27 Oct 2026 14:56:40 +0800, Jiale Yao wrote:
> VMBus dynamic IDs have two races with their sysfs add and remove paths.
> 
> First, new_id_store() checks for an existing ID separately from inserting
> the new entry, allowing concurrent writers to add duplicate GUIDs. Move the
> check and insertion into one critical section.
> 
> Second, matching returns a pointer into the dynamic ID list after dropping
> the lock. A concurrent remove_id write can free that entry before probe uses
> it. Copy the ID while holding the lock and reject probe when a dynamic ID is
> removed between matching and probing.
> 
> [...]

Applied, thanks!

[1/2] Drivers: hv: vmbus: prevent duplicate dynamic IDs
      https://git.kernel.org/hyperv/linux/c/25a219e06073
[2/2] Drivers: hv: vmbus: copy dynamic IDs before dropping the lock
      https://git.kernel.org/hyperv/linux/c/3b82a2c42318

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

