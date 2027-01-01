Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798837502;
	b=EITQ3n04s8KVXvxMjV0EBsGgutNGWg6PI5Uh/uJHg2XmM5t8pFiCQYrNg04yqV3uDQ/5
	 2XFhIvvTtF0s0V0q0p8QVylMwNateqVCAhUfWOQJ0jXCMn6W7/alYUNRo1ho7kjRlMevo
	 BVc4btgRDtV1rBY3yd3nPJPHlSYZa9eCsCBHGnmX/BrT9R7yjr6h9ZPysO0zY4sLZE0Ml
	 jvHuIo35WSyDyr14hiCCdNCoIWxhLwQbHWtzOLtZnVKiXAfYkNRCVhnIWUkZgoyGqYtfi
	 l2IWgz5g7hOGkC5702ucGACtMDYqMWg0R0NHbaios8hki4BPvC8qsY+XMJp6tsmqPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798837502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RusUpsAwdbbuUuSW+KfEZuUd9V+sMnYCF4d+TjOC7pI=;
	b=m9p9zIyoGeIOEQX3gjqNLPUNdrHXOOo9SatqRRnmVzF5JMm+oGJKd8xDt+Fmv1gzAiOs
	 ulcHotgEIaoY49a4z/zmR4GbjfXFNZX0ZylT3RxoIivbag6ilY+aNC+SFH1zoMYIUvhm8
	 IlJCjnc8OFHfV9COFtezmGkRKJ/q02pH6GXuzgHMPD//uSWjCynFNBgbo0Lw+MgmWH6JU
	 j11/4qroCSWWs08HsR5FtSh5D6yyCXwswaXUuHLnU4iR6CV2LFMKJVfikRn816u/Q0hDa
	 rIhFB6SbRCka1VEI/iJXf5iqfAugPTzrGwrYGCikIxlzQ2y+O1r9ozBwf4T/8Jpoz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQiomuxX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEFD606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 21:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQiomuxX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so57436215e9.3
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 13:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837500; x=1799442300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RusUpsAwdbbuUuSW+KfEZuUd9V+sMnYCF4d+TjOC7pI=;
        b=oQiomuxXfSgnRPtnoaPhIrzDaG2caBJCT2QiPn4yn8ISDv9uqhd1auFQ0Db/dm4l3T
         g0zjjCHKXmjEzfqVsci0s5ekwEbdMaqW7lVIN5B1/NNXA/XaOiytwyBj9GiUttI5739M
         FFeCU2U0LaNZ+0frWzsUVnsfeFmyH+CZH/A1rokscc87N5C2vrRlmmOwNIfwFdLdKQRW
         NkIuf0wZQTXQwiedXh/npHnJm6LDUbdAvZ4XKQjjRy8zzH0EDaY1yRdb4gKAju+dNk0/
         fic+y+QJdW76b2Q7LnrdWv+yo7RL02zwpkEcR04M1shbgubHQCeDZ7bPsk4vGupOWgHS
         ToNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837500; x=1799442300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RusUpsAwdbbuUuSW+KfEZuUd9V+sMnYCF4d+TjOC7pI=;
        b=I7URSE9crmwisyEVLwbrFYW2K00koD9vqRVonKInziJaQw7uZYxt2BfbhayTZ/h+VG
         uvSrGWojO/DG0x9X+HGhKpgTnvH/o2Mg+ndT4o1CsuRsLa3Atja7A9H45VNUlAcz3tkC
         p5OrFf98yE8E/O3komxFCIpM+oUINreOZ9eFP+mJLN/7HVZar10raHsrUxW+iEyPGcF4
         Ft9atagD/IUsaTxVZ9HYNWOkKgP98fOr6hXQUzHnghDW87qj6bRyM/Jvftvk6aSBrs4A
         Mi//ekdL1KJBithfpXO705ntC74V5BoL9cxVMBZYWChd6yNYF7mAIWkd6zZ4qwsNFINz
         E3qg==
X-Forwarded-Encrypted: i=1; AL+hErG8jIlRLmP868TijQpVmCh4/13PZDTtglY/NrJ1AkSbxhNaHCkjSe4oxkssVjY0r+KjaP5jzxkVs4fX4sY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/kPwJq+74/iPFJJEFpdQXc4nlKOV71tjDqn51GXoTjsHcCP0c
	vuQTanBY1ahqv3Sxf0Of50Q+9N4JE0Am8Q5RyKXOefR3bLjd1WY/Nk0=
X-Gm-Gg: AZFdTZdY2f+WDotiZpuRtQrxEdpK7vtiWJBT5C8Kx5TXeI7lAigc5AFpcxqgy8HHs8L
	3EMt6kmy2gEd63Y5H0EwSU/5k2MA/xJcsZ3uSvlWPN8zWDm4Cn9Y47pD1tADjVj267uiBCMZNeS
	Dszb8GedOS/8Xwk4W54jvkCRWk3NEEXZZEvfHf2SLizFJIb/bazjYORnxDDjYIx8C4lks1Z+zwT
	KClKxIE6228xGJhhsf3yJ1ZrusOi1ux8rxox4QFgWJwbKL/WGpqFWugnW3oepdfex1Bf526XU6L
	7vzVCXHP+eWtk5LumWEOyxsJwjISi86fmXcgER7yfDJywMI7xhI23L7WuiVxkNDQZorG50hYAny
	1/ggJ88SObxBhya/jXplp8fjbL96FsbSUBhAw7zlCZKD2IS57E+DxrQ+aQBOW3K22yEi3OUOEuT
	A/SLBWNBvXTex2hr8p2eewGzDyFx7PyiijeyxWPQ1c8lLTzNqAKUmhFCq6qd40oYnNrlK+DoJ9h
	UyP6RhqApeSlsu9W/kS0jhynEnRfAk0gyz9hw1zI3Muts/VtS3lRqgus3UQkem2TRFjtj/hlkGT
	h1w5cgWv9dsHVgizJH9lh3mB0oxF8hB8JZDd
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr466680705e9.3.1798837500179;
        Fri, 01 Jan 2027 13:05:00 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm673083765e9.3.2027.01.01.13.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:04:59 -0800 (PST)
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
Subject: [PATCH v4 0/2] Drivers: hv: hv_balloon: validate unballoon requests
Date: Fri,  1 Jan 2027 21:04:49 +0000
Message-ID: <20270101210451.2817335-1-tristmd@gmail.com>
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

v4 only changes patch 1. In v3, a request that was too short could leave
the failure set, and the next transaction was then not confirmed.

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
  Hyper-V with Dynamic Memory: the host ballooned 352768 pages and
  returned all of them in 11 unballoon requests, with memory hot-add
  in the same run. No request was rejected.
- Built with W=1 for x86_64, i386 and arm64 with 64K pages.

v3: https://lore.kernel.org/linux-hyperv/20270101144222.2342427-1-tristmd@gmail.com/
v2: https://lore.kernel.org/linux-hyperv/20270101102355.1971008-1-tristmd@gmail.com/
v1: https://lore.kernel.org/linux-hyperv/20261231184334.4043747-1-tristmd@gmail.com/

Tristan Madani (2):
  Drivers: hv: hv_balloon: validate the length of unballoon requests
  Drivers: hv: hv_balloon: only free ballooned pages on unballoon

 drivers/hv/hv_balloon.c | 261 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 236 insertions(+), 25 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.47.3

