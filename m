Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814554;
	b=0opi91BbEMYJFnW/g13sjVy4sTUanrdQXcmXhYE0sQjyARYx8Ehl3AwPgKjYTMQF049t
	 zMcWBgGPbceQjMYJfUDyddx4UZ0zkIHBB3IuSDIduNeqQG3WIj4fQlJfiOf3lUjtAQ02Y
	 Yo8mCajFpnDQYdh3nUcsoU38m3PU70ECNlr8L8qtFtnX8v8BXwlBwZ4Oj6b1fdKVvc0TF
	 +UPcTS+9QnulZHIPJOLKZNv3WnCK0vofZR3ougEY88oTy16xNTqiCZHsB88CEtdbIrDND
	 Ysa+/ER35pRDCqCPIlpFoe9h+Vc6nphRPgNBDDT3/Fw4QqeHNvtGdxClr2uWyz9YznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P7VVnaa8RoawwTADGrjyewuM44oIY2veGTHsnVEc1ZY=;
	b=Z8TbsZrm2ufUQnA+DQGNO3XQaqAhJ8CZXgSybsfYSO1nhk2Q/BuTv9Tj91QEZXvf6qe0
	 I6JO9Ew8Vf5cd94TmxwGRkgxzwbWQQQKLDhvLWdIPwgXY1nlNqH/rph1MpcchfTnlsGWM
	 28c1terjPMoTOuuvtcGcd9sdCrVaINp8emqUWwWkBhLlinFoapZBhB877fjlpJFWH/O3P
	 xAyChTSnyWnB7oNtONwyA0kFgpP9a1+j26U2URsEI6JCURP0i0UFGTiRgbE1abz6VMZRz
	 g1jqWhubXvsOkahesvOju2FR0vctsCFHxKMu0P8ths0qesoEhwmXi7vqxmWPS5o7t9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkP9gsW1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5E3606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 14:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkP9gsW1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso53340435e9.2
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814552; x=1799419352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P7VVnaa8RoawwTADGrjyewuM44oIY2veGTHsnVEc1ZY=;
        b=vkP9gsW14zLczd9NueFJJauQPGh1SiZ7dMaqfMjne+oUnLx5o7OHSS0gdMjUmMqic9
         QvH37a+QBYtsK46UiYyiu/RN1RF4uIflGzMQSO2l+TjCaJZViH1ItMF71EwIUNbVVgoF
         zFuAiWHUwuvA6SzmV5yC8BSzn/f+sg5mlVt3ZA1O2taOU1HX3YzlCnGkr5z1UpgE4QHx
         hJEeF78ESwmDMJkL/D6suuFLVE3C+Q0Ji7uqa0gjtqprmRMLBLDbiPmkIRDr3LrnEoS4
         AEdErOydQ11X13OKq9awI/iUkiAbbdq6jaaMK7J9BwvRzgVId0DHhHJo46MmEKR0AJwg
         QX8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814552; x=1799419352;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7VVnaa8RoawwTADGrjyewuM44oIY2veGTHsnVEc1ZY=;
        b=qz7q0WqGHeXGlqiqbTxKiNEkgFoj+OP13bvRFryhxOQjTpAHS2tPY0HTAMwIEC/ULe
         gBkcRyPTQewib99uwX468QsoGI1KdPL1YUdqu7ie/ko9k1LfCmwNj83ZDx063oBnQ+Vr
         0dMDvshkFqd65oGRFNxncup8GWXl5FGDJPlMskx9gIJq2JzlNLcUoUt2dA4YGPgqknX4
         qd5r111jCxQ7YcQ4JGzp9gdTMYRf4vUbyO1AmxlQ8KgKK5XCw+Q/K1BUati7D6ZjQB3L
         aT8ArAs0Dckfwk92Xx/4zHYSZgc45hmpHtFW1svxIzbNnolbRBWYX6Hfqe4xaKv6ELyU
         iF4w==
X-Forwarded-Encrypted: i=1; AL+hErFO+GGA156Wtpzo/UomaQSBT+QphD8dm4bm6/wwb0h5RsNVr0+7MwKFdyrs9ElwIf7YWoA0FffgHrvsb6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpmwPiaPIQHKy7fOc2YeEUwVD7Z5QArjr7ptwBNZJBuHLZcJYd
	/4NW7w2K2/nlD6AoCVxwh2xJOIM1qXv83rXo3ElZb/iTh7newpuls5c=
X-Gm-Gg: AZFdTZeKAE1hvWEWyDAVKhnlg2Nn/lt8bWtfF1R2VhRC9umkIhg3D+Ur2lkH2fywVrf
	wuhiU1G/NQLKP7xHVYaaZCZ7K9+kuaBUGdwKizYyaHdlmH2wBXFqB+fOmaAwCHGaYwm+aemrMYd
	yqJwwmrf/kHDdppVW7bs9/q/3xjewSaOJWrqO6M1slupurIsnqphih3JqmbU+GpX4Lw6Hy4Io0z
	VaDlx1zQJVs2K/WyVOZQXldt8TCi+iKWD8HYXtY15BO6tekIJAEWFKzHMTQOXdJ6Om8x4MLdCl/
	u2yMNxteqpZoERL6oLRDbM9NGi27SGcienkD7gVRreW4n1fcOLWajaKjyCCodJmjsvbyWCgb3kH
	F+hRQWOM7EJnoM4noHM/CMrrhmr8On+J49YPwGgxvhRSJKr20RFbkHiffd/UVNiW/Tbsd/PnHMT
	xuysVgs/fT0fd2dny+3rjPniGMPhGSSSkpzTQnLELlZwDfy7xsdOjh3nJ2/W07Z968CpZ4a7ojD
	gWqwOioDdSOItrMLPjAAjjmaIPRuCUyrN/qpQ8XLmSHPIPhtsoI3mokFtOAHZHrulovmA+M35Oz
	3kdj+nbNdCehMRETQ2BiGOQl2XOpwevUtNBX
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr524199485e9.25.1798814551889;
        Fri, 01 Jan 2027 06:42:31 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1056935045e9.9.2027.01.01.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:42:31 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Markus Elfring <Markus.Elfring@web.de>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v3 0/2] Drivers: hv: hv_balloon: validate unballoon requests
Date: Fri,  1 Jan 2027 14:42:20 +0000
Message-ID: <20270101144222.2342427-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Tristan Madani <tristan@talencesecurity.com>

balloon_down() trusts the range count and the PFNs of an unballoon
request. Patch 1 validates the length of the request. Patch 2 makes
the driver keep track of the pages that it ballooned, and free no other
page.

v2 marked ballooned pages in struct page. The automated review of v2
pointed out that the struct page of an arbitrary PFN cannot be accessed
safely from the channel tasklet, that pages could be freed before they
were reported to the host, and that a transaction was still confirmed
after one of its messages had been rejected. v3 tracks the pages in
bitmaps with a lock of their own, which addresses the first two, and
remembers a failure until the end of the transaction.

The unballoon response has no status field, so a transaction that was
not carried out in full is not answered. Please let me know if you
prefer a different behavior.

Testing:
- On mainline with KASAN and lockdep in a VM, with the channel send
  replaced by a stub: malformed and partly valid requests, transactions
  of several messages, failing and retried sends, and balloon_up()
  running against balloon_down() on another CPU. All pages were
  returned and the counters were back at their initial values.
- Backported to 6.12.117 in a Debian guest on Windows Server 2025
  Hyper-V with Dynamic Memory: the host ballooned 351744 pages and
  returned all of them in 6 unballoon requests, with memory hot-add
  in the same run. No request was rejected.
- Built with W=1 for x86_64, i386 and arm64 with 64K pages.

v2: https://lore.kernel.org/linux-hyperv/20270101102355.1971008-1-tristmd@gmail.com/
v1: https://lore.kernel.org/linux-hyperv/20261231184334.4043747-1-tristmd@gmail.com/

Tristan Madani (2):
  Drivers: hv: hv_balloon: validate the length of unballoon requests
  Drivers: hv: hv_balloon: only free ballooned pages on unballoon

 drivers/hv/hv_balloon.c | 259 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 234 insertions(+), 25 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.47.3

