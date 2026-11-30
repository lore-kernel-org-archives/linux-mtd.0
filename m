Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFE8606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 01:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U2caGn4o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=f+oKLKBd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NzYMx/cymdynVuCC4QFGNLHM54hmkiAl6Vtt9fxw3m4=; b=U2caGn4onOXCCMDxmNZM1XbRpt
	l6tphBi3QTYlfxkE9CGQZV628A1SWOqvY2tYOS6ISGWmEFP5CuPwQD8Xrugf0DAKqZna3VLpL6V4B
	yvmp+0ckOdUDcljRf2FaKaCsX7JvL5eSBjRk65Wnz0TWanzyFUy9q/Yx1bfs+yVzCeX1M/o/0qN8U
	txyv+wOq69mZ1hfgHzxDUFvtLMKbfvdtpd6+2Nu4rDkH3JsIASm6PtgaJ/dQDQi4TrYpNhOhmNO4p
	DRCZnOH7w3TMw53CjYKcYl1oPnyYbdz9UXcSEEangEWg8s2q/f/1k7dU1P1GPyBn6aeONBzoeUcxe
	nM4CRWcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqSR-00000002rm5-1FZj;
	Mon, 30 Nov 2026 01:45:33 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqSN-00000002rl8-31Rc
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 01:45:30 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=o/H0MqsMbVRm3rmTgMMWlOa/Y/wUmJocsX8MRk88s64=;
	b=f+oKLKBdBGFLpJXkBZ/od5i6dKWWoi28I+UIQEikdvFQfuTsB2NXAHQGznCfb/F8naQxin+Xc
	EFrX9Ww7zeRhW5wMl/QD02+MMxlse5xcKEt0d0jGq4oSSfKK7AUvTW5d0oeSaJ6mkAL0EQM++TA
	+0YsHfzBs3sdjG06CP0Bq78=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jd6K91P5KzRhSb;
	Mon, 30 Nov 2026 09:45:01 +0800 (CST)
Received: from whupemo200011.china.huawei.com (unknown [7.152.185.179])
	by mail.maildlp.com (Postfix) with ESMTPS id A0A874057F;
	Mon, 30 Nov 2026 09:45:22 +0800 (CST)
Received: from [10.174.177.171] (10.174.177.171) by
 whupemo200011.china.huawei.com (7.152.185.179) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 09:45:21 +0800
Message-ID: <d7e76c0a-7f1f-41be-a068-55da642bafee@huawei.com>
Date: Mon, 30 Nov 2026 09:45:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: ubi: fix nvmem-layout reference leak
To: Zhiqi Zhang <zhiqizhangg@gmail.com>, Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>
CC: Vignesh Raghavendra <vigneshr@ti.com>, <linux-mtd@lists.infradead.org>
References: <20261126030033.35385-1-zhiqizhangg@gmail.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261126030033.35385-1-zhiqizhangg@gmail.com>
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemo200011.china.huawei.com (7.152.185.179)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_174528_755562_578FE333 
X-CRM114-Status: GOOD (  15.79  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMS8yNiAxMTowMCwgWmhpcWkgWmhhbmcg5YaZ6YGTOgo+IFdoaWxlIHJldmll
d2luZyB0aGUgVUJJIE5WTUVNIHByb3ZpZGVyLCBJIGZvdW5kIHRoYXQgdWJpX252bWVtX2FkZCgp
Cj4gb25seSB1c2VzIG9mX2dldF9jaGlsZF9ieV9uYW1lKCkgdG8gY2hlY2sgd2hldGhlciB0aGUg
VUJJIHZvbHVtZSBoYXMgYW4KPiBudm1lbS1sYXlvdXQgY2hpbGQgbm9kZS4gVGhlIGhlbHBlciBy
ZXR1cm5zIGEgcmVmZXJlbmNlZCBkZXZpY2Vfbm9kZSBvbgo+IHN1Y2Nlc3MsIHNvIHRoZSBjdXJy
ZW50IGNvZGUgbGVha3MgdGhhdCByZWZlcmVuY2Ugd2hlbiB0aGUgY2hpbGQgZXhpc3RzLgo+IAo+
IEkgZml4ZWQgdGhpcyBieSBzdG9yaW5nIHRoZSBjaGlsZCBub2RlIHBvaW50ZXIgYW5kIGRyb3Bw
aW5nIHRoZSByZWZlcmVuY2UKPiBvbmNlIHRoZSBleGlzdGVuY2UgY2hlY2sgaGFzIGNvbXBsZXRl
ZC4KPiAKPiBGaXhlczogM2NlNDg1ODAzZGExICgibXRkOiB1Ymk6IHByb3ZpZGUgTlZNRU0gbGF5
ZXIgb3ZlciBVQkkgdm9sdW1lcyIpCj4gU2lnbmVkLW9mZi1ieTogWmhpcWkgWmhhbmcgPHpoaXFp
emhhbmdnQGdtYWlsLmNvbT4KPiAtLS0KPiAgIGRyaXZlcnMvbXRkL3ViaS9udm1lbS5jIHwgNSAr
KysrLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+
IApSZXZpZXdlZC1ieTogWmhpaGFvIENoZW5nIDxjaGVuZ3poaWhhbzFAaHVhd2VpLmNvbT4KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvdWJpL252bWVtLmMgYi9kcml2ZXJzL210ZC91YmkvbnZt
ZW0uYwo+IGluZGV4IDJkYWRlOTcyNy4uZDZjNWYxOTFkIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMv
bXRkL3ViaS9udm1lbS5jCj4gKysrIGIvZHJpdmVycy9tdGQvdWJpL252bWVtLmMKPiBAQCAtNjEs
NiArNjEsNyBAQCBzdGF0aWMgaW50IHViaV9udm1lbV9yZWdfcmVhZCh2b2lkICpwcml2LCB1bnNp
Z25lZCBpbnQgZnJvbSwKPiAgIHN0YXRpYyBpbnQgdWJpX252bWVtX2FkZChzdHJ1Y3QgdWJpX3Zv
bHVtZV9pbmZvICp2aSkKPiAgIHsKPiAgIAlzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wID0gZGV2X29m
X25vZGUodmktPmRldik7Cj4gKwlzdHJ1Y3QgZGV2aWNlX25vZGUgKmxheW91dF9ucDsKPiAgIAlz
dHJ1Y3QgbnZtZW1fY29uZmlnIGNvbmZpZyA9IHt9Owo+ICAgCXN0cnVjdCB1YmlfbnZtZW0gKnVu
djsKPiAgIAlpbnQgcmV0Owo+IEBAIC02OCw4ICs2OSwxMCBAQCBzdGF0aWMgaW50IHViaV9udm1l
bV9hZGQoc3RydWN0IHViaV92b2x1bWVfaW5mbyAqdmkpCj4gICAJaWYgKCFucCkKPiAgIAkJcmV0
dXJuIDA7Cj4gICAKPiAtCWlmICghb2ZfZ2V0X2NoaWxkX2J5X25hbWUobnAsICJudm1lbS1sYXlv
dXQiKSkKPiArCWxheW91dF9ucCA9IG9mX2dldF9jaGlsZF9ieV9uYW1lKG5wLCAibnZtZW0tbGF5
b3V0Iik7Cj4gKwlpZiAoIWxheW91dF9ucCkKPiAgIAkJcmV0dXJuIDA7Cj4gKwlvZl9ub2RlX3B1
dChsYXlvdXRfbnApOwo+ICAgCj4gICAJaWYgKFdBUk5fT05fT05DRSh2aS0+dXNhYmxlX2xlYl9z
aXplIDw9IDApIHx8Cj4gICAJICAgIFdBUk5fT05fT05DRSh2aS0+c2l6ZSA8PSAwKSkKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgg
TVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
