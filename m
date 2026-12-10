Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893330;
	b=mHQdxYDha7jOFw0AhtAH9ZFkkNl9ZE7AG1IGpBwtrinzYZRUDfiuFsbObZkr/AYPBMqK
	 EvKxKQ1RBR4wZEDjnpE8M7tR6UIb4wnmghvBkkacYeKI7giHJzHswvzJ6SFiUhZA1Hw5/
	 KWE6y12l9Tc6khON46hqWdT9fglRg3WVVLpQbTBKErA3ws6rUKHESQXSjdpbXXXq2qnCI
	 EcALUPVFkY0yLdKkRp6NvdGoNQkIkCuz2WjnVQBZvk3ULCCECvHEF4fB8WqC4XCCIJ1sQ
	 40wD3kbFrUdLM+AE+9kmyQXdFkYBFvJqFOv+PDz5V8KuhJJhsM8NulDmaZIaV4TbMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893330;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=ZmCq8Jkkv3dMF913HAFsyDArfqW35nJlwU1GqxHWiQLlvmrE+FrRdsndzvLROQuvmRi4
	 0Z5ek0QAORx9ZpioVi96/bI3UKdM9+yFjaSabNqlzoocYYr6dD2QQouUnXCnyI98xdhhY
	 nYMr7JaouE09MZyP0+t/CjfaTCYQwukl6AOYVaDgP53T7CDw5QbGACkGiMnfleETCNq5T
	 8XpHpA/4kCbzHjPq+KRXeC2ifak35K4s4tykwJUw6A4bCWkzEHeMlbqRORUHLRe7GwnZw
	 jWxZCzjzdcdyvt6wi5ifceQApkzo++TgaYlqQsEccmOZVhwjhtoa2JFRXCgJpc/qM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b="qQnG/coh";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=T4vpbsHn;
	arc=none smtp.remote-ip=23.251.234.6
Received: from e234-6.smtp-out.ap-northeast-1.amazonses.com (e234-6.smtp-out.ap-northeast-1.amazonses.com [23.251.234.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487DF606A31A
	for <linux-hyperv@vger.kernel.org>; Thu, 10 Dec 2026 09:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qQnG/coh;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=T4vpbsHn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893329;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=qQnG/cohB7IQxlHi/10I24A/zupyRqdP8nwrHItP+Gkaj72lFa9gX6MFsZP0sJdS
	H1z4VvcbgYMJ47+9IzBJhzWlKoigqX5Agyu02TfyDtKH/ZAcqLLacJob/TInDliCESu
	4YYsQNjhtMa+IGUhDJ0vqgRZu0aTku/QFlnnu+F8YmVt4zUW3Bte84p36jsvRayHG2n
	J6721+p4pvskKUqi1Nnnyd3qcvi6mpObyRUy3ajc7bbexTTeEkQYatIe1ODCqxqkZ2l
	kmnpmOajWO92j4XVcprbKsynp3alQhZJeIwq+pFSjb/+VBs1mGL/vwf2VtnwCRMtjY5
	zUPDewisqQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893329;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=T4vpbsHnzKdhmLPedyidvSAblvraUcNQqJpynbbCn3Y4DwIYOH2qD3Zl+dz2OpG9
	ksqdkpScB0j+EyHwtXqL3Eh15u1XXbecB5Cw4+uEmn4xUvs0Xciz7EX5XVFNkLbxR/a
	zfeBFk4ofQUegHJ54uIvnIwZPfKPzZCOa5/ZxV0s=
From: Customer Care <care@chinamailservice.com>
To: linux-hyperv@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8C?=
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f30468c-f71af2e3-6474-4a74-b667-aabd9262ff57-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:02:09 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.6

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8D
