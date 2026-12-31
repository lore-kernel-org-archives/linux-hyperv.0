Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699059;
	b=YfgQIpOisvXLlK5Pm6+azHCXGiUEWWkN2wrkn8KzG/INYkB72O8MB7lHTnfqRuW2ilF2
	 vlHoKH/NXtsWOlePsY6sXk/pCa+U6KqBwPU1QG/gye33o1AOHsfl4EU35vdW7HNt8pquI
	 XVGa0Ax28+244K73F/PPXLDw9eepB3Mg4aKnWue2kHzZ6360VShQ+dk8KmY/qqex8aXWl
	 FB7Bw85nIU2GYniBddsbgcLoRjNv314nhIJaiuT1hzT8YacjYxfFa2UPAgIQqYdyBJ8Gu
	 btfEFfjft2cxT8Cv5oqhuunQqrtFAsqlrBD39ZKmDjZnklHFkkhehNUVRnw7453eFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699059;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=rNc+0vH336G7T+DUd6XY9a+d99AWhYiVop5hxUW4bHg=;
	b=H9S4UKsg2cHILPJZ58A2kHAvTjQNlxHXVQahJjjaAwCDlGZnwgV/a4koF4Sn6oRLc3Kn
	 xLvlYHJ/ir7fEJ/PhszCIjcvj5IrBXNh2V7EdiZvdr1S8KrDg8Cb7gQsLyND84h9fEn+e
	 A5hlf2Vu4Z7FcwcZfV0JhUE+LYxPIav2oTA0LpvhWA7yUOCkdaWTATfepBoQ4keGPY6x6
	 JMHQ6aZxkopys93oax9wmAgzECdtUjPh9y4151G4XgIfLToySiWuhl1A7JaGERVSRWzCa
	 k6aHIhwiDcvZAhj36/iwQcngxZGQO95+gRGSGpy0k0WIIGqWJxxmEpLxUNnuTy8H/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Iw3R30XI;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F520606A31F
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 06:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F520606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Iw3R30XI
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id DC5BB20B716A;
	Wed, 30 Dec 2026 22:37:31 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DC5BB20B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699052;
	bh=rNc+0vH336G7T+DUd6XY9a+d99AWhYiVop5hxUW4bHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Iw3R30XI09+oNL8BJqVrZ8wcX3YTUa2RNGBxBPeTv2fAhSZ87IRa7YZd7inmALhNu
	 751pbJA7CXzu3OBLtnvrVwKSxUjAuoxIILZ2lOJixkFBnuQ3Gdff4fa3ga0HnwAyTe
	 1GbBQQfiC8NozM9G7/x7J1taXb6neZ6/525byUX0=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 04/13] mshv: reject /dev/mshv opens until initialization completes
Date: Thu, 31 Dec 2026 06:37:21 +0000
Message-ID: <20261230080628-mshv-snp-v9-p04-reply-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290213@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-5-weh@linux.microsoft.com> <sashiko-outbox-290213@kernel.org>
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

Thanks for the review.

> - [Medium] hv: mshv: UAF of mshv_dev_fops and module on init failure
>   during open()
> - [Medium] hv: mshv: early misc_register() and -EAGAIN break blocking
>   open(2)
> - [Low] hv: mshv: dead mshv_ready clear in exit and inaccurate commit
>   message

I'll drop patch 04 from the next revision. The early misc_register()
predates this series and is independent of the SEV-SNP port. The gate
blocks early ioctls, but misc_open() takes the file-operations reference
before calling the driver's .open, so the gate does not close the
module-init failure race. Dropping the patch also removes the unexpected
-EAGAIN on blocking open and the ineffective readiness clear on unload.

Publishing /dev/mshv only after initialization is complete is a better
direction. If registration is moved after interrupt callback setup,
failure there must stop and drain the callback before freeing any state
it can access. That initialization and cleanup change should be reviewed
and tested in a separate upstream fix, not in the SEV-SNP enablement
series.

Thanks,
Wei
