Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802396;
	b=xSPBQ3/zI6snSkylcwMxb0oeNcZcudget2kpMuHuc++tUmDI6CQMhZHYGnUWG/vbVsf8
	 jkIDb5pKLo2Cd3N9J8Ei/oClrcyWL3/6NnGiiRbotfx1hfT6b5fiUFUFsQixhwDg4IZfq
	 1ZwnGbSUzvGhoTgVBArTooIK35LzRFeh6YNkCaipZFB2+bHO3Ogv1VBC2wJ3Vhopmt3//
	 /Cet50WqbdwVNql2+5jel8Oe67/x1z47GrfFpDDXkRDQg2N4J4fWKGtXhWlFh5AF4tQde
	 lX1EEovQRN5dOrTo535G3VbviALrXi+0fZIwtS8HvJuVtLSeiLhYQix5ZvQYS50+YpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
	b=KJRWYefS3Yj8LAarJ26yK7qnxCV6C9ihq2Fu7DmnkfjxSydmeew+kJQXIfIvbHUyY/vn
	 hFPUpjZ86xEyQq0eDAcqPEpR0FGdyTItPEN8UVvX4XDJ8D/e0YasYZ56L9IADLwlGh5WC
	 I3MsJ0O9QgjF5+FcBiJ80uV0HKJlD4wFeNFgh1Hq6kjbvtfpRLlkrhVPzjGQemliEw0+L
	 F8SGQyzv1cSZHt0Jv9IizG+prxbgbRiSZE9We5+KUpGfYSHX4BNvim5Rtd9CVaqW6fEb6
	 EHUQenINimEBqZmP+urpJO5Gq06YuH5Vxes2YA29Fy+oxpbNH9qC/03gfvpFsZzapOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HyEGN6D;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C52606A683
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 11:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HyEGN6D
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so14482965e9.0
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 03:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798802394; x=1799407194; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
        b=0HyEGN6DsgM9nOW9/wwBWsDDrVg689w5yTUq+JKTybVY7Dz2WgN/GFtAnjDJIcCq0I
         BvZjWClMEVwUJ59QNufL3krm9EpNuRmYznKl/lXLo8g3gLJDthtaYvIcWYtmAwDkvdlb
         OxtXWeOImNi9pjz3OI1D+LeEowkernbbq/xooXhmtIsb13Xv5Dmdc/3LBDta4oHcejg+
         1iIvbDv9Mkus+PKwx1i+PZpMP2CWZLi7cD6YlncDHTpW78G+zqaSGTS0x0Jqyak9QtW6
         Y2yKy8Va4sZwciItRBvQwFpF0etWfynzLdhyx+36KMgjBUdDzzHt0JpO2ZRC7+VqYbHi
         Vigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798802394; x=1799407194;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
        b=UKCl0LR6ookT+9V5JHE7LAptllaOkVZyPpNnckUxEDz0bxVTCDHpW51js3wQADz/3m
         LL8yw2+uS565Orio4R3dKf/uAFfkLCdVGGmhQNbPUduLz52vhnPg+YPYsta+bj8pCQU6
         JcutpBm9gUlE7AfwAsiEJNJ6WI3zC701t4iWjwEk6CwSs5jzF6l6ysv/2VYscBOM+SV4
         pf1nXLBdpEu3Lw8kWUzciRqY9R0AQJjlAXvtiJ0xMKr1i51oiP5MuRChNPcO59Fnnexk
         9DExvTopyAX3B7xWgvuITRCWqQmeUp3024FRERB1WpHh+O5yduzZCENG5n1QUrYnmEGL
         Ym5Q==
X-Forwarded-Encrypted: i=1; AL+hErF6tChQZ4ji6NEPj/IGRYxcU7IU31luc8serDMgHj5i4riO6rRFO8QMgXjNL9teScIhxIVbrlZXrseT910=@vger.kernel.org
X-Gm-Message-State: AB4q+uGouLGMUNRvgX9uanyGUSmm2NWcGoL0DCFPYklRERYeFw0srhMG
	cRH5YQiEhq3YxMdccGBVcUlWC0UCj/1bkinGmpVakvwOwnCl83Vne8I=
X-Gm-Gg: AZFdTZdqIfzuCmnWp+DvNjm15qnJHauCPql3IGzg5p8CZ0RQv4ElFi36kQJ9nTQgWFq
	R/0mSE6ykT54TRNddBMFVKeDRfmcCS78nNo9gdp+pV5mpCBnjoi2j6JQr9gTurZ6UopIdxRQayM
	Qajph1KEfdSgxY2scX0MMH5In242wfL8fDa4lpq7nCCaPshTd4BZRUXqcz4iRLrt58LfHPtILIN
	59PgbdZNOrzef1SepvxSRAZNns5np5JRKHDK2fOO+3sgIXH3RQjlHkDPm9hY3tP2adR7RW2fPQ3
	8To/eIp2UeUoFtBFMPRO/SUz/oNHtHwbi5tHiTlfzJOmxcEBFX7ubaq3byGN+Vb0JggU7bqB3D2
	Dr5iVDn2VNKaamgavSO3w4Im8nqVJry+pwgU0JB+ZwzE0ghrmNLMerTsLmICZvoxTeJi+PT9kWD
	PH3+4UQ4k/8TvvUTBpE8bDqVomawo28tG5RdMKHOjMe72l5ZY/n6kYTODhUP5gyGJf4JnQrA3fd
	pJ4ukU5rkNaVIxbStglovpFjYJdT2TGmsrYlvAYxSTf/6LMX98DnNSuYJYl0RyrFebtUC3y/odB
	POki9Iny9Dvi2Q3Q
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr389301035e9.9.1798802394283;
        Fri, 01 Jan 2027 03:19:54 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm986831075e9.11.2027.01.01.03.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:19:54 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: andrew@lunn.ch
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Fri, 01 Jan 2027 11:19:53 -0000
Message-ID: <179880239363.2013558.4570246737821182969@gmail.com>
In-Reply-To: <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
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

On Thu, Dec 31, 2026 at 10:45:37PM +0100, Andrew Lunn wrote:
> > +	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
>
> Why cast to u32?

q_depth is a u16, while max_msg_size and buf_size are u32. The cast
makes both operands the same type as the result.

Mainline does not need it any more, but before v6.1 (d219d2a9a92e,
"overflow: Allow mixed type arguments") check_mul_overflow() rejected
operands of different types at build time. The driver goes back to
5.13, so the cast keeps the patch applicable to 5.15.y as is.

Thanks,
Tristan
