Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087282;
	b=g4awkSTBsM2X7w94ZcYFsW9cpjKATuyB4sc/nDXPG2C6i84BUNkNUM8darRxgIAhbxjI
	 J8DIOMHvV8P2KqUcv09yRUeJ2tcZJa+gPSzxDN71hllnXWd5nZmhp4gnwz8FWcf+et/uZ
	 Jm9D5zagCuddna5fpebmbuXXl1TGbRoEb1D700a9WLwIC52trSlHzbaHwIwnG/5VxPn7r
	 PVSeYYsBrULwERk4sB7EEj7pTMP7rZCl8CgCB3Rm7wDW6EnJza7/a4Z2dg+sSus6UpMdB
	 8p7jlfspWbmPZXSD7yGbLZ2d0/+QdM0OceLPFKGtiYWEWBvuWSTT36iHJyVfFEoNx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jhlRBlKXd9v+rjaIIGpZIvA6LrJtWV9FjElVCjPnPbs=;
	b=TvMNJ7E0IRMqMm7Ca1xTuFpBVWbKeFB0my5ZROU5WYZ7YRisyIwBMClUXyutNsBkZKs6
	 G/a7HvE5cYWvam5WwAr1GZI84UgHFrNRcboxnubYtbSXpynJnrC2dTY+JOlzXMkSZYj4P
	 ImOjOFbCdbtQ78frnLGKNJ0N8LEDgnEG6eYWhO2Q318/U3A85Zki357JibL7B5eX+lsX0
	 4z/SL6pd76z1dyk0HuzpyQYuK0C9pmDzMUXxZ2R2C9YJjgQYk1Zp6poewESHexnBrA9FT
	 4aFk4BHwAzWHXKxvJRtsNFea2mb5ikvUySiBfLPmTcEoxaJ4yE02SHmmredWJB8YruQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NCw4OkE+;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA68A606A31D
	for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 14:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA68A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NCw4OkE+
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c526cd606f0so277823366b.3
        for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 06:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797087280; x=1797692080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhlRBlKXd9v+rjaIIGpZIvA6LrJtWV9FjElVCjPnPbs=;
        b=NCw4OkE+d9TV5xFTokXWdKuC72tXBhRqMQojcW+APPZHjQIN+GIBiPUt/ndv3B2Xsa
         obxMFZZoTMC+0j4/IecHAC6I+IW8g5hy/TKWQvlQtlz//s7dH9CAAQfsrWOx62nyc0ty
         dTsNg4ccMwxVj5qXo9Z7JGiQDUI+a7eD9isqyU8MNY4E/YAor2gdLMcECyFSVF0sTJM3
         U+8FJA5eE4CiT7iKgtAo97snMHIgiwXS6oqbzNyDshL9KdyRvG5aeRE7mNGxCJR0TgdE
         d5vhx6ivWOIig7zp68eoEY0fAmycoD2qImz9FT9ujdZxX9YqItXOikAcf9bnJflK9sTG
         SrSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087280; x=1797692080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhlRBlKXd9v+rjaIIGpZIvA6LrJtWV9FjElVCjPnPbs=;
        b=Ngjcz6ITMsf18m7plKY4WwdUkjsBQQtZAOk6Be592heA1o1eqEObFkfoM/FSLgF7zO
         fnOtcJcGw8jrBaSv0q9Xt1ClBUsM1Oe73jUK1pVEUTjRzdYkrfZ7QGvNTo9k8OvepSvx
         MAoW51Co6HQEhtBErIkITiYOUdbwnS/+ThF4iIimmqa7QeGOovkk87qA/BjdpW13PFJ2
         CZHYD5MAnfOU57LAQ3e3MUkBcqh/8Yyu2lDS0CrOjLNy47jjjwSTRSc+gPhSOeIqpdul
         kg6fVyx0KOU3WBIe9+5lJw0z0zBULc8BSLO4YcJj6dixOiiRLpcawYjHJou+qcFQ64jO
         4l8Q==
X-Gm-Message-State: AB4q+uGDY4q6IfJgWa0TMhdcrftR+N9x7gQHQsI8JhoUko1x0pIeR92o
	Qdq0KtsE+9q+nFYWNw1uC8hHKH78b7+dlrwBFbWgN9q23ASjrGgiV19FCKplUszOvGO5y/OzaSt
	cbNCzlw==
X-Gm-Gg: AZFdTZfJUziZ/bWYq9xBXMl03JPXp0Vin08UnaSTfC7lnhmYkRTEgSp+KRA9hdesvgi
	rvPUSidN1BnlEwnhlJUOZolqogGlkthWaGkWJF9nKPvSqm8aebXyuZdC1sizYcPzW7lGlXptDKG
	wQy7sDFUGgj4Y3JqdDxViX5s2HD+OnHJvO8McaOvRA9yE4VENlawfHViTTHcMVfn2VyS+bWAqgR
	yAa4q/VnIAQzfHczNuuZRF7/9x8qaA8JA/WgUKY45tQfTo69eRLkNfjTuwEqcbK0fbmAVEf06s0
	h5RK5rfPng2Ax8FcFg06h1jxSs4N5ZvXk9WcEQoEApi7fgV7XY5vi60ihtHqtLqnplwJho+P8mc
	QibagTYNqu5+uFpmmoES4Cv29ZvulAQRdPAk8bTjirIsUtce6gk1/959meC9kcrBA9gAs83qjA/
	x13fouRRCPCKncAcoO4rbmiNHlc4S9oBrTL903U+XtBhGEPIj8jJxUaO4vV+Luiik/oj67TaDW/
	mMmXJDkCBBlYFM4ylJbF/MvTFxDfAE9dpCkMGLhQZKTxgec66n54gIoAu9cS6ZMMVIZr5OEav7o
	7kEy5VWdayfVQIEycPeg1JuXj/ikA0knNF7X6ZI+tqXNMtAJyKJEIKuwsQti3Vaxh4f4tthBZpX
	WSdsbyjjuQmad6Er6Inky2Xi1wSdOeY4GNUkCRJpaY59lJVnOqVmHJgA38F9WVeOOqd1v5DD2jM
	TmqmgsmWZugV3cLj1A5NTtH5E8Wt2Qw0vNvWfCiGql9anChxzj7yTZoAGDHEEQV+WEQhQSBElj8
	7qb0ZNmrhzm/6Bk10ZyGS9bfZWFSkpJU7UsXdVbDpSfF3DfjnDFRZ7zg+B68ExEwLf9eafbzKv7
	vBJSA4SwdYW/6enR9t8tn4GruXPe0LmOlqB76Z3qmA==
X-Received: by 2002:a17:907:9414:b0:c4d:18e2:e66c with SMTP id a640c23a62f3a-c55f396ebc0mr69276166b.18.1797087279856;
        Sat, 12 Dec 2026 06:54:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b04fsm189184a12.13.2026.12.12.06.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:54:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: linux-hyperv@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Juan Vazquez <juvazq@linux.microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Date: Sat, 12 Dec 2026 15:54:35 +0100
Message-ID: <cover.1797087109.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When vmbus_add_channel_work() fails to set up a channel, the error path
can free the channel while a vmbus_onoffer_rescind() for the same relid
still uses it, free it twice, or hit BUG_ON(!channel->rescind) in
hv_process_channel_removal() through vmbus_device_release(). Each path
needs an allocation failure in the setup (vmbus_device_create(),
device_register(), kset_create_and_add(), kobject_add() or
sysfs_create_group()) to be reached. I found them while reading the
sub channel offer path for a netvsc fix.

Patch 1 leaves a failed channel to a rescind handler that has claimed
it, for primary channels and sub channels. Patch 2 fixes the kobject
and device lifetimes of a channel whose setup fails.

Erni's series "Hyper-V: VMBus and netvsc hot-remove fixes" [1] touches
the same error path: its patch 1/9 makes the same
vmbus_add_channel_kobj() change as patch 2 here, and its patch 2/9
hands a failed sub channel to the rescind handler as patch 1 here does.
It leaves out the primary channel, the paths where the channel's
kobject was never initialized, and the vmbus_device_register() failure.
The two series conflict in vmbus_add_channel_work() and
vmbus_add_channel_kobj().

Tested on QEMU's VMBus host (KVM, -device vmbus-bridge -device
hv-balloon, KASAN), with a test-only change that fails
vmbus_device_create(), kset_create_and_add() or sysfs_create_group()
for the balloon's primary channel at boot, optionally with a rescind of
its relid queued while the error path sleeps. On hyperv-next the
kset_create_and_add() and sysfs_create_group() cases hit the BUG_ON
at channel_mgmt.c:453 and the vmbus_device_create() case warns about
an uninitialized kobject and leaks the channel; v1 reports a
slab-use-after-free in kobject_get() when the rescind comes in after
either of the latter two failures. With
this series all seven cases (including no failure) free the channel
once and the rescind completes, 3 boots each.

Changes in v2:
- Patch 1 is new: Sashiko found that the error path frees a channel a
  waiting rescind handler goes on to use.
- Patch 2: the device holds a reference on its channel instead of v1's
  clearing of hv_dev->channel, which vmbus_match() can still
  dereference (Sashiko).
- Rebased onto hyperv-next.
- v1: https://lore.kernel.org/all/20261206230514.631151-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261207060510.511998-1-ernis@linux.microsoft.com/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  Drivers: hv: vmbus: leave a failed channel to the rescind that claimed
    it
  Drivers: hv: vmbus: free a channel once when its sysfs setup fails

 drivers/hv/channel_mgmt.c | 73 +++++++++++++++++++++++++++------------
 drivers/hv/hyperv_vmbus.h |  2 ++
 drivers/hv/vmbus_drv.c    | 47 +++++++++++++++++--------
 3 files changed, 85 insertions(+), 37 deletions(-)


base-commit: 5195e9cbd13d14fc0ae29b4ae57399b690caa7fa
-- 
2.53.0

