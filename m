Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5DB606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 16:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOi+WmHr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DdkvaIOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LVZuQmzjSx0KtlbjEtLRSZDAWZIJAwQwsNt3fwe3CKE=; b=KOi+WmHrenljKBWK1Ew3/y/bmw
	lUy3nS7U/n0RHVTUh8c3l0Y1S3HEWIr1EkOPNMKU0Raxr1VAcDFsicN/OIIR4SKvjZEi1gYUYtS0m
	lyHrxrvE7OyiflSV0LtGSUJFCDlErImAR5lh6M4PxSu3h0Q/snhY/fD0F4XSQHxdUOHBQrnuQZE8f
	qmc3omhgBbpLDw6hMfm1oLfXvIj+FrC26bscKKEjt+gcbybXX33F9ePjfmELEU/WEzxAwaJBWEpI5
	zC2cBVhbDnhRRnZs3MnGfo40C2sTht7Q3QCl8PJZNlS8z3RVFmRRL7fhvK1Alg5JGSz0imFNqDvlX
	qzkzcKAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWEn-00000000wkP-3SQz;
	Fri, 04 Dec 2026 16:34:21 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWEk-00000000whq-39I0
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 16:34:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402059; x=1827938059;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=6xOuA9tIYJUWCKWfpi+bwotSzS4dEJ5j5PH+raY1Ok0=;
  b=DdkvaIOLNm7xPrRxCtICJMDrYnIisPCh3g/p3fR5y4BsynrJqcCxX27V
   RQtse4Y4gFGlrCT5U/S2MYlnyW/wC5Ie73dqxKBROpuNdIgMrsyrxKl1K
   0O+2brbOwN/kQRN8w/hojcTRmuKBCLL5fH0FEdf95BcvaabpmvbC661W5
   NA5dUZPYS8naCNxLw/ONLJZeLZOnsaMZixVuDqRqjeOrSnUlPc6O1sg5O
   xBnSFH7OAfP0eBeMhLZZWVS2HWKuvWdfIVWmPgZ12u5yHnhIMHt6os+en
   uNYoNR5Nl/nE9+DAhzflyOOXP2QtYPAvF0OmBZUgJz8ZQ4Fkc33dbAVHU
   A==;
X-CSE-ConnectionGUID: Nbv8aPpFRT62NLPcHEcA6g==
X-CSE-MsgGUID: PsRLIa9nQ9ep/CWoBFOuYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5288020"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5288020"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:34:17 -0800
X-CSE-ConnectionGUID: ocijYoVoTFGNo3Aw2Xa5VA==
X-CSE-MsgGUID: UpWjN70JQWCh0m0j91lKvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14141573"
Received: from aborzesz-mobl3.igk.intel.com ([10.237.140.18])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:34:15 -0800
Message-ID: <27ffcd1b95e5043e8e9ff2110c89d504af1b0990.camel@linux.intel.com>
Subject: Re: [REGRESSION] mtd: spi-nor: driver probe fails with -EINVAL on
 intel-spi v7.4-rc1
From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: pratyush@kernel.org, mwalle@kernel.org, richard@nod.at, vigneshr@ti.com,
 	takahiro.kuwano@infineon.com, linux-mtd@lists.infradead.org, 
	mika.westerberg@linux.intel.com
Date: Fri, 04 Dec 2026 17:34:12 +0100
In-Reply-To: <87pkvhgv2g.fsf@bootlin.com>
References: <111cfeb5ffc603883b6573c62e49675bc3924b0a.camel@linux.intel.com>
	 <87pkvhgv2g.fsf@bootlin.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083418_845239_21165960 
X-CRM114-Status: GOOD (  14.32  )
X-Spam-Score: -4.3 (----)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlxdcOobCwKClRoaXMgcGF0Y2ggZml4ZXMgaXNzdWUgb24gbXkgZW5kLiBUaGFua3MuCgpP
biBGcmksIDIwMjYtMTItMDQgYXQgMTI6MTAgKzAxMDAsIE1pcXVlbCBSYXluYWwgd3JvdGU6Cj4g
SGkgQWxhbiwKPiAKPiBUaGFua3MgZm9yIHRoZSByZXBvcnQsIHNvcnJ5IGZvciB0aGUgYnJlYWth
Z2UuCj4gCj4gPiBTaW5jZSB2Ny40LXJjMSwgc3BpLW5vciBmYWlscyB0byBwcm9iZSBvbiBzb21l
IG9mIG91ciBjbGllbnQKPiA+IHBsYXRmb3Jtcwo+ID4gZHVyaW5nIGludGVybmFsIHRlc3Rpbmcs
IHdpdGggdGhlIE1URCBkZXZpY2UgKC9kZXYvbXRkKSBtaXNzaW5nIGFzCj4gPiBhCj4gPiByZXN1
bHQuIEtlcm5lbCB2Ny4zIHdvcmtzIGZpbmUgb24gdGhlIHNhbWUgbWFjaGluZS4KPiA+IFRoZSBm
bGFzaCBpcyBhIFdpbmJvbmQgdzI1cTUxMm53cSBiZWhpbmQgdGhlIEludGVsIFNQSSBjb250cm9s
bGVyLgo+ID4gCj4gPiBEbWVzZyBsb2c6Cj4gPiA9PT09PQo+ID4gY2FsbGluZ8KgIHNwaV9ub3Jf
bW9kdWxlX2luaXQrMHgwLzB4ZmYwIFtzcGlfbm9yXSBAIDc2Nwo+ID4gc3BpLW5vciBzcGkzLjA6
IHN1cHBseSB2Y2Mgbm90IGZvdW5kLCB1c2luZyBkdW1teSByZWd1bGF0b3IKPiA+IHNwaS1ub3Ig
c3BpMy4wOiB1c2luZyBsb29rdXAgdGFibGVzIGZvciBHUElPIGxvb2t1cAo+ID4gc3BpLW5vciBz
cGkzLjA6IE5vIEdQSU8gY29uc3VtZXIgcmVzZXQgZm91bmQKPiA+IHNwaS1ub3Igc3BpMy4wOiBl
cnJvciAtRUlOVkFMOiBGYWlsZWQgdG8gcmVnaXN0ZXIgT1RQIE5WTUVNwqBkZXZpY2UKPiAKPiBJ
IGJlbGlldmUgd2Ugc2hvdWxkIHN0aWNrIHRvIHRoZSAtRU9QTk9UU1VQUCBlcnJvciBjb2RlLCB3
aGljaCBtYWtlcwo+IHRoZQo+IGZpeCBhIHRyaXZpYWwgb25lbGluZXIuIENhbiB5b3UgcGxlYXNl
IHRlc3QgdGhlIGZvbGxvd2luZyBwYXRjaCBhbmQKPiB0ZWxsCj4gbWUgaWYgdGhhdCBmaXhlcyB5
b3VyIGlzc3VlPwo+IAo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LW10ZC8yMDI2MTIw
NC13aW5ib25kLXVwc3RyZWFtaW5nLWZpeC1zcjItZWludmFsLXYxLTEtYWIxMzZiZmIyMTI5QGJv
b3RsaW4uY29tL1QvI3UKPiAKPiBUaGFua3MsCj4gTWlxdcOobAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9u
IG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LW10ZC8K
