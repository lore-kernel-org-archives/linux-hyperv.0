Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050556;
	b=ddriANFxf7CqfzmyKZEJe8iRX1Mg7f3F5ei0qCFNsMMurqPTiSbJEIS8VOOCwkKxB+Ed
	 Y/QtCk1BO6x94yXV7zQimEQ0Y6jUjytBjP+qvRamLlzFRlRylfq72aqfR5aLdSzk/HbKg
	 lJFYUhM1VCX//CM7yzJlIspz3rwOlmJ9Vcczmh5ZABzVBGlirqyWdAG+LKyHcgSWRG08A
	 hYXObIE2ahuJVQCVoZ1NjzffUjMjOGYU5iMjgvtlJKaqLs9jX/lD9BZ4EzFQcO7r2Ho/3
	 GLghh/vB5YeI738LO4ryJf9umiMshS9pImWFIukiCWDJ9inXbWcLMnVof5qKIhHQB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050556;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 X-SRS-Rewrite;
	bh=9nP9Fn9s9vvphT0WP1qAFY5sGguYkGrSPxeR6JdctlY=;
	b=As3iqCfMRZNTwwWYzm9ji97KCJZYOFgzx7phRHhA+1Fa81oNdsrtJwkbxOiuGKvQN+ys
	 EdOJGronlVkwiqV1QILnjps2nwHPL9wy1cva3XDqqDOBWkLjAQr9YIU6zTltf/L1KzSoV
	 dKd8nAvzIT+Ycfb85jemXy+C0jW0Xv9zdqfdX8XyHMagMgGZl3RQfzwJySgsakPC6vZ7n
	 /kOaPcDWc8A8Djwir3/vycDm8/aej+ZoOqo2HWsISvPQI5jICmTeFiKZ8lf4nkY1phjV6
	 lVg9wfiCkuCMn1FM+kgF9dOqTzk1vuG7KF70DkSk74ZVOU0GSCVWmbZrngN2oJ0+poA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=casper.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SXpgwHXe;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA10606A325;
	Mon, 30 Nov 2026 14:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA10606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=casper.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SXpgwHXe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=MIME-Version:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=9nP9Fn9s9vvphT0WP1qAFY5sGguYkGrSPxeR6JdctlY=; b=SXpgwHXeyuDQmk4JJsvG6QpTEC
	O+7S7KE+htILIcqHwLjGAsfuiv/KsnG3LWiXLIkjKMrbzm5UPc/jE/2FvV0ySs+DzqLBKjsxuoiyc
	br5KKEAYPWHGZd5wcEGytLW5yTZ40vViSav+sh3KxFOQmflXpW54BGEA9oEYdUscmBQrQyFuzEsIT
	KZ0JSSsOWDhXmta9L5QjyUoWrGZZSfKN9fXGJu1PBIhBDVzAo6OTL1x9G7O+8bxfi+f0R5z71MGxJ
	JsHXDlsvXPrPmo/rn9KIAzGTrtv0vTxY1sLLjp5+E2EBkUnnIoQEAkol0SGq5VEjfpgd759TbVy/F
	sH9icuXQ==;
Received: from 54-240-197-227.amazon.com ([54.240.197.227] helo=freeip.amazon.com)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n6-0000000Evr0-2YRy;
	Mon, 30 Nov 2026 14:55:40 +0000
Message-ID: <ef6664e1a253c40cecda0f14320fc811840da2fc.camel@infradead.org>
Subject: Re: [PATCH v3 00/15] KVM: x86: Exit handling for Hyper-V hcalls,
 register intercept
From: David Woodhouse <dwmw2@infradead.org>
To: kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, Paolo Bonzini	
 <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Vitaly
 Kuznetsov <vkuznets@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Joerg Roedel <joro@8bytes.org>,  Tom Lendacky <thomas.lendacky@amd.com>,
 James Bottomley <James.Bottomley@HansenPartnership.com>, Thara Gopinath
 <tgopinath@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, Michael
 Kelley	 <mhklinux@outlook.com>, Nicolas Saenz Julienne <nsaenz@amazon.com>,
 Nikolas Wipper <nik.wipper@gmx.de>, Mushahid Hussain <hmushi@amazon.co.uk>,
 Sriram Nambakam	 <snambakam@linux.microsoft.com>, Zack Rusin
 <zack.rusin@broadcom.com>, Doug Covelli <doug.covelli@broadcom.com>, Jim
 Mattson <jmattson@google.com>, Thomas Gleixner	 <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,  Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin"
 <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan	 <skhan@linuxfoundation.org>, Paul
 Durrant <paul@xen.org>, Xin Li <xin@zytor.com>,  Francesco Lavra
 <flavra@baylibre.com>, Radim =?UTF-8?Q?Kr=C4=8Dm=C3=A1=C5=99?=
 <rkrcmar@ventanamicro.com>,  Liran Alon <liran.alon@oracle.com>, Arbel
 Moshe <arbel.moshe@oracle.com>
Date: Mon, 30 Nov 2026 14:55:38 +0000
In-Reply-To: <20261127152730.99319-1-dwmw2@infradead.org>
References: <20261127152730.99319-1-dwmw2@infradead.org>
Content-Type: multipart/signed; micalg="sha-256"; protocol="application/pkcs7-signature";
	boundary="=-eItipsYqu+QFjJYNUhXV"
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~24.04 
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html


--=-eItipsYqu+QFjJYNUhXV
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-11-27 at 15:27 +0000, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>=20
> Add KVM_CAP_HYPERV_FORWARD_HCALL. As with KVM_CAP_XEN_HVM and
> KVM_CAP_EXIT_HYPERCALL, KVM_CHECK_EXTENSION returns a bitmask of
> features and KVM_ENABLE_CAP takes the subset to enable. The first
> feature, KVM_HYPERV_HCALL_FORWARD_UNKNOWN, surfaces unknown hypercalls
> to userspace through the existing KVM_EXIT_HYPERV_HCALL exit.
>=20
> A second feature, KVM_HYPERV_HCALL_RET, allows userspace to choose
> whether/how the kernel should complete the hypercall, populating a
> 'ret' field with one of:
>=20
> =C2=A0 KVM_INSN_COMPLETE=C2=A0=C2=A0 finish the instruction, as now
> =C2=A0 KVM_INSN_GP=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inject=
 #GP(0) at it
> =C2=A0 KVM_INSN_UD=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 inject=
 #UD at it
> =C2=A0 KVM_INSN_RESUME=C2=A0=C2=A0=C2=A0=C2=A0 do nothing; resume the gue=
st as userspace left it
>=20
> Hyper-V needs to do this in some cases, for example HvCallVtlCall and
> HvCallVtlReturn are supposed to raise #UD when they are refused.
>=20
> Further features will follow for HvCallVtlCall and HvCallVtlReturn on
> VMs with planes, so that KVM can handle VTL transitions in the kernel.
>=20
> Also add KVM_CAP_X86_REG_WRITE_FILTER for trapping control register
> writes (CR0, CR4, XCR0, IDTR, LDTR, etc.).
>=20
> Add KVM_CAP_X86_MSR_EXIT_INSN to allow MSR exits to gain the same
> ability to COMPLETE/GP/UD/RESUME so that they can be handled by
> another plane too. The existing 'error' field was already a u8 there,
> so userspace can just opt in to using the new KVM_INSN_xxx values in
> place of the existing 'non-zero means #GP' behaviour.
>=20
> The VMware hypercall series=C2=B9 needs to fault its instruction too, and
> with more than #GP. As posted, it has its exit carry a vector, an
> error code and a fault address for KVM to inject. It can use the same
> model, and the complex faults can be injected with KVM_SET_VCPU_EVENTS
> followed by a ret of KVM_INSN_RESUME.
>=20
> The completion result code deliberately does not cover:
>=20
> =C2=A0- PIO and MMIO. Those completions carry state which can't just be
> =C2=A0=C2=A0 dropped, and VSM has no use for it: what a higher VTL interc=
epts
> =C2=A0=C2=A0 there is the memory access, which faults before the instruct=
ion has
> =C2=A0=C2=A0 done anything.
>=20
> =C2=A0- Guests with protected state. There is no instruction for KVM to
> =C2=A0=C2=A0 leave alone, so MSR exits keep today's meaning (any non-zero=
 value
> =C2=A0=C2=A0 fails the access), a Hyper-V hypercall always completes, and=
 a
> =C2=A0=C2=A0 register write filter cannot be armed. Nor can one be armed =
for a
> =C2=A0=C2=A0 plain SEV guest, whose instructions KVM cannot decode.
>=20
> =C2=A0- KVM_EXIT_HYPERCALL, KVM_EXIT_XEN and KVM_EXIT_TDX, which are
> =C2=A0=C2=A0 untouched.
>=20
> On an Intel Xeon 6 (itself a KVM guest, so VMX there is nested), on the
> series as posted, the three new tests and hyperv_forward_hcall pass, as
> do userspace_msr_exit_test, msrs_test, hyperv_features,
> hyperv_extended_hypercalls, set_sregs_test, cr4_cpuid_sync_test,
> xcr0_cpuid_test, smm_test and state_test: 13 of 13. The three with
> emulator legs (msr_exit_insn_test, userspace_msr_exit_test and
> reg_write_filter_test) pass again with kvm.force_emulation_prefix=3D1, as
> do hyperv_forward_hcall and nested_reg_write_filter_test.
>=20
> On a bare-metal AMD EPYC 9R14 (Zen 4), also on the series as posted,
> the same 13 pass, and the same five again with
> kvm.force_emulation_prefix=3D1. The three new tests also pass with
> kvm_amd nrips=3D0, with and without forced emulation; there the
> instruction lengths come from the emulator.
>=20
> An earlier revision of these patches is at the base of the full VSM
> tree=C2=B2, on which Windows Server 2025 boots with VBS and Credential
> Guard, through the hypercall and register write exits.
>=20
> One open question, on patch 7. It reports
> HV_X64_HYPERCALL_XMM_OUTPUT_AVAILABLE unconditionally, as it did in
> v2, although only a VMM which handles forwarded hypercalls can honour
> it.=C2=A0 I wonder if it should only be reported once the VMM has opted i=
n,
> perhaps just tied to KVM_HYPERV_HCALL_FORWARD_UNKNOWN. I've left it as
> it is for now.
>=20
> Based on v7.4-rc2. Also at:
>=20
> =C2=A0 https://git.infradead.org/users/dwmw2/linux.git/shortlog/refs/head=
s/exit-insn

I've dealt with the Sashiko feedback (which as ever, was different to
what I'd already dealt with in local runs), and pushed it out to an
exit-insn-v4 branch along with the complete retested vsm+planes stack.

I'll wait for a human opinion on the approach before reposting it
though, for now.

--=-eItipsYqu+QFjJYNUhXV
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCE8Ew
ggWvMIIEl6ADAgECAhANkOKMSmGXhF5eMl0rsRhvMA0GCSqGSIb3DQEBDAUAMGUxCzAJBgNVBAYT
AlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xJDAi
BgNVBAMTG0RpZ2lDZXJ0IEFzc3VyZWQgSUQgUm9vdCBHMjAeFw0yNDAzMTMwMDAwMDBaFw0zNDAz
MTIyMzU5NTlaMGIxCzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjE6MDgGA1UE
AxMxRGlnaUNlcnQgQXNzdXJlZCBHMiBTTUlNRSBSU0E0MDk2IFNIQTM4NCAyMDI0IENBMTCCAiIw
DQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAOfSIeC0vv1xPQ+dgSxbIIrkaru6skAWJYaGFzmv
q4Kq+2wU2jxhcWlJg/JeP5jEkq/LM3pn5aaLao79j+XRmS7J1ZpJKUODJVoM4s9MQJhTMvo4qS5Z
S64g6QR7Obkz3I1Lr3aWeSBmDDEyzue+NKtuWZ1Cxy3RdXo/w5HgRc3l2AercOM3Gt1XonTzEtTb
Z/Hwc0Sn9Gz8RmGRK6Ka4hVDl8q/2l110KaV233Kh5etP0csXS8MIMdVRfRu3sc5hp13DG7lCKzK
72a2GEpI8Wpl26G6I1/LMzz/98T+FqjTqxsdquk7Cj7m2vKGLW1BorpQH7WFGPdJQXJe1hfbfiZA
CcVdCtl4nAacFacmsiArZBfX7AQGL7isvHUwwYFEtcApyGW4p2Lt+t8nvU0CANA6BHOpOz1xOP8W
mAESbUriIjyuTUf3fJ9oDNCurVqhASMJCDaWI3lYX/QAoiAzt6akqbbZxo2ujW7mGGqc0KxqE2cs
h2T79v7pC8aUtHBfwNrTR19GnZVxE0eQ7ViIQhR6mpSaUQFA9sG+cmD2G8TnCgYsLa0q8De6F61a
CBevQGHNzrbZ3JAMneveYg/Jy1XxQHDRcvrMfWKe0jjcWbdKYlaGVPm5V1ILwYz7Yv5ewo3NUrxI
GJiywe9qPhuJSDZs7VehTuI0FxGIsgKzVjgbAgMBAAGjggFcMIIBWDASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBT3m6JO05fF9DQPQw6Bhc6RkzKv+TAfBgNVHSMEGDAWgBTOw0q5mVXyuNtg
v6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwHQYDVR0lBBYwFAYIKwYBBQUHAwQGCCsGAQUFBwMC
MHkGCCsGAQUFBwEBBG0wazAkBggrBgEFBQcwAYYYaHR0cDovL29jc3AuZGlnaWNlcnQuY29tMEMG
CCsGAQUFBzAChjdodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURS
b290RzIuY3J0MEUGA1UdHwQ+MDwwOqA4oDaGNGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdp
Q2VydEFzc3VyZWRJRFJvb3RHMi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUA
A4IBAQA+b8Uw53sDspdZgukU+qzLyyHkcjlxGGhHlP+zrmDLKm1wEFvCRS2pili3Hy67i8N4N5NU
vw5Rg6kv3lxb9S9Rktxk43k+tvm68pl7OxQE55ZjVY87P0lUPGwEqOOwLLyH02ZQcsfq5p5LrOH9
0JvmvZ1yy73HS+VpDAqOlytE0NSvTIRqFFkKQGQwfjvtql9YflujuNNvJztjBaHKYZsnNSg+J38o
jYq4TP3pSg3UdVH0PncVjPQyqxC9xef5Xae92Kbkzol3x7Nel3A1bwAkalrDMspvTHvey6LfiBks
FIqviTnoy7fgjaRAJgHS+RXx/cmuRd3rUAclSVVrYu8RMIIHAzCCBOugAwIBAgIQAzUotrsybJHx
HTjKOIVdIDANBgkqhkiG9w0BAQsFADBiMQswCQYDVQQGEwJVUzEXMBUGA1UEChMORGlnaUNlcnQs
IEluYy4xOjA4BgNVBAMTMURpZ2lDZXJ0IEFzc3VyZWQgRzIgU01JTUUgUlNBNDA5NiBTSEEzODQg
MjAyNCBDQTEwHhcNMjYwNzE4MDAwMDAwWhcNMjgwMTA0MjM1OTU5WjAeMRwwGgYDVQQDDBNkd213
MkBpbmZyYWRlYWQub3JnMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEA2pYux73kdbYX
sWF8f1u6DJP91qcqaZetsyfPkZk0B+MmXmAEv0kVes5n15V2mbDThOnpoPFly0UugQO9JYqLfrtD
tKD5yL58fgrDB9Dw+LQikgrHafl6YSCds5AvUu/8hw2J6noKrcOLJpKlKn9Fl/4IB9Q3JIdLx5aa
EtTqMalIPqHFOlgrJ7s+aua8xbB8YQ9ahqYBXWRJNv3P/2b1DYtdrz1oqZPE3CcB8Pc6Gf2a1Tcm
6TAgtEx7Cf1BFcrsrMz7TWHmGQITieNb2r9UYWSc2Gp+GtYFNJCgT0JJXKUBIauPMKBLteYrL8Fo
ff/uY44dC/mDWjdCP/5x0qelPQjlBvWdHL5zvBTOj06rJ0m3HNI/hnIcDh0Qu2j9reb9rLVcdym6
bWmBM4uDEB8Zv9Ph0KTBFSy1IosyakuD1j1Os30EzjGfbi0EUXIvnOcYbTBAbM5UAzrxEHMhBvoX
Pvnx+OyvjJmc9tWxTX6AcSz+m40esbT17URBeZS18afgieiikm5TynlUYP1LciR3hSgGVzvGXnKO
02VDFR5itGWdRKZ2W5wIShNfWfhSa0D0K5UdIDt5Qc7sjzwK1Yb1sY5Tu0uA5mhIS82q1ov83uxB
sFkriNnhGv/M1NCDVLBiOMsHu73qUM+yKmgKLwF9Hfn9WI25glbAMI4S5r3hYzcCAwEAAaOCAfcw
ggHzMB8GA1UdIwQYMBaAFPebok7Tl8X0NA9DDoGFzpGTMq/5MB0GA1UdDgQWBBRcYhqbcGzn1jrT
JOZaB8O7qllDpzAwBgNVHREEKTAngRNkd213MkBpbmZyYWRlYWQub3JngRBkYXZpZEB3b29kaG91
LnNlMBQGA1UdIAQNMAswCQYHZ4EMAQUBAjAOBgNVHQ8BAf8EBAMCBeAwHQYDVR0lBBYwFAYIKwYB
BQUHAwIGCCsGAQUFBwMEMIGpBgNVHR8EgaEwgZ4wTaBLoEmGR2h0dHA6Ly9jcmwzLmRpZ2ljZXJ0
LmNvbS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNBNDA5NlNIQTM4NDIwMjRDQTEuY3JsME2gS6BJ
hkdodHRwOi8vY3JsNC5kaWdpY2VydC5jb20vRGlnaUNlcnRBc3N1cmVkRzJTTUlNRVJTQTQwOTZT
SEEzODQyMDI0Q0ExLmNybDCBjQYIKwYBBQUHAQEEgYAwfjAkBggrBgEFBQcwAYYYaHR0cDovL29j
c3AuZGlnaWNlcnQuY29tMFYGCCsGAQUFBzAChkpodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20v
RGlnaUNlcnRBc3N1cmVkRzJTTUlNRVJTQTQwOTZTSEEzODQyMDI0Q0ExLmNydDANBgkqhkiG9w0B
AQsFAAOCAgEAocabrh1cPd5s3vY5rnlBVQSTc7zs2ZWs67dAIltR+05WELrYClVzzUhMs/LOJPlr
EUo45UDDomXq38DxFepaPd9+iNLjXfn33EX/IG44j04lU/oF/Rg9VeQILkYLbCZ/x9wOjNHZc4SN
ydY7Dhvf/sT5aBz88u7D5+azZJ7Qf1U57wYseCH1Mt0nDrtr5y19IJ8D9xJJ33RFL6vfpHZBBAQ8
+3RqkKNxLoV2aFvQhxdhjNLDqTv3LjUIdicwPraN7JkxEu7CV2Lka7eRqJgkWL7SK0YmBjGpRafs
+icP/ON5RCCKTTb6VlX8eTG2sJJfsFhvJNCCt6xexbWzWtIrfP7NvPBvwBB737AyEGBZkS5aNizT
McURJGTv9UKvBh1LF/+tNhYtLvPCN7oecGzhCHht9jcwSkygTo3Y6YlK3QgOu+ncmiBbfeuwlLZ1
LxbYvG6hgNqXv7u6YyADbYajAQJXJ2OQen39pm3Q/AQSyLYG+B8lDglWsM8tYXPlEdrYJcksGK6F
nqIX6Bumn43rBooLJdiZp4WmfWdL2pxe+LxRDjprmqu1WprixDxULSTOKJZoqTlugs6y3Bc+if+s
gHnBBtz9WQ6MtPHkh7zONDAFIKcBmv8OqPQCx0F3Wv3OEybwMpXx0OsKgK8wLldaX1pXcMuyDgTL
Sqs0AV0OHUgwggcDMIIE66ADAgECAhADNSi2uzJskfEdOMo4hV0gMA0GCSqGSIb3DQEBCwUAMGIx
CzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjE6MDgGA1UEAxMxRGlnaUNlcnQg
QXNzdXJlZCBHMiBTTUlNRSBSU0E0MDk2IFNIQTM4NCAyMDI0IENBMTAeFw0yNjA3MTgwMDAwMDBa
Fw0yODAxMDQyMzU5NTlaMB4xHDAaBgNVBAMME2R3bXcyQGluZnJhZGVhZC5vcmcwggIiMA0GCSqG
SIb3DQEBAQUAA4ICDwAwggIKAoICAQDali7HveR1thexYXx/W7oMk/3Wpyppl62zJ8+RmTQH4yZe
YAS/SRV6zmfXlXaZsNOE6emg8WXLRS6BA70liot+u0O0oPnIvnx+CsMH0PD4tCKSCsdp+XphIJ2z
kC9S7/yHDYnqegqtw4smkqUqf0WX/ggH1Dckh0vHlpoS1OoxqUg+ocU6WCsnuz5q5rzFsHxhD1qG
pgFdZEk2/c//ZvUNi12vPWipk8TcJwHw9zoZ/ZrVNybpMCC0THsJ/UEVyuyszPtNYeYZAhOJ41va
v1RhZJzYan4a1gU0kKBPQklcpQEhq48woEu15isvwWh9/+5jjh0L+YNaN0I//nHSp6U9COUG9Z0c
vnO8FM6PTqsnSbcc0j+GchwOHRC7aP2t5v2stVx3KbptaYEzi4MQHxm/0+HQpMEVLLUiizJqS4PW
PU6zfQTOMZ9uLQRRci+c5xhtMEBszlQDOvEQcyEG+hc++fH47K+MmZz21bFNfoBxLP6bjR6xtPXt
REF5lLXxp+CJ6KKSblPKeVRg/UtyJHeFKAZXO8Zeco7TZUMVHmK0ZZ1EpnZbnAhKE19Z+FJrQPQr
lR0gO3lBzuyPPArVhvWxjlO7S4DmaEhLzarWi/ze7EGwWSuI2eEa/8zU0INUsGI4ywe7vepQz7Iq
aAovAX0d+f1YjbmCVsAwjhLmveFjNwIDAQABo4IB9zCCAfMwHwYDVR0jBBgwFoAU95uiTtOXxfQ0
D0MOgYXOkZMyr/kwHQYDVR0OBBYEFFxiGptwbOfWOtMk5loHw7uqWUOnMDAGA1UdEQQpMCeBE2R3
bXcyQGluZnJhZGVhZC5vcmeBEGRhdmlkQHdvb2Rob3Uuc2UwFAYDVR0gBA0wCzAJBgdngQwBBQEC
MA4GA1UdDwEB/wQEAwIF4DAdBgNVHSUEFjAUBggrBgEFBQcDAgYIKwYBBQUHAwQwgakGA1UdHwSB
oTCBnjBNoEugSYZHaHR0cDovL2NybDMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZEcyU01J
TUVSU0E0MDk2U0hBMzg0MjAyNENBMS5jcmwwTaBLoEmGR2h0dHA6Ly9jcmw0LmRpZ2ljZXJ0LmNv
bS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNBNDA5NlNIQTM4NDIwMjRDQTEuY3JsMIGNBggrBgEF
BQcBAQSBgDB+MCQGCCsGAQUFBzABhhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20wVgYIKwYBBQUH
MAKGSmh0dHA6Ly9jYWNlcnRzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNB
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
j9CGH5NhYcXkRocqsNotCDMAAAAAAAA=


--=-eItipsYqu+QFjJYNUhXV--
