Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FB5606A31C
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 07:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2FCSuOn4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZCWiRV8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4oS5ewzLqDiGT3QuugEjLQv/UUJao1Ifgj4mOB7pUP8=; b=2FCSuOn4GEFq6cTlW7cvrLP2e8
	QIQdS4+JNmZ5ZaZ3fQylSmx7GUBIkLBC+wgeSFcY3vjkHoJousfCgo2j8aiJbxT6kvMsnk/wmm2KJ
	VlhP0Z2V3/kGqlgQ87C/n/9NtTjBKpnE/DamwXKmxBb6UkLI/1xr6GryUzsztutA7qvhxg3WNyylk
	SNH4RomIrCOey+Db0mB5dEPFJ/g5xwJqFmU1kITz/F2J+23V1JG97QDwPMCI1+RV2DKAQ3l2W+JnT
	q2Naj9ls2OY+EIsuYWgY93dWU1K+JllF9kSOxV9554yC15pR0AeKW6TnLA92xEKvIZNkIaDhLiy9t
	fR/X4flA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZmG-00000001gKz-22Lf;
	Sun, 29 Nov 2026 07:56:52 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZmB-00000001gKZ-2YrT
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 07:56:49 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-4b190cdc9feso5567042b6e.0
        for <linux-mtd@lists.infradead.org>; Sat, 28 Nov 2026 23:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795939005; x=1796543805; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
        b=aZCWiRV83c91TBFI17ms3v76ocv7NU0gAkUA7ec7qzUIrMBEb8VLnZZumE/qbEBb3A
         /CY75RW/Cxjis9XOtgL2ozGECG3sOjPPFfOT8rH68RPbGvMVGEzcp4WaZpCXHVIBaAST
         RbTC+kybesSxN0awMyLCZlQ8gSL1lbaVbMsRww1FCXQtNwRzBQVLgv4I7QU4sSJpmyd/
         Yhq66vaZ7wmeR14JCP6CzREBQU0jJt0WR0SLdkY3mKpyZsVIvGJz0980h1w7wgHz2iVL
         Jo7zhVMG8rmAfZgdX1ry0vEE0b8j3mKXBd/6TMHQlaIzuqy7dBrev+b109xnWkwxe7G1
         ldpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795939005; x=1796543805;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P33nXzLvYl/JbUApLqpEWe7r/+xUXf9Ci1GYZl5yaYs=;
        b=tXelIwIbTr8V72iqNjGKcFFCk1rUcRdENi2loiogkUTbtUsuVG+9h2F1dFNdPng68V
         gfAzcFOo5r/KH+xooJoq0tkyeGh53+K77d4S8KoOmPaWTzGNhwuMJzlp1m+inh1C+khK
         kWOYITb4mzhkXssjvJVwfi/YC0tfUHCQ5uAk3C7tNTU/sxBTrzBvB+wbA9nHOPhKx9vj
         DdtPVASDP17CKb0o1SG2Mjyap++UIYEvdPWSPd/Zwb7eSGJibOsp3chJB/wGsD+qM4/C
         TbuuOiRJZerfQzbYhnV397vy/8WMMWwga0PMo0N4lnDlRMjIf0jCVgrnle1D75v92681
         7UjQ==
X-Gm-Message-State: APuU4Z9tuFJWKYh8bDJiyOnFzVj12SiRNVmcuV6Vw5q9FTbF50Po4kCe
	lPDjs3RoXGj6g74Z3WSmWBD9qr7H59x2EihPRpzlU+CT4Ks/MTC03FQ5
X-Gm-Gg: AZFdTZewDccvZQvSt7CWI4h5pCcY02+zTHLK/AufYTYDmhEYfKpFEH6EkAFcPmSLXx4
	mJhZsFimeATQfGOvPJ3HyZlHWc6a+wjM2zc6bfnm9n+Zthpgu2b0DSXRnzzq87bHImBptfnQNg+
	4HLyfMmwo9GcVm9kINnUa9s9BmxcFMjeOj5Xcfwl38zqMM0tyT9ITeKgpe7oB2X1c8SUfwwOdkN
	0MTM614vbBLRRGbRumuA9+YC0+uEWTpFzwd3DKG6BWc1Dd2Q70q44+99nqjfWpR1jPtaaCDAlc7
	oRPkLTxxHCxvlHev4KFkWH0BdKQa3H4PmQA1LDYYyOHNhWOm7r9s4u3l9edDz6JjYn/+UTeZzjT
	BnEduxogHco8YMx+2P4E6pauefkPFlay73seOnFqcySE4FdTYi/1wkaINRifw2/+c41rpv8vJV7
	MKjV9lOQdmDytjlmuFVD8Qib5BNlPzsUhSHu/8dM0b762XNwvhOBM3VmPCJVYwSU3P7vMTez6Kj
	AnW4T7EoXgjepCVMUy7PguB2X71BzaKNPrvcDKE/iSKE3PMYnVGB7GCP0qU6zRu0XUf0ZZcOR7A
	UrFhV4/wJM9rPAsZe9QredJvLpkx0l8nJEgmTb7WpdA2pHynCgatDxMDq9Q0a3VBjnLWF0hFMyI
	1ebpAHMEC2ao3RLIsaE0TLvsr0ujVxmaA2GtwjTag+hHH5K/NjdX6RBzIiUfn3up19J6Sl/dTRF
	UyPUOxnw1/azM5Kk60pkgIUwl2TIqDXNna79wyanetW7wReRILMMKZqw==
X-Received: by 2002:a05:6808:4f0f:b0:567:c773:39ab with SMTP id 5614622812f47-57a0aa2ee51mr38536625b6e.39.1795939005534;
        Sat, 28 Nov 2026 23:56:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a35055486sm21105639b6e.12.2026.11.28.23.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:56:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 29 Nov 2026 00:56:38 -0700
Subject: [PATCH v2] mtd: rawnand: tegra: drain the IRQ before disabling the
 clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OSw7CMAwFr4KyxpCkUD4r7oG6cBPTGtEUklCKU
 O9OAmKP5M34WeP3EoE8UxD72Ut4Gjhw7xLo+UyYFl1DwDax0FKXSskNhHvdcYRIjUdw6CywvyV
 Eb/uHg0FBKU/lalfIot4akTxXTycePz+O1ZeT5EwmZnG+qDEQ1B6dafOqi3aZzUtHY8x5yyH2/
 vkpOajs+fXZ/tEnjQJt1huJdoVam0PTIV8Wpu9ENU3TG9+pB/4EAQAA
X-Change-ID: 20261107-submit-tegra-nand-irq-teardown-v1-60f649303b8c
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_235647_664027_D0FBE52A 
X-CRM114-Status: GOOD (  15.25  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gdW5iaW5kIG9yIGEgbGF0ZSBwcm9iZSBmYWlsdXJlLCB0aGUgTkFORCBjbG9jayBpcyBkaXNh
YmxlZCBiZWZvcmUKZGV2cmVzIHJlbGVhc2VzIHRoZSBJUlEuIFRoZSBoYW5kbGVyIHNpZ25hbHMg
Y29tbWFuZCBhbmQgRE1BIGNvbXBsZXRpb24KYmVmb3JlIGl0cyBmaW5hbCB3cml0ZSB0byB0aGUg
aW50ZXJydXB0LXN0YXR1cyByZWdpc3Rlciwgc28gaXQgY2FuIHN0aWxsCmFjY2VzcyB0aGUgY29u
dHJvbGxlciBhZnRlciB0aGUgY2xvY2sgaGFzIHN0b3BwZWQuCgpSZWdpc3RlciB0aGUgcnVudGlt
ZSBQTSBjbGVhbnVwIGJlZm9yZSByZXF1ZXN0aW5nIHRoZSBJUlEuIERldnJlcyB0aGVuCmZyZWVz
IHRoZSBleGNsdXNpdmUgSVJRIGFuZCB3YWl0cyBmb3IgYW55IHJ1bm5pbmcgaGFuZGxlciBiZWZv
cmUgZHJvcHBpbmcKdGhlIFBNIHJlZmVyZW5jZSwgb24gYm90aCByZW1vdmFsIGFuZCBwcm9iZSBm
YWlsdXJlLgoKRml4ZXM6IGQ3ZDlmOGVjNzdmZSAoIm10ZDogcmF3bmFuZDogYWRkIE5WSURJQSBU
ZWdyYSBOQU5EIEZsYXNoIGNvbnRyb2xsZXIgZHJpdmVyIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5l
bC5vcmcKU2lnbmVkLW9mZi1ieTogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFp
bC5jb20+Ci0tLQpDaGFuZ2VzIGluIHYyOgotIE1hbmFnZSBydW50aW1lIFBNIHRlYXJkb3duIHdp
dGggZGV2cmVzIHNvIHRoZSBJUlEgaXMgZHJhaW5lZCBmaXJzdAogIHdpdGhvdXQgYW4gZXhwbGlj
aXQgZGV2bV9mcmVlX2lycSgpLCBhcyBzdWdnZXN0ZWQgYnkgTWlxdcOobC4KLSBMaW5rIHRvIHYx
OiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjExMDgtc3VibWl0LXRlZ3JhLW5hbmQtaXJx
LXRlYXJkb3duLXYxLXYxLTEtMmM1NzBhZDRhMjJjQGdtYWlsLmNvbQotLS0KIGRyaXZlcnMvbXRk
L25hbmQvcmF3L3RlZ3JhX25hbmQuYyB8IDQzICsrKysrKysrKysrKysrKysrKystLS0tLS0tLS0t
LS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIxIGluc2VydGlvbnMoKyksIDIyIGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L3RlZ3JhX25hbmQuYyBiL2Ry
aXZlcnMvbXRkL25hbmQvcmF3L3RlZ3JhX25hbmQuYwppbmRleCAxOTliM2E4ZTU1MmEuLjRmOWM0
YWE3NWVkMiAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvdGVncmFfbmFuZC5jCisr
KyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L3RlZ3JhX25hbmQuYwpAQCAtMTE0Myw2ICsxMTQzLDE1
IEBAIHN0YXRpYyBpbnQgdGVncmFfbmFuZF9jaGlwc19pbml0KHN0cnVjdCBkZXZpY2UgKmRldiwK
IAlyZXR1cm4gMDsKIH0KIAorc3RhdGljIHZvaWQgdGVncmFfbmFuZF9kaXNhYmxlX3BtKHZvaWQg
KmRhdGEpCit7CisJc3RydWN0IGRldmljZSAqZGV2ID0gZGF0YTsKKworCXBtX3J1bnRpbWVfcHV0
X3N5bmNfc3VzcGVuZChkZXYpOworCWlmIChwbV9ydW50aW1lX2ZvcmNlX3N1c3BlbmQoZGV2KSkK
KwkJcG1fcnVudGltZV9kaXNhYmxlKGRldik7Cit9CisKIHN0YXRpYyBpbnQgdGVncmFfbmFuZF9w
cm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQogewogCXN0cnVjdCByZXNldF9jb250
cm9sICpyc3Q7CkBAIC0xMTgwLDEzICsxMTg5LDE5IEBAIHN0YXRpYyBpbnQgdGVncmFfbmFuZF9w
cm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQogCSAqLwogCXBtX3J1bnRpbWVfZW5h
YmxlKCZwZGV2LT5kZXYpOwogCWVyciA9IHBtX3J1bnRpbWVfcmVzdW1lX2FuZF9nZXQoJnBkZXYt
PmRldik7CisJaWYgKGVycikgeworCQlwbV9ydW50aW1lX2Rpc2FibGUoJnBkZXYtPmRldik7CisJ
CXJldHVybiBlcnI7CisJfQorCisJZXJyID0gZGV2bV9hZGRfYWN0aW9uX29yX3Jlc2V0KCZwZGV2
LT5kZXYsIHRlZ3JhX25hbmRfZGlzYWJsZV9wbSwgJnBkZXYtPmRldik7CiAJaWYgKGVycikKLQkJ
Z290byBlcnJfZGlzX3BtOworCQlyZXR1cm4gZXJyOwogCiAJZXJyID0gcmVzZXRfY29udHJvbF9y
ZXNldChyc3QpOwogCWlmIChlcnIpIHsKIAkJZGV2X2VycihjdHJsLT5kZXYsICJGYWlsZWQgdG8g
cmVzZXQgSFc6ICVkXG4iLCBlcnIpOwotCQlnb3RvIGVycl9wdXRfcG07CisJCXJldHVybiBlcnI7
CiAJfQogCiAJd3JpdGVsX3JlbGF4ZWQoSFdTVEFUVVNfQ01EX0RFRkFVTFQsIGN0cmwtPnJlZ3Mg
KyBIV1NUQVRVU19DTUQpOwpAQCAtMTE5NywzMSArMTIxMiwxOCBAQCBzdGF0aWMgaW50IHRlZ3Jh
X25hbmRfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIAlpbml0X2NvbXBsZXRp
b24oJmN0cmwtPmRtYV9jb21wbGV0ZSk7CiAKIAljdHJsLT5pcnEgPSBwbGF0Zm9ybV9nZXRfaXJx
KHBkZXYsIDApOwotCWlmIChjdHJsLT5pcnEgPCAwKSB7Ci0JCWVyciA9IGN0cmwtPmlycTsKLQkJ
Z290byBlcnJfcHV0X3BtOwotCX0KKwlpZiAoY3RybC0+aXJxIDwgMCkKKwkJcmV0dXJuIGN0cmwt
PmlycTsKIAllcnIgPSBkZXZtX3JlcXVlc3RfaXJxKCZwZGV2LT5kZXYsIGN0cmwtPmlycSwgdGVn
cmFfbmFuZF9pcnEsIDAsCiAJCQkgICAgICAgZGV2X25hbWUoJnBkZXYtPmRldiksIGN0cmwpOwog
CWlmIChlcnIpIHsKIAkJZGV2X2VycihjdHJsLT5kZXYsICJGYWlsZWQgdG8gZ2V0IElSUTogJWRc
biIsIGVycik7Ci0JCWdvdG8gZXJyX3B1dF9wbTsKKwkJcmV0dXJuIGVycjsKIAl9CiAKIAl3cml0
ZWxfcmVsYXhlZChETUFfTVNUX0NUUkxfSVNfRE9ORSwgY3RybC0+cmVncyArIERNQV9NU1RfQ1RS
TCk7CiAKLQllcnIgPSB0ZWdyYV9uYW5kX2NoaXBzX2luaXQoY3RybC0+ZGV2LCBjdHJsKTsKLQlp
ZiAoZXJyKQotCQlnb3RvIGVycl9wdXRfcG07Ci0KLQlyZXR1cm4gMDsKLQotZXJyX3B1dF9wbToK
LQlwbV9ydW50aW1lX3B1dF9zeW5jX3N1c3BlbmQoY3RybC0+ZGV2KTsKLQlwbV9ydW50aW1lX2Zv
cmNlX3N1c3BlbmQoY3RybC0+ZGV2KTsKLWVycl9kaXNfcG06Ci0JcG1fcnVudGltZV9kaXNhYmxl
KCZwZGV2LT5kZXYpOwotCXJldHVybiBlcnI7CisJcmV0dXJuIHRlZ3JhX25hbmRfY2hpcHNfaW5p
dChjdHJsLT5kZXYsIGN0cmwpOwogfQogCiBzdGF0aWMgdm9pZCB0ZWdyYV9uYW5kX3JlbW92ZShz
dHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQpAQCAtMTIzMyw5ICsxMjM1LDYgQEAgc3RhdGlj
IHZvaWQgdGVncmFfbmFuZF9yZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIAlX
QVJOX09OKG10ZF9kZXZpY2VfdW5yZWdpc3RlcihtdGQpKTsKIAogCW5hbmRfY2xlYW51cChjaGlw
KTsKLQotCXBtX3J1bnRpbWVfcHV0X3N5bmNfc3VzcGVuZChjdHJsLT5kZXYpOwotCXBtX3J1bnRp
bWVfZm9yY2Vfc3VzcGVuZChjdHJsLT5kZXYpOwogfQogCiBzdGF0aWMgaW50IF9fbWF5YmVfdW51
c2VkIHRlZ3JhX25hbmRfcnVudGltZV9yZXN1bWUoc3RydWN0IGRldmljZSAqZGV2KQoKLS0tCmJh
c2UtY29tbWl0OiBlYzFlODQ0Yjk0ODYzMDJhNDg4YWJjMDNlYTkxOGRiNjA3MDk3NjZlCmJhc2Ut
dHJlZTogZ2l0Oi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L210ZC9s
aW51eC5naXQgbmFuZC9uZXh0CmNoYW5nZS1pZDogMjAyNjExMDctc3VibWl0LXRlZ3JhLW5hbmQt
aXJxLXRlYXJkb3duLXYxLTYwZjY0OTMwM2I4YwoKQmVzdCByZWdhcmRzLAotLSAgCkphbWVzIEhp
bGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPgoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
