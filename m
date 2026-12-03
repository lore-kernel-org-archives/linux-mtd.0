Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B06D606A32C
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 13:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3WqoSuNx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bsx+HO3V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SsRYhU8tCqKRijngUUIt/VXkJinqVOPWO7QZWShK+Qs=; b=3WqoSuNxOEkOEyiX9oo3ZweiiC
	v65xEzFZBsmucU8T7BDhhVZEavnx7nMKNcu6NSYq2ofg5Pywo5QQ68Zh+BI2QqY9LZ3YzEWnwpexD
	WlRE905MSmc22+UoaPaxkwPQXrqzEnmNmh1vBmusLB3YAoKt2cRy6HmhzM4/M1dV48UQ//DufnLi/
	krQ87Sol6xqE/aHtuyleM9X2OglT+cH1cb4KFt9Vp/ZAhkRTR4MfyrZhkpypDJ1/QYK/2QpKNcAXl
	wdQ2LwJkFVjBOE+QjP2midjkvBIR1vU55TUVH3pctuB8ugxvo5fLKDy35zDz13Kwzw1j3SzlAb1OC
	P6frDUKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6ee-0000000EhKh-1IjA;
	Thu, 03 Dec 2026 13:15:20 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6eZ-0000000EhJ3-1ojz
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 13:15:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796303716; x=1827839716;
  h=message-id:subject:from:to:cc:date:
   content-transfer-encoding:mime-version;
  bh=EU50apwaTMxumN/2zoAqWPL5ECHNogCmMBDK2QYcUsc=;
  b=Bsx+HO3Vv96826bub0wmy312M/a8DkweGvH2Wa09WpGrwH6C+pXf/dTz
   NuIPTWbsfYQNyxZkpXlHXZrQ/yg4F3jHAkXX8NeSJe/+rqm3JUeBzAJYi
   g9u0Vrv8WJEDc3gkfTAHJlK2NHo/NT9mGtDOVQ5WW+2O3Y8QHbv2lvxOc
   yPJa4QAT4YA0tNDTukAuXpH6lY9zqnNDbPIAucpg4yOXRLm7W35mtFq56
   ysONawPA4hrbKhCpqAaf8M+ODUWfrYjMNIzS0LoHWMdvJ/vY0+fQ52IQK
   zA+xCi+vXjcmryJ8vQgHv1/ORwlgVYuP4YeNpE85bGjrk4NPJJrqDnPZ9
   w==;
X-CSE-ConnectionGUID: sAudkhvkS+6pAZxHTGiV7w==
X-CSE-MsgGUID: ek0oaZbVSwqmTIH18Eif0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5169371"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5169371"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:15:15 -0800
X-CSE-ConnectionGUID: fFyHVJZbR8qPyAgzz4kB7Q==
X-CSE-MsgGUID: OFj12kR+T8qD07Fbkg62gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14007638"
Received: from aborzesz-mobl3.igk.intel.com ([10.237.140.18])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:15:13 -0800
Message-ID: <111cfeb5ffc603883b6573c62e49675bc3924b0a.camel@linux.intel.com>
Subject: [REGRESSION] mtd: spi-nor: driver probe fails with -EINVAL on
 intel-spi v7.4-rc1
From: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
To: pratyush@kernel.org, mwalle@kernel.org, miquel.raynal@bootlin.com, 
	richard@nod.at, vigneshr@ti.com
Cc: takahiro.kuwano@infineon.com, linux-mtd@lists.infradead.org, 
	mika.westerberg@linux.intel.com
Date: Thu, 03 Dec 2026 14:15:10 +0100
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_051515_486865_48796EB0 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpTaW5jZSB2Ny40LXJjMSwgc3BpLW5vciBmYWlscyB0byBwcm9iZSBvbiBzb21lIG9mIG91
ciBjbGllbnQgcGxhdGZvcm1zCmR1cmluZyBpbnRlcm5hbCB0ZXN0aW5nLCB3aXRoIHRoZSBNVEQg
ZGV2aWNlICgvZGV2L210ZCkgbWlzc2luZyBhcyBhCnJlc3VsdC4gS2VybmVsIHY3LjMgd29ya3Mg
ZmluZSBvbiB0aGUgc2FtZSBtYWNoaW5lLgpUaGUgZmxhc2ggaXMgYSBXaW5ib25kIHcyNXE1MTJu
d3EgYmVoaW5kIHRoZSBJbnRlbCBTUEkgY29udHJvbGxlci4KCkRtZXNnIGxvZzoKPT09PT0KY2Fs
bGluZyAgc3BpX25vcl9tb2R1bGVfaW5pdCsweDAvMHhmZjAgW3NwaV9ub3JdIEAgNzY3CnNwaS1u
b3Igc3BpMy4wOiBzdXBwbHkgdmNjIG5vdCBmb3VuZCwgdXNpbmcgZHVtbXkgcmVndWxhdG9yCnNw
aS1ub3Igc3BpMy4wOiB1c2luZyBsb29rdXAgdGFibGVzIGZvciBHUElPIGxvb2t1cApzcGktbm9y
IHNwaTMuMDogTm8gR1BJTyBjb25zdW1lciByZXNldCBmb3VuZApzcGktbm9yIHNwaTMuMDogZXJy
b3IgLUVJTlZBTDogRmFpbGVkIHRvIHJlZ2lzdGVyIE9UUCBOVk1FTcKgZGV2aWNlCnNwaS1ub3Ig
c3BpMy4wOiBwcm9iZSB3aXRoIGRyaXZlciBzcGktbm9yIGZhaWxlZCB3aXRoIGVycm9yIC0yMgpw
cm9iZSBvZiBzcGkzLjAgd2l0aCBkcml2ZXIgc3BpLW5vciByZXR1cm5lZCAyMiBhZnRlciAyMjc1
IHVzZWNzCmluaXRjYWxsIHNwaV9ub3JfbW9kdWxlX2luaXQrMHgwLzB4ZmYwIFtzcGlfbm9yXSBy
ZXR1cm5lZCAwIGFmdGVyIDIyOTEgdXNlY3MKPT09PT0KCldlIG5hcnJvd2VkIGRvd24gdGhlIGlz
c3VlIHRvIGZvbGxvd2luZyBjb21taXQ6CjYzNDg5MDAyZDM5NyAoIm10ZDogc3BpLW5vcjogUmVm
YWN0b3IgUmVhZCBTdGF0dXMvV3JpdGUgU3RhdHVzCnN1cHBvcnQiKQoKRHJpdmVyIGZhaWxzIHBy
b2JlIHdoaWxlIGFkZGluZyBNVEQgZGV2aWNlIGluIG10ZF9vdHBfbnZtZW1fYWRkKCksCmFmdGVy
IGNhbGxpbmcgbXRkX290cF9zaXplKCkgaW4gdGhlICd1c2VyJyBicmFuY2guIFRoaXMgY2FsbCBu
b3cKcmV0dXJucyAtRUlOVkFMIGluc3RlYWQgb2YgLUVPUE5PVFNVUFAsIHdoaWNoIGlzIG5vdCBp
Z25vcmVkIGluIHRoZQonZXJyOicgYmxvY2suCkdvaW5nIGZ1cnRoZXIsIHRoZSBzcGlfbm9yX3Jl
YWRfc3IyKCkgY2FsbCBpbgpzcGlfbm9yX290cF9pc19sb2NrZWRfc3IyKCkgaXMgdGhlIG9uZSBy
ZXR1cm5pbmcgLUVJTlZBTC4KCkNhbGwgc3RhY2sgbG9va3MgbGlrZSB0aGlzOiBtdGRfb3RwX3Np
emUoKS0+bXRkX2dldF91c2VyX3Byb3RfaW5mbygpLQo+c3BpX25vcl9tdGRfb3RwX2luZm8oKS0+
c3BpX25vcl9vdHBfaXNfbG9ja2VkX3NyMigpLQo+c3BpX25vcl9yZWFkX3NyMigpID0gLUVJTlZB
TAoKTExNLWFzc2lzdGVkIGRpZmYgYmVsb3cgcmVzdG9yZXMgdjcuMyBiZWhhdmlvci4gSSB0ZXN0
ZWQgaXQgb24gYWZmZWN0ZWQKbWFjaGluZSAtIHByb2JlIHN1Y2NlZWRzIGFuZCBNVEQgZGV2aWNl
IGlzIGFnYWluIHByZXNlbnQgaW4gc3lzZnMuCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvc3Bp
LW5vci9vdHAuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivb3RwLmMKaW5kZXggYmI5YTgwMWIzY2Vi
Li5iODdlNDI0NjQyYTMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3Ivb3RwLmMKKysr
IGIvZHJpdmVycy9tdGQvc3BpLW5vci9vdHAuYwpAQCAtMTc4LDYgKzE3OCw5IEBAIGludCBzcGlf
bm9yX290cF9sb2NrX3NyMihzdHJ1Y3Qgc3BpX25vciAqbm9yLCB1bnNpZ25lZCBpbnQgcmVnaW9u
KQogCWludCByZXQsIGxvY2tfYml0OwogCXU4IHNyWzJdOwogCisJaWYgKCFub3ItPnBhcmFtcy0+
b3Bjb2Rlcy5yZWFkX3NyMikKKyAgICAgICAgICAgICAgICByZXR1cm4gLUVPUE5PVFNVUFA7CisK
IAlsb2NrX2JpdCA9IHNwaV9ub3Jfb3RwX2xvY2tfYml0X2NyKHJlZ2lvbik7CiAJaWYgKGxvY2tf
Yml0IDwgMCkKIAkJcmV0dXJuIGxvY2tfYml0OwpAQCAtMjEwLDYgKzIxMyw5IEBAIGludCBzcGlf
bm9yX290cF9pc19sb2NrZWRfc3IyKHN0cnVjdCBzcGlfbm9yICpub3IsIHVuc2lnbmVkIGludCBy
ZWdpb24pCiAJaW50IHJldCwgbG9ja19iaXQ7CiAJdTggc3IyOwogCisJaWYgKCFub3ItPnBhcmFt
cy0+b3Bjb2Rlcy5yZWFkX3NyMikKKyAgICAgICAgICAgICAgICByZXR1cm4gLUVPUE5PVFNVUFA7
CisKIAlsb2NrX2JpdCA9IHNwaV9ub3Jfb3RwX2xvY2tfYml0X2NyKHJlZ2lvbik7CiAJaWYgKGxv
Y2tfYml0IDwgMCkKIAkJcmV0dXJuIGxvY2tfYml0OwoKCkkgY2FuIHNlbmQgdGhpcyBhcyBhIHBh
dGNoIGlmIHlvdSBwcmVmZXIuCgpUaGFua3MsCkFsYW4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
