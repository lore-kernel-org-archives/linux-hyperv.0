Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449374;
	b=nL7JeqvWnj+tUpg0SqwrC623IZpjFLQj8OAs6uVaq0ccBOfzOx4z+Mbx2dLLCnKxiYDZ
	 MSI9xF5wCKsgVVsFoTaJFL/62hjMuHrmFq+mPN+qRHjgSv3izhe01tBe+JUy1XOMxk9yf
	 S2no3r17mo5Oz/h5nANp5Swk+VMJFI5MZ+QHTi9ycA+jipP1BlvJp+7nSlgQDjoecAiam
	 Q4GbCWZT0fI2Z4oVSBZfsqHOkM6Gzb2QtHD2La6VkV/wCVUKx38g52l7VkC8GHmMyDwLK
	 HKciDpmTFIWZRgET+JkVOwi9f0t/tLbhYJRnM4IZPh2Il3WgZAWemMQEslmiftCOGTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=tvPaFI8dkeztksTMRx5GDLhShh17ekSS7lChl5//PpfFiKS3jg8CUTC28RW+D4vdbl/1
	 KVOJcGWKrNQlfaC7rprQKhwFMiMjIg5KB+pdD8o9vZIcfrwTxvrNxUNdqLaxaQZ+oFUju
	 ouJhL2Ewa56fkspWAcgJwv+bx9Rnr47iePdbDyk3XkoG8nffCBcmkZDCOnRzk1pqDdj3c
	 0eOMbAjnB4QNM6jatn9UUiYCRh6bXk8TCEfFghNmeBtd8VexEQE6gc/XKe09QpU5zidzy
	 YkKpQxWFuZm2l1VSzOzxFhOf1EXupn77MIpCy4UODSEV2EzrEgKRHzJsjyrvw20eiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW0DrDHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D2F606A31F;
	Mon, 28 Dec 2026 09:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OW0DrDHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F081F000DE;
	Mon, 28 Dec 2026 09:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449374;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OW0DrDHmvQVjfOzstBX/sTGPs2eKA76nY4YcbQKvq+gNDPeWbgLy3pvDXvPpwQU9b
	 w8AxojL/4K+ul4qJg2iMnYtYQwIAUsXWvG2319lIpw0NIJ7vvR6abCosneEBw1RhA0
	 nbh8N/lJFLgJT27d4ARs8H3PTpZ0A4EiTIj358j9OfWvDVkj9RN62uspkSpEAr6TMC
	 wQzM9WNCN6tPvzn0M/rF3jTmrk8DhY6xX6zauC8r8D+HRw+4ZU3mZkrfeZGm4Bn/Y0
	 crNuImoIWUKFZ3toqM0yD0KwOH6SZ7H1ldLnAh4ZQwM0It45jppCJRUdNWZH/89EZQ
	 CEmYo2DEVi4gA==
From: netdev-bot+sinfo@kernel.org
To: Fan Wu <fanwu01@zju.edu.cn>
Cc: netdev@vger.kernel.org, kys@microsoft.com, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, longli@microsoft.com,
 ernis@linux.microsoft.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, songl@zju.edu.cn
Subject: Re: [PATCH net v6] net: mana: fix reset work race with device removal
Date: Mon, 28 Dec 2026 09:16:12 +0000
Message-ID: <179844937279.3287.2610321745963992617@kernel.org>
In-Reply-To: <20261228091231.186408-1-fanwu01@zju.edu.cn>
References: <20261228091231.186408-1-fanwu01@zju.edu.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
