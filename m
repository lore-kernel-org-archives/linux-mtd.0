Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A594606A682
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 06:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bkapiuYa;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nE/XgvA+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xQ0c5CPCw7NTcqmrj1Ai68b0d0xUxTyc2Yp60A6TSkE=; b=bkapiuYaV7PmEf9pZXtdNfFsNW
	mz5Z3EuMgkOFh/qza0O/6Rn6wmDcj7+EGzSnFIIhZIHnlVKnkBf6ZrAP/ScZFaAYEAksNpjkGgNRR
	JZyglAmZTy4AOMC3q3LccHBDRuqlixLrwl75eA4uN936dQ3w+4H310nZnoRPq5XOerjPmqQd59Ovm
	rxDttd8KqSLbqJ+q74jAW8BSk8TLfYcLHii/Aft3VIhUyu9ZFsZMddj25EWpyrz7we+dKGnctBIac
	ulRUZfoRDLL57i7VMFsdK1n5kVPwpMTwJwT3MFDH052/K3pFmYBUjtjvECYcY54FZ6FQFT1R4qpCL
	a2hdFl+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQcK-00000003TBC-48Dz;
	Tue, 29 Dec 2026 06:23:28 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQcG-00000003TA5-3art
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 06:23:27 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=NAzzcqCD5cA/BoATuSDuarD3CMgHKFvWMAGVZDyqi7E=;
	b=nE/XgvA+sIYp0ZR+YFGFiEoR+Zf5W0X21GMgLZ/FlIU9PDzCP/nADVN3JmAmEUkHjMIXT6rXw
	y1f/Rao31obf27Qe+izhOZ1nkv8xHo2p8w+FeU72CIyUJ/IxwjZHu0nEoUMVtdx/4OZVLZrYanw
	kWjbE5pTFXfndhosVKMTn+8=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jz34K4kLLzcZxr;
	Tue, 29 Dec 2026 14:21:05 +0800 (CST)
Received: from dggpemr200007.china.huawei.com (unknown [7.185.36.77])
	by mail.maildlp.com (Postfix) with ESMTPS id B97C340561;
	Tue, 29 Dec 2026 14:23:13 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200007.china.huawei.com (7.185.36.77) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:23:13 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:23:12 +0800
Message-ID: <d4b0d7fb-f93a-422c-8620-a43635a8cd10@huawei.com>
Date: Tue, 29 Dec 2026 14:23:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: Ziheng Wei <zihengw03@163.com>
CC: Richard Weinberger <richard@nod.at>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261227144504.2042860-1-zihengw03@163.com>
 <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
 <20261229060825.2194665-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261229060825.2194665-1-zihengw03@163.com>
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_222325_461498_75983D0C 
X-CRM114-Status: GOOD (  14.73  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8yOSAxNDowOCwgWmloZW5nIFdlaSDlhpnpgZM6Cj4gT24gTW9uLCAyOCBE
ZWMgMjAyNiAxMjo0NzowOCArMDgwMCwgWmhpaGFvIENoZW5nIHdyb3RlOgo+PiBPbiAyMDI2LzEy
LzI3IDIyOjQ1LCBaaWhlbmcgV2VpIHdyb3RlOgo+Pj4gdm9sX2NkZXZfcmVhZCgpIHRyZWF0cyBv
bmx5ICpvZmZwID09IHZvbC0+dXNlZF9ieXRlcyBhcyBFT0YsIGFuZAo+Pj4gdm9sX2NkZXZfZGly
ZWN0X3dyaXRlKCkgZG9lcyBub3QgY2hlY2sgKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVzIGF0IGFs
bC4KPj4+IHZvbF9jZGV2X2xsc2VlaygpIHVzZXMgZml4ZWRfc2l6ZV9sbHNlZWsoKSwgYnV0IHBy
ZWFkNjQoKS9wd3JpdGU2NCgpCj4+PiBjYW4gcGFzcyAqb2ZmcCA+IHZvbC0+dXNlZF9ieXRlcy4g
VGhlIGZvbGxvd2luZyBjbGFtcCB0aGVuIHVuZGVyZmxvd3MKPj4+IGNvdW50IGJlY2F1c2UgY291
bnQgaXMgc2l6ZV90Ogo+Pj4KPj4+IAlpZiAoKm9mZnAgKyBjb3VudCA+IHZvbC0+dXNlZF9ieXRl
cykKPj4+IAkJY291bnQgPSB2b2wtPnVzZWRfYnl0ZXMgLSAqb2ZmcDsKPj4gSGkgWmloZW5nLAo+
PiBIb3cgZG9lcyB0aGUgdW5kZXJmbG93IGhhcHBlbiBpZiAnKm9mZnAgPj0gdm9sLT51c2VkX2J5
dGVzJyBoYXMgYmVlbgo+PiBjaGVja2VkIHBhc3M/Cj4gCj4gSGkgWmhpaGFvLAo+IAo+IFRoYW5r
IHlvdSBmb3IgcG9pbnRpbmcgdGhpcyBvdXQuIFlvdSBhcmUgcmlnaHQsIG9uY2UKPiAnKm9mZnAg
Pj0gdm9sLT51c2VkX2J5dGVzJyBpcyBjaGVja2VkLCB0aGUgc3VidHJhY3Rpb24gY2FuIG5vIGxv
bmdlcgo+IHVuZGVyZmxvdy4gSSBkaWQgbm90IHdvcmQgdGhhdCBzZW50ZW5jZSBjYXJlZnVsbHkg
aW4gdGhlIGNvbW1pdCBtZXNzYWdlLgo+IAo+IEkgaGFkIGNoYW5nZWQgJypvZmZwICsgY291bnQg
PiB2b2wtPnVzZWRfYnl0ZXMnIHRvCj4gJ2NvdW50ID4gdm9sLT51c2VkX2J5dGVzIC0gKm9mZnAn
IG1haW5seSB0byBhdm9pZCBwb3NzaWJsZSBhZGRpdGlvbgo+IG92ZXJmbG93LCB0aG91Z2ggbG9v
a2luZyBhZ2FpbiwgcndfdmVyaWZ5X2FyZWEoKSBhbHJlYWR5IGNoZWNrcwo+ICcobG9mZl90KShw
b3MgKyBjb3VudCkgPCAwJyBvbiB0aGUgVkZTIHBhdGgsIHNvIHRoYXQgY2hhbmdlIG1heSBub3QK
PiBldmVuIGJlIG5lY2Vzc2FyeS4KClllcywgeW91IGdvdCBpdC4KPiAKPiBJZiB5b3UgdGhpbmsg
a2VlcGluZyB0aGUgZGlmZiBtaW5pbWFsIGlzIGJldHRlciwgSSBjYW4gZHJvcCB0aG9zZSB0d28K
PiBsaW5lcyBhbmQgdXBkYXRlIHRoZSBjb21taXQgbWVzc2FnZSBpbiB2My4gUGxlYXNlIGxldCBt
ZSBrbm93IHdoYXQgeW91Cj4gdGhpbmsuCgpQbGVhc2Ugb25seSBtb2RpZnkgdGhlIHBhcnRzIHlv
dSBuZWVkLgo+IAo+IEJlc3QgcmVnYXJkcywKPiBaaWhlbmcKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24g
bWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtbXRkLwo=
