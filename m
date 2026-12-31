Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743051;
	b=ucmcx1XYnEb0PvDFeWH4WJr4mFOrux36m41wn6qpzAvQrWBFC9+E5fa7YDpTrj/vPfFc
	 qEGYNQyxB+YijF04+OPQKV980MccoHC6OkwOyjKE6mVyIQH4sxtTyNsc1XUQ9jYbj8M9s
	 dloihC/M+FQnOWtN42RnaSs2oz1tRkG7nt1xWz9nPV/Ey/JvMEUSl5KvJfeppC2e3anW2
	 4eywoqh1d5U3/mFmn70p2FQtcShQP+9tidKZ4Rdtn+eTqexzT9R4DmHkT4sO1U2Wy1fVe
	 ++a2dnhKpN7g8Uq2T2b7yUdD27pOYQM5TO6nDFGlBTFRtmxnRhqRWTKYFCXZaiNTnrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=cBjjQK+DgHJklfaPeEMqDlSYXAInhreM3A60lrM5i+PEkYSeHe/thKW+lv59uRt7ZEuB
	 LuN6FItPz5ebnqCgkjoBlXwv7qbhDoCpoN0kFc2Ju98VSakglPJ7edFplnohGvKruOSBJ
	 Pb3lgDyZ54P2jEMJyz7c61Equr6DAtpi0zaCraNCtUhSVCnOXx57na40iYFOEBMOXOeBc
	 3a9vqRaa7OE0PUzr0L23vG9a2RuHOJABpc4XpSwxZyFohK6r3nmSVUvmlT5IRj/JzwLoi
	 Gmmn9AuCHmKTZOkwU0dXOmijdhfH3yNaXbBklg1YkFvo9jOTWtzu2wYaOsV+RmOWAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktRNjjJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6704606A31F;
	Thu, 31 Dec 2026 18:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktRNjjJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118121F000C4;
	Thu, 31 Dec 2026 18:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743050;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ktRNjjJZ2Wt1UuPaYn+LBhF8uwCuFm/F0IjO7bWuDhsznhvoE5Ga8RfS7/0/7UDwz
	 Bsk3inl1tY7v/QYpTuVnBc0CH5450otQC0/lT6LJTUkO972bTcHN3vMz5nDLFZCnbt
	 14A7rvKbSr3NDbvrROupevIyns/kW6PpTqk4GoWp+EkCHmuIeLluJo7ujlG6DEYm6a
	 WrM9/fhl/Fc2ZiWTL1twb4yUeQOm6OuRGVK3/wRgDOebSYbDjNjnJGOq2TDWvd3u6q
	 roIcAjdOxwy6oLBmpFeJ86LTne3b/q6zPxvdCocOO8EW0GRiCb1z1LNwr8Od/FxFQv
	 78PGjq0+QwaaQ==
From: netdev-bot+sinfo@kernel.org
To: Tristan Madani <tristmd@gmail.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, "K . Y . Srinivasan" <kys@microsoft.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent
 shift overflow
Date: Thu, 31 Dec 2026 18:50:49 +0000
Message-ID: <179874304956.3287.17606567406320262999@kernel.org>
In-Reply-To: <20261231184518.4045250-1-tristmd@gmail.com>
References: <20261231184518.4045250-1-tristmd@gmail.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
