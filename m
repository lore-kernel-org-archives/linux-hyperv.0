Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270055;
	b=07ooyzppSVhzhObYhJxzTbTjEpWgpmNSCb/161o5xjpEC6mWMwqYKOqo+6WYpIgUFHTv
	 fTTLhNp7TmAI21h4FJEAmRhDctv6BrH1NVWAQQ7dg7h1nVh/dHeJNRdPPEEKZw4SlfAVk
	 FOgA2jzIclZo8Jp7y7hTBJKYJz1vWfHW10yhAtqCIZQ8jr8DMfNjUYGfj9r1mplayxfV4
	 wbBJ0hTw5LmTHGnlQOW/zN9pKK5dF0ADR+VRdAGToumwxm2MTRLosynA8m3gqKlPqV1cu
	 wgRpC9Q5QnteYLwb4kLeLC2WOWW1dF/Dsr4qHfxXsvuWvw4Ur9YqRb/NLDGQHF3/H1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270055;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=k23OtExMvXjDQCpfFhf6uo7lyl3JVKvWi4yD+3qYE1s=;
	b=vEXMJVeeAgea3SYUSj1qBOldWUL1TbCNqEALMpuPacsBUPFjIJ/ZBwZmiS1NG/p7kEfh
	 ETfyfFJnaQeu6lL+EWI3FD5u3lOdCRIPh6IRJPfvOusTUbD4rl8/epwVmAggBg4OUyet7
	 tyo5FUD8/xrUrTz2MrZQrmrJl6Dq4hGEDaw+EfP0a5g+SjVe7aY5J0CdQP/TwdinGqYTW
	 xW2fVUXuvGAwmQ4UPI6tNNGrOT9ju0/txKmnuii1+sywpMiRaBYLHHh6ya3OxT4t380wy
	 6gEs0t7f+2LACGIqiPJtndWr2Bs+r8z+9Bk9NVn3kspsLYyHJ08Wo/c0I4UsaU/wtsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ET60ipDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A71606A31D;
	Mon, 14 Dec 2026 17:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ET60ipDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBEFE1F00936;
	Mon, 14 Dec 2026 17:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270055;
	bh=k23OtExMvXjDQCpfFhf6uo7lyl3JVKvWi4yD+3qYE1s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ET60ipDXdeXwKG2AkpY8+cvv4b7squMKIw87T15TTXviNpe7BxlHaNhT8t+ECak25
	 fWJH5kfIoWbFkmHgPwE2gAgP4xwDcebVdSym427x4DYug6FHZa5ZyREd86siECFFOD
	 eohL+/AJCCTVgY3WHkh9Xey8OOE1YLwyo2a5jYPi4W+2qhsZDT+PZq4TfRCYjbSgOV
	 OriukwA/Z/WmqlThW7mEvYJ3+KkthjT2uPCx25DSjBPkCQpWqYDDH8/aomEOKUcs0c
	 Rl91BOQB8EIDDPVvIcCUH7Lo5KNW5nBzalMfuABxhiuXABoHtCghFosEW8t4fO81bz
	 EDQq/XtiSPsfg==
From: Hamza Mahfooz <hamza@kernel.org>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Naman Jain <namjain@linux.microsoft.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, linux-hyperv@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261210083725.430000-1-namjain@linux.microsoft.com>
References: <20261210083725.430000-1-namjain@linux.microsoft.com>
Subject: Re: [PATCH] mshv_vtl: Recheck pending work with interrupts
 disabled
Message-Id: <179727005486.891772.17538047665878716288.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:40:54 -0500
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

On Thu, 10 Dec 2026 08:37:25 +0000, Naman Jain wrote:
> mshv_vtl_ioctl_return_to_lower_vtl() checks for pending work with
> __xfer_to_guest_mode_work_pending() before disabling interrupts, and
> does not check again afterwards. A signal or reschedule IPI that
> arrives between that check and local_irq_save() is missed, and the CPU
> switches to VTL0 with the work still pending. The work is not handled
> until the next return to VTL2, which can delay signal delivery and
> rescheduling.
> 
> [...]

Applied to hyperv/linux.git (hyperv-fixes), thanks!

[1/1] mshv_vtl: Recheck pending work with interrupts disabled
      https://git.kernel.org/hyperv/linux/c/68d04e92670e

Best regards,
-- 
Hamza Mahfooz <hamza@kernel.org>

