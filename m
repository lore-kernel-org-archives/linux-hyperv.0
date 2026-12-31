Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761402;
	b=wJLyIgLwtDsPDC4J44ZnDuW4kBl89pFOR3usAMZ7Dl6a4Uhm52wWL01EVYSJgIdETBFm
	 5JL83vzr6ELOQhiHmjEhtQtZzRPBOvJC2CS0TlyWAYwmFtTyRvZV9PiEteCnHDWWNFbqc
	 Qee0AWB50SE9eztjJrxImt/CpVa2dyiwv20f1VUwVHvuhem3MQLxZ5ObvJWEcaN20wuw9
	 283N8CGIqNdUR7swySUls76w3wn3UT8xsvkB9HqHAEr9iIb6dQc/tfOxEG0RH92t7mBO8
	 qoF2iqRNoVhY9fEJ/dtJ7C+sw0uMFkgRByO4aPoI63F8ZMhZuFKyjMyoPcDRzJJm8RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
	b=KO5XoaF3DLnwrw7K8GN+9Pjqk9DN9Cash+Tk1zgx4kpFYVr0RO7uBD/SxXwzRApbagWf
	 dwZ+fuxvpQouiG0r6zHSdGXddVe0ZA8f42jg/PlVEfpmjG80YZpjsuoZ0oXEtl+B2ZEYA
	 Vc9DDNwikULkUPcT5P4bv89oD9sMcnPHHUIOr9CNNZuWzwf/hru9Fx6v/SXSbDuYnvVb4
	 WNiqGChpZ1nUY+N2tIyPxmfvuTx0Ne8nXUniWNyOg0B5evOzLiYE3cIIO+XKTNJLypiy7
	 AANHEsq+uklV2w7H4D78TB4AzN7eoyvzqIFBFs3nLeDLLVmxjDiA3XIN0BRKXU3ISyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PObl1c0f;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CF7606A6A9
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 23:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CF7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PObl1c0f
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so76753525e9.1
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 15:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798761400; x=1799366200; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
        b=PObl1c0f33l0o/6qF1/HCCvuurPJFE1B1fSYmn+r4j7/5pE0BTdfTPfyVCytJLKnp2
         wBBnz6vkMdYP6VcauGAEKLlGqutZ3x06wuyiVlH94EfOHx6f5TjAnZOGQ0AdzUTkH385
         Iy7VGrNx23N+LwaOsL+pUyUHGFtCvAbYa+flViswnUaUvX/Pd0aTgrJ//PvDL4wmD+3m
         LXqn4vRAmjdvbktVEaPIGgaeu62fLIbHHAb9QOUIlKSvqXkoE3xz18RKPdq2jQRtK98o
         BKsZ2qSpoF3u9w7aohs/84jfpUBZTkOyyPqIB2Ajg5I4a2YjiCFOUUUeP8Kkr4Tm3WYx
         ajIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798761400; x=1799366200;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypgkBXhhYHSUukyKf0xNTSZ1MBU3sW4iKKBz0D14MWc=;
        b=wORZpHN5P9/UlM6SnokrPmAQ8AEtfTby1yyBhppG2L8IM3qrgTxSXWgft6EAoTxSb/
         6edZgnTOdWqg0dO6LE1VhaL+g2fFwi3UvUw1qdhxEvizmb4+QYwd2686PUIrfn+0YWcV
         4arkXo55XUIbk68g5lRQ0fedRmTuznUC3qhSCn/IRiOwpGDtSIzCyUs9QpBPbhMb7Dva
         9lBDKfpgwk+XXcByuvat5LwGqOa5X5FsUWNf0GbgYtENGCe4Ar/B5V0GKIQC9B0PjPhe
         gZ6NcR1yf1cuoiRR5QkoMe66ry9Cbn31pUnGUvZYr+vagiyGqBWjBhI6x98v7chuTaRq
         t7Ig==
X-Forwarded-Encrypted: i=1; AL+hErGdsDvaTGh5OLJ1XkdoaAp7EqsYrjU2NzDUvHXleIPL6KiKKlnp5De7oSNrco4Y4bBQRR729B1JzS/md9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvzj2+mhkqIeqQBdG+4x3kESOMj/gOlv4nmT5d0K8/MqE8OHse
	QJ1OW0BK/daA4ValJX4MhGC1gyCRpSkYXwo6iTRPzJ13hhXJDqkiGZI=
X-Gm-Gg: AZFdTZecSGwXl9q4RhfZM8j0o2UhSWdxRdw+O0X6020M3tgDB1WICfJCwQ1YQolRPd9
	tT7bANOP0eVXR0ubJl09Vc4Jdqn2ndIIUjYYyjlokhc05mUsVL6Q2vPcqY0aN2EQ1GxlEgrU/lK
	tCp15tdslHsfmPE7APRG/KuIZop7ttyBN7nDk70peTHe4tFv9bcdWrJelQ2ep2EKJxb1zM4xZUh
	/g3w2zL0kDiGanoNJOn0x7s2LuO+6+vyoSiFZUL+gtyaBDCSCqNwpUYdPGS2eX2NpZOO93aJg2x
	sz41ydq8OYElGrBdtMac5EyDoUe8F93c334lM2nJvBrzA4Y/0Qt/i+8vwHLmwWHzAcKkSmTiUB4
	Q1wAtvT9r7iIMDZrcqjksjDVv7tuEPKlfUsMQy2aas2B8d/sDSDjM4PT5zYI4dQ8oGUuRmV+LLt
	wo5BhMlXzWRXHO9Hll12mdLRmCJ02ZYb08ncqdSRHqwu8tlpmcbzTXNYZvOUoTPZcEldc/509z2
	uP9Ks/zt8TNjob0/3lKytgJLpU+DQ8DBC83c02vhbSXkjeDDwoVJ0LlLwj48I4QjPev6KADLX5r
	ovWtsz0VqRGSh2lIZtUtzWGOi85jJiKaQdDjcA==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr519149465e9.1.1798761400041;
        Thu, 31 Dec 2026 15:56:40 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm91337145e9.1.2026.12.31.15.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:56:39 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 23:56:39 -0000
Message-ID: <179876139931.1340713.10194169769080809437@gmail.com>
In-Reply-To: <179874689325.3287.4289753144845558360@kernel.org>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <179874689325.3287.4289753144845558360@kernel.org>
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

- Discovery: found during a source review of the MANA hardware
  channel setup path.

- Not triggered, and I should correct the commit message: on current
  mainline it is not reachable. Both mana_hwc_init_queues() callers pass
  q_depth = HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH (1), so the product
  cannot exceed U32_MAX. Only max_msg_size comes from the device. The
  check is hardening in case q_depth is ever taken from
  hwc_init_q_depth_max.

- Not tested on MANA hardware; compile-tested only.

Given the above, the Fixes: and Cc: stable tags are not justified. I can
respin for net-next without them, or drop the patch if you prefer.

Thanks,
Tristan
