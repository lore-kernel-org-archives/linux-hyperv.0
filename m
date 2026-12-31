Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746894;
	b=Nd03fn9TtNKiL+iY+JKfb8iOQgTMlTm16YGaHB00Sp5PYb9ilOOnDDE4mTyIJVT1EpR6
	 srcxpA1I3w1/hz7flUx5tdGVho6t5Vu5wxJtz/39j5HA8U0jzrfXUeJ+WCH9z4XDLeKf3
	 IRkWsiTuCrhBnUn9vDy0sTDUtGoS0EuVWgRVUNfuUiqkPNbvzMVmErt0o02HLgXfo5N3N
	 MGoB6v+mogX7TpoqHE+bdAwtF5eeHMpAjNqfdvZFKGEv/zMvRYv+m1YzuXWUUpXBpVrnW
	 L00w3TSIv2AvBitMAADQXpJkJy0/5haKyddI0U8GvYGlwLX7VRM03dCdSoKK2lJqpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=mWGTLlrAAI+yUEGL4EQcBEGArjehjfNKUZhUXJcfBm3TWqGIu2BV2TSjtS0D4jDndwJ/
	 pNpST1BPLJULl+gPv+lf/ta2yeLVGLAY3i5SzXT9LdZahejHeracRMN/di/TvZI5QRSv0
	 my0tSjK1kcpC0Y4KZMyILsHumOb047LBoeSj/NWeygU6XK76cN+tfKa14lUXAIbRvajrp
	 CGvg9ORBcFVwyeBqImMjzDggo8ACeqvt6IhhNMppFQ4K/p+zUdtEH4L6wb0ingE/xMQ+n
	 sqGKo29/A5OuCwuJDpWrjqUWpFdIamvkgFuDtlHA6dWa6kjVJ8ovs3d7lh1Qbxtw+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltECf39G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D944C606A683;
	Thu, 31 Dec 2026 19:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltECf39G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5041F000C4;
	Thu, 31 Dec 2026 19:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746894;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ltECf39GlUCexjlUe6d+2s2VC7ZaFoFpAWmbcPoKelh4aUessYcY6hwKVqJqoiJcE
	 ZWmz1/gulvI8G/NMcc8DApflAVgPkhW1+OBcF7+Tbon5FRMj9ucajGJ1NA9hDgOdrW
	 1nmXB2dP0C3vyrb7V6I+hzYtkixiQ8g+R3fnxW0Zl/vqN3YFmPB0U/IogShyB22uvy
	 G81F1XeimhLw9lmk4fKNwiYqRKRj61Uzjsi4S+vYrCv/8KDD86vGnvljIzvqPRBDhN
	 LmWIZGdW+xK+Y5+KjAJbAEAI0kgF/Eaak4YPpcobrhqrWYDIhnpmS173bug+hKq0yF
	 xPPslK5VvZ2lw==
From: netdev-bot+sinfo@kernel.org
To: Tristan Madani <tristmd@gmail.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, "K . Y . Srinivasan" <kys@microsoft.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Shachar Raindel <shacharr@microsoft.com>, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 Tristan Madani <tristan@talencesecurity.com>
Subject: 
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 19:54:53 +0000
Message-ID: <179874689325.3287.4289753144845558360@kernel.org>
In-Reply-To: <20261231195222.4076988-1-tristmd@gmail.com>
References: <20261231195222.4076988-1-tristmd@gmail.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
