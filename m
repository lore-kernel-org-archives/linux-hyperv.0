Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761402;
	b=iWF2pJVk7/X8W/JGs0S6UJHZ86dvYh32wEgtQQ8LoUGjpcUQo9sT6KmZcIEMirOMFq8k
	 rLQLpfEbJlaKfP+CnSxDUwTyrOBiwmMl5MaGbkkkE+dc/OXG0qUhJDvp5aMnsIMlMknXm
	 z4tyBuhF5OlAo5g7icPJxIvBsd9iQNHn4QncDRcs2YvRMJauCReYS+Da6GmGePluOCWbQ
	 Nqc8bZ9z4YpfuEORd4NJ8L0qU4Uj9U7ySNdXZ/Sp34sJPpyMUWQZ4y/B0EPgdTg/smGXj
	 20c1znOPojTifki2hiR1q/vdRkuXRhkR6lREOLgzKrNc2KvDXzB+0lfyUh0Fz8mmd9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
	b=jQpaKrpb8qRLdkCdgmskXF/tba4zGvKPcXBq/PBG9pCr8WXZxBi6JCOfBFTq7oMzT0Qa
	 PmChYKZDbTHgGb2iFltFNsqC+wQk4pidr5LX3G6IqY1zVhfcGlfH5yXXMOvWkGTi3r4L+
	 oF+uRejJhQeUNobLUsK7B7n4CZ/ateDdwY66Ii7tQyle51KmZGUpOOWES4TFsTAeGLXrw
	 Ls7Iyve99KkJ9XkUoytxEwys4Vauy8PIJSe4X22xSoKmrYSzaiYATYMa3lIQyLKtwe/mZ
	 IBmXOfwHYK682OwQMtYREo9zLI5157Tr0QrNFAaeBAg3KqZ+mOFAiTHEd/MlYTxeKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z80Xswtj;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE75606A6B8
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 23:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE75606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z80Xswtj
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3926215f8f.3
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 15:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798761399; x=1799366199; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
        b=Z80Xswtjw+tPOq+8oZYy2fcjTqNoqhgf//Xgts9b2kVTtz0bdHic1IwFxgHYotP2+C
         KdicnPIbE5Ms+leb4vbX8g9GhqHLkgX721UXYeHwk38e0Z3B+BTKsfDWodNxxR3r/lRx
         1N1FGtwBYqryTYkHb/41b3KcxBKoVzMkltNXUv2QeMopPx5wnyxmgcvbVMoSKeI8Z6eh
         7SYF6y69vOPeP3oVawzIeZPTUYma3IZ2d+bwh/5H169ztObK61dnbHKvMfmBf1fL1FjC
         Rsi2lGqbIBJhMP8zIhufIqNaaqEe3v3UWErd0hMWaZTx32Eh99FlDf18ii7Ny4g9UKtj
         CBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761399; x=1799366199;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NoNf5z/ouGdOGP/3+UHx13noAmo14ECU1gb70HVvUgI=;
        b=XcFW//0v87GP0NLJTEbESxHRYSGiI9visMPMNhvtaK5vlDwVVx40xyPiymaR7w2RnE
         onLGMm+R4GMDJyVlLdXnQrMXzpMxO0gkeju+ZBsWKJTnwl52KxWZVtX7j2jFW74/eOd4
         TATfwPwqMXVn1PeLO7bVD/qpO/zaEby1pYhmgSWlsea5yUBYttMgAx+cTMM6M7PA0jbK
         CYQqPt+7ZuY/i2Up9m0wUHXAxeQwctqaIwc3K0G53fV2J7kSa+PqH3QpcSck0K1uTeaW
         KLAuURxqCn9e7bPrVucWTbUs2LD3tC+nF+cuPVT/K8Hv03opTsraTe5VJew4lYpnpamu
         c0Sw==
X-Forwarded-Encrypted: i=1; AL+hErFcAF+wdXzRvwDSRHfLW1jwMvgIXz5BD2JHmjGUV0C8RnENIaG+WP9dMFaii+xagjx1740lHlzFC7NrXxo=@vger.kernel.org
X-Gm-Message-State: AB4q+uET1q3NbnjiW+9LNqqpFddnO9OryeNy59TFZ6zTGykHLGu+xatK
	MhnKLBHyxQk7EpLtSRM227dHI+opgvMLKszePH7hGo37OoFuWkZNTVw=
X-Gm-Gg: AZFdTZcoK0CxTGhzjxo+b1CwvqLTknrkKc5sa7fIYDHaL7U1P04fGb1sZq7rGH1Ipvd
	h/pULVLOA7koRIBZ67Dm3v0CseirMYHBf17vDeLnynOnk6L1W1m39gV8ABZc7QXD6+CkO8ldK4Z
	v+32A/4wHRx9jEon/dYuWyisGs9UMKfXtP81itlqshMgz/n/NJ+6Bz3F8MlkX0LcYtWQ+jKSJl4
	EGKHzOI+oxcsIz12yAVUZABbaOVVypNZV5b6tMH3sSKwCFsrV7V0+nxGTevrKIpNyy9n+6XxlS1
	VE8VVOWkGbY82C5GeJ7gFOfLETTYDdmQrfQVo22i+Pj62bl3BGG9YY/+AnInydk+oL1H8E956U6
	PGopWo6Xud3GPNflO2Pqn5V9XrXmApV8lE58kk0kTsiih0tCLCciLIeTfAI67Bdhi251pdmhB1p
	HCRjmK8Ig4ccGNr5pcn00NMzXqyOSA51AFiEN/x7+3xzs0g6uSHF8cIKsvcpAdELNhuwkaBk/v+
	3dNDx3RjcFS17RxrMJb0CxWXZSkKlRUyZi6RYN5Rrfbwt9g4em2YeQsUZfPAMqKVjMWFN6P5uzG
	h0bgKdjJ7v7VWu2rJdjCN20fu9AFvw+f3uLkk1c=
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr46041947f8f.46.1798761399180;
        Thu, 31 Dec 2026 15:56:39 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm38955177f8f.4.2026.12.31.15.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:56:38 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent
 shift overflow
Date: Thu, 31 Dec 2026 23:56:38 -0000
Message-ID: <179876139840.1340648.10609084652401466398@gmail.com>
In-Reply-To: <179874304956.3287.17606567406320262999@kernel.org>
References: <20261231184518.4045250-1-tristmd@gmail.com>
 <179874304956.3287.17606567406320262999@kernel.org>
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

Hi,

Answering the questions above:

- Discovery: found during a source review of the netvsc RNDIS
  initialization path.

- Not triggered at runtime. A regular Hyper-V host does not send an
  out-of-range pkt_alignment_factor, and I have no way to make the host
  send one. I only confirmed on a Debian 13 guest (6.12.117) running on
  Windows Server 2025 Hyper-V that the netvsc/RNDIS path is the one in
  use and that the unchecked shift is present.

- The patch is compile-tested only.

Thanks,
Tristan
