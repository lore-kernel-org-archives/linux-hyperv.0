Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836138;
	b=cqIlztdtbvmwXQUyLjQGB+Qh5t1+/lGvsUHlRbvI5xwOv2Vs1+IQRRic+tsqUo4cRsgm
	 NhFl2Si8NjnmbvpMLDApRJXJLHzK2Nxs7KT3zZmgsemktV/Lf4VJBDq2rhLYo0H9rvtdp
	 qpJ6vxAynhFzPSwWTqD6nOlufbMRNVzmBczl1O3Fs1G7T7jOav0llTPcPyM1Mwv8qT+K+
	 9XKWwyVQQ9fL5AB4S9GEX6xePr5N6cZgyKaIiK0IByZuIOMta8ln8760IbhOyCu8dcFgU
	 MIqlVDUHfElgUnklls5FsLzt14tR7wJ4gf/hDJeLFjvzDC4qxLMIdODCGPRWT4EeoNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
	b=JvIzps1DUVApzIU7ToLMydB13q6C6d5tuBHE5Gc0Z2gTKy09w02nRqYovIGe9izqXf1e
	 /ajsQmKC/+fkcW8fMR5DKAebvn2nAhhVIQ75cXyhVrsjLt1cTti/oPVH5hzzHETl9nTPw
	 nT62d3MMnPc7BfVg6JYFOHbL/fEuhTJjTXFsJ5koZJUDz5+9L04/aZKcFQg2bOkfH1iUy
	 rN1JdfnBRNwZjkJ7RwbeFUxAJQBeI5hupJQriQLFRflSapl3vRRQNd86NpSPttMvb0aft
	 l361j4fvARG2fdIieUlJEt0gi2Fu5qmxfLfgvkNzrkQY3x241CcpuloKlLULb2jGCAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWqwpbDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78ADA606A685
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78ADA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWqwpbDQ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560203069c7so108829281cf.1
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 12:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836137; cv=none;
        d=google.com; s=arc-20260327;
        b=R6Axj1Upnrn8GmycqntR/07wH1SpyN7mKmWZ+0fNM2jdYWmmWIvuc3rtrdSBhXfHc9
         8ORaOC2g5FHw5l3DA9YDz5CpfWPUEeDlF44sUC9TSUhtnd+Id/IsxBumMaL5Wgkkiy47
         yI4hNHSm9Oi/+HzNO23NIuSBRknrfoK+yf7EaW5yhOFsa9W0VO9xeiYdzTR+05zrfbLV
         /GmLJ6h89GkHLP1PQJ19ZfRvy2i78EcHFlIhGxI8DvIcJHQdJn3A1vVMe+HQVcA0tSF/
         u3EYRdbnk4ZVlgEjxCYVP3LOh0kZcLWBlQ8Z3x2mtNgHILwR9UAAJ+3d5aviWgl5lqxl
         2xgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        fh=iFaDJ/KS0RtLOBSwd2bgDF15IRTklMI4TONchtAESGY=;
        b=bMWgk6fnJK5Mol0Cltlcje9YeeXQZH0UY7zstrHYejQE5caw2p6OYGgTBFVdWwvmDk
         0ji9w4uYdR1mtwZxPoe5u7kwyKnOgAlu+Rp0t1MvDHEsFYVgpNm8FmL2H/ZG9p9T5Vzk
         fsFMOtRVb06lFm4Bag1jTTIw/KtbaFotfiXVDNEi2/Ls9ezO5CmxVtPDL2qzsw6ZV/4A
         Q4iG6pQWG/C2VvquYvYyKXb3mD9mBkSf7mye+zHEgjlUUpwLnOMkmQIzzFrcoNAIRNhB
         chAxYOZH6caDu2WF62ed5ni2y+FExNIJqau8jKI3hBydCQA8jpRmsY1ip/sbdHGpMnAf
         vsYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798836137; x=1799440937; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=BWqwpbDQoS2mbwlamh+7NEQ32wYIHzIKXIaJmq9iQJNFSgx3ltPsUSUmPFvZwd0x8x
         oIdtBuZNrCGK79yiugsdBhGKFf2lI0sFUsF2ID4akHCaGVoQTH916C/xBvJhcIs7pzAf
         cqIiC1GrReFEqru/38bUHisYi/750552pwNUQDfvFkWWWXHj+EeTcSTmpdliANt4uIDN
         zDIlbJk2wtkEGq6lBzo3BmsOSbhQa0b24b5VQQhVcVJdgMDUOW4CvWPfLJ/MygnUp20R
         wldaAy92Q+hZRNHdmYX6uhxed1A5xUisCjx0o5MdpZQjyemoB+749bquG+aFgcL4O2rq
         nijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836137; x=1799440937;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAsW6mP5G1BC1QAH0y1cMimgSwLHqssmxpOtgjeFol8=;
        b=XRpFmdUubL0ng9UpKj6fCtwGBkTM5rNfqLcLYPDa/WhDquGrsHvdOYBk+AiplF4f9B
         Gv96srlYC8HXsRz4yn5wMfQTi45uA5Bb1pqTeNqJoLRgbcVbb0LSbZoYGu7Msjojm1Wy
         vwcVkkvnvpj6RyENc/q2srNL1jrqtlJ9wRUGrxR7PLhURzbCzko3G0zwzwUPcSnxuXSC
         BABeavqtTvDgWuFLWndUeEriKluaBz7lCneLxthL1+q81MxzGlz4hqyrjd677nZrm0mD
         OYumRH7IGVxAbpFCN7AakkXXbFiUTmxzf+a+5i9g9earAfBs/7FTVgkcBUzohx7JmL3a
         gb8g==
X-Forwarded-Encrypted: i=1; AL+hErEZ7IQGE+0FbV5l5hyt7uyTKBqkO+pKGphIEnzGCsbU4zXztuRFXYiQjVNVTbKKl0TjbvvCnpH0bd/LyKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnlp1mppPtc4yuyVChDNFUh7o1ce4heaWAQJVlj/mJmSqTgaJ8
	vFGLOuYwnYfaWDyu8rg46EQFyeKkSb9W2NrU7cIPRxj9w5IP25hhG3n+Ibb/BvaWKmJYazdL7pQ
	ksBuEG6I32m1lFythbrJfXdLGjo4y2eC09E6RhOYi7Q==
X-Gm-Gg: AZFdTZd8HFilG6GhCywdmAEmuOE3y81ydzFyRwsVs6OzGyOQXnDXvitfpCTfzZ7BrHo
	so9OG/f8ASPvvXOqhS1AHL/YIe4cY8jMU73WEeokD5DbumdQKYLubtFfxNR6yKYwQUcUZmM8GRv
	2rR72sOEHiU2OHCskg5oOHs69jPrqy7SxpfPVbIApRGFqO7//OtnzWYID6Vt3TLTsp6PsiekZ0r
	6edyd6YUPxeH7xKZ1YhtUtUdbV1QNqNI71LF7LnlCWV/artIFP72POB8/+5Wp4rHjFeXO9cR0Uw
	RNKA5FlBX//tKsNt4XQ3l7VjUVOqzH6fflIVfIf7+R0p/c08H/00H+5o6JCUKsvKxHOUAxZeYXo
	Y2+k+jlSStaAo1dX7H84qQ5dZMa4o1l60341UKbes4RryVl977fpE5+ZwaQ8=
X-Received: by 2002:ac8:5716:0:b0:560:2320:8ab2 with SMTP id
 d75a77b69052e-5608f3d4b67mr541338741cf.1.1798836137416; Fri, 01 Jan 2027
 12:42:17 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231193341.8077-1-gargarnav2007@gmail.com> <sashiko-outbox-294977@kernel.org>
In-Reply-To: <sashiko-outbox-294977@kernel.org>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Sat, 2 Jan 2027 02:12:06 +0530
X-Gm-Features: Aa3M54qSmdob-UKdHXi6VshjcG0MVqqFpptfi2Q1vBLDMH0id6qsFXsBBXeCpe4
Message-ID: <CADNP_kr1nAW-jTTQKS_x2jnGiLKMrCC0iYh7NwxT+xeNKy=pmA@mail.gmail.com>
Subject: Re: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-hyperv@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>, netdev@vger.kernel.org, 
	sgarzare@osdev.it, bobbyeshleman@meta.com, Michal Luczaj <mhal@rbox.co>
Content-Type: text/plain; charset="UTF-8"

> Should vsock_deassign_transport(vsk) be called after the vsock_addr_bound()
> check so that a failing listen() does not tear down vsk->transport?

True, but I think it's harmless. An unbound socket only loses the
transport left over from the failed connect(), and the next connect()
assigns one again.

Moving it below the check would fix the bug just as well, since an unbound
socket never gets to TCP_LISTEN. I don't mind either way. Stefano, Michal,
do you want a v3 for that?

Thanks,
Arnav
