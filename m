Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F27F606A31F
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 01:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kfWohdMJ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wBEwnk4n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cSARhMfokx0OUPhDKW5e2brciQEZt6kDIqAA2IH8xMU=; b=kfWohdMJS0tLHdCbUOSn2vr+V4
	yM2MqUbJnBorwxZQ9tllSZK5Z1MjUoKcR78YPSaR8ivbZ7VV0Wf19Np1zAks9+ERFO+ZHK81am18e
	/EYDlRQsHc+ajaB3Oyg3gJZuRTPH0gMM2rbUvz7bfalxexnRVVdNo9Lz2uatnJ3/IOUMhtxEIEEqf
	z31x+rChpTuLVk2zp7LiJN0Ro7DHdfaB1vvKWfpMSX3QlftcRQidtmUVGuCHRHJwOmBuv02WR5P6B
	PjzBKu87AU/gzsKlYCriyE8KX6HTi0micetdc+8Oh1JpLuliCvdUF1L5mUVmXSayym+HjiehOlgJq
	3ipWH5+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzjR-00000001RN9-3x12;
	Mon, 28 Dec 2026 01:41:01 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzjO-00000001RMg-0GOG
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 01:41:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=i4uou7qRju0AvfLhZCUmzSCn3rRHckOY1HFVmg5Se6Y=;
	b=wBEwnk4nADNUWl56+phikFsEm+e+bF3Lf6XlTF0Us8entPkYDGT8NEFfS+GlrLJOLKX0tj7Jh
	iDDjqtkpk3bJzN0/8/v2Z2F6Wy4MDr0hokiqzHkXA1URILiYnNCcp+7hzjLah+JCtHn7xm8ceu6
	UvxaspNhvIujbW/3zjTKh9Q=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jyJsQ70qbz1K9B1;
	Mon, 28 Dec 2026 09:39:06 +0800 (CST)
Received: from dggpemr200010.china.huawei.com (unknown [7.185.36.16])
	by mail.maildlp.com (Postfix) with ESMTPS id 88A0740586;
	Mon, 28 Dec 2026 09:40:46 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200010.china.huawei.com (7.185.36.16) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 09:40:46 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 09:40:45 +0800
Message-ID: <c6ae2853-5d8f-43e3-ae33-4f6ed42a966d@huawei.com>
Date: Mon, 28 Dec 2026 09:40:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mtd-utils v2] ubifs-utils: rename __unused to ubifs_unused
To: Yegor Yefremov <yegorslists@googlemail.com>,
	<linux-mtd@lists.infradead.org>, David Oberhollenzer
	<david.oberhollenzer@sigma-star.at>
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261226225045.782244-1-yegorslists@googlemail.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261226225045.782244-1-yegorslists@googlemail.com>
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_174058_762471_99121211 
X-CRM114-Status: GOOD (  15.99  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8yNyA2OjUwLCBZZWdvciBZZWZyZW1vdiDlhpnpgZM6Cj4gX191bnVzZWQg
aXMgbm90IGEgcmVzZXJ2ZWQgbmFtZSBmb3IgdGhlIGFwcGxpY2F0aW9uOiBDIGxpYnJhcmllcyBh
bmQKPiBrZXJuZWwgaGVhZGVycyB1c2UgaXQgYXMgYSBzdHJ1Y3QgbWVtYmVyIG5hbWUsIGUuZy4g
dUNsaWJjLW5nJ3MgRklMRQo+IHN0cnVjdHVyZSBpbiA8Yml0cy91Q2xpYmNfc3RkaW8uaD4sIG9y
IHN0cnVjdCBfX3N5c2N0bF9hcmdzIGluCj4gPGxpbnV4L3N5c2N0bC5oPi4gQXMgY29tcGlsZXJf
YXR0cmlidXRlcy5oIGRlZmluZXMgX191bnVzZWQgYXMgYSBtYWNybwo+IGJlZm9yZSB0aGUgc3lz
dGVtIGhlYWRlcnMgYXJlIGluY2x1ZGVkLCB0aGUgYnVpbGQgb2YgbWtmcy51YmlmcyBhbmQKPiBm
c2NrLnViaWZzIGZhaWxzIHdpdGggdUNsaWJjLW5nOgo+IAo+ICAgIEluIGZpbGUgaW5jbHVkZWQg
ZnJvbSAuLi4vdXNyL2luY2x1ZGUvc3RkaW8uaDo3MSwKPiAgICAgICAgICAgICAgICAgICAgIGZy
b20gdWJpZnMtdXRpbHMvY29tbW9uL2RlZnMuaDoxMCwKPiAgICAgICAgICAgICAgICAgICAgIGZy
b20gdWJpZnMtdXRpbHMvY29tbW9uL2ttZW0uYzo5Ogo+ICAgIC4uLi91c3IvaW5jbHVkZS9iaXRz
L3VDbGliY19zdGRpby5oOjE0OToyMzogZXJyb3I6IGV4cGVjdGVkIGlkZW50aWZpZXIgb3IgJygn
IGJlZm9yZSAnOycgdG9rZW4KPiAgICAgIDE0OSB8ICAgICAgICAgdm9pZCAqX191bnVzZWQ7ICAg
ICAgICAgICAgICAgICAgICAgICAgIC8qIFBsYWNlaG9sZGVyIGZvciBjb2Rlc2V0IGJpbmRpbmcu
ICovCj4gCj4gUmVuYW1lIGl0IHRvIHViaWZzX3VudXNlZCwgd2hpY2ggaXMgb3V0c2lkZSB0aGUg
bmFtZXNwYWNlIHJlc2VydmVkIGZvcgo+IHRoZSBpbXBsZW1lbnRhdGlvbiwgYXMgdWJpLXV0aWxz
IGRpZCBmb3IgdGhlIHNhbWUgcmVhc29uIGluIGNvbW1pdAo+IGU4N2Y1YTEyN2Q4NiAoInViaS11
dGlsczogZG8gbm90IGludGVyZmVyIHdpdGggc3lzdGVtIG5hbWVzcGFjZSIpLgo+IAo+IEZpeGVz
OiA1MGY5MjU5YmVmZTEgKCJ1Ymlmcy11dGlsczogQWRkIGNvbXBpbGVyIGF0dHJpYnV0ZXMgaW1w
bGVtZW50YXRpb25zIikKPiBBc3Npc3RlZC1ieTogQ2xhdWRlOmNsYXVkZS1vcHVzLTUtNQo+IFNp
Z25lZC1vZmYtYnk6IFllZ29yIFllZnJlbW92IDx5ZWdvcnNsaXN0c0Bnb29nbGVtYWlsLmNvbT4K
PiAtLS0KPiBDaGFuZ2VzIHYxIC0+IHYyOgo+IC0gdXNlIHViaWZzX3VudXNlZCBpbnN0ZWFkIG9m
IF9fYWx3YXlzX3VudXNlZCwgYXMgbmFtZXMgc3RhcnRpbmcgd2l0aAo+ICAgIGEgZG91YmxlIHVu
ZGVyc2NvcmUgYXJlIHJlc2VydmVkIHRvbyAoc3VnZ2VzdGVkIGJ5IFRob21hcyBQZXRhenpvbmkp
Cj4gLSBkcm9wIFpoaWhhbydzIFJldmlld2VkLWJ5LCBhcyB0aGUgbmFtZSBjaGFuZ2VkCj4gCj4g
ICB1Ymlmcy11dGlscy9jb21tb24vY29tcGlsZXJfYXR0cmlidXRlcy5oIHwgIDIgKy0KPiAgIHVi
aWZzLXV0aWxzL2NvbW1vbi9rbWVtLmMgICAgICAgICAgICAgICAgfCAgMiArLQo+ICAgdWJpZnMt
dXRpbHMvY29tbW9uL3NpZ24uYyAgICAgICAgICAgICAgICB8ICAyICstCj4gICB1Ymlmcy11dGls
cy9mc2NrLnViaWZzL2NoZWNrX2ZpbGVzLmMgICAgIHwgIDIgKy0KPiAgIHViaWZzLXV0aWxzL2Zz
Y2sudWJpZnMvZnNjay51Ymlmcy5jICAgICAgfCAgMiArLQo+ICAgdWJpZnMtdXRpbHMvZnNjay51
Ymlmcy9yZWJ1aWxkX2ZzLmMgICAgICB8ICAyICstCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9h
dXRoLmMgICAgICAgICAgICAgIHwgMTAgKy0tCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9idWRn
ZXQuYyAgICAgICAgICAgIHwgIDIgKy0KPiAgIHViaWZzLXV0aWxzL2xpYnViaWZzL2NvbW1pdC5j
ICAgICAgICAgICAgfCAgMiArLQo+ICAgdWJpZnMtdXRpbHMvbGlidWJpZnMvZGVidWcuYyAgICAg
ICAgICAgICB8ICA0ICstCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9kZWJ1Zy5oICAgICAgICAg
ICAgIHwgNzggKysrKysrKysrKystLS0tLS0tLS0tLQo+ICAgdWJpZnMtdXRpbHMvbGlidWJpZnMv
aW8uYyAgICAgICAgICAgICAgICB8ICAyICstCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9rZXku
aCAgICAgICAgICAgICAgIHwgNDIgKysrKysrLS0tLS0tCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlm
cy9sb2cuYyAgICAgICAgICAgICAgIHwgIDIgKy0KPiAgIHViaWZzLXV0aWxzL2xpYnViaWZzL2xw
cm9wcy5jICAgICAgICAgICAgfCAgNCArLQo+ICAgdWJpZnMtdXRpbHMvbGlidWJpZnMvbHB0X2Nv
bW1pdC5jICAgICAgICB8ICA0ICstCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9tYXN0ZXIuYyAg
ICAgICAgICAgIHwgIDggKy0tCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9taXNjLmggICAgICAg
ICAgICAgIHwgIDIgKy0KPiAgIHViaWZzLXV0aWxzL2xpYnViaWZzL29ycGhhbi5jICAgICAgICAg
ICAgfCAgMiArLQo+ICAgdWJpZnMtdXRpbHMvbGlidWJpZnMvcmVjb3ZlcnkuYyAgICAgICAgICB8
ICAyICstCj4gICB1Ymlmcy11dGlscy9saWJ1Ymlmcy9yZXBsYXkuYyAgICAgICAgICAgIHwgIDQg
Ky0KPiAgIHViaWZzLXV0aWxzL2xpYnViaWZzL3NiLmMgICAgICAgICAgICAgICAgfCAgMiArLQo+
ICAgdWJpZnMtdXRpbHMvbGlidWJpZnMvdWJpZnMuaCAgICAgICAgICAgICB8IDg0ICsrKysrKysr
KysrKy0tLS0tLS0tLS0tLQo+ICAgMjMgZmlsZXMgY2hhbmdlZCwgMTMzIGluc2VydGlvbnMoKyks
IDEzMyBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdWJpZnMtdXRpbHMvY29tbW9uL2Nv
bXBpbGVyX2F0dHJpYnV0ZXMuaCBiL3ViaWZzLXV0aWxzL2NvbW1vbi9jb21waWxlcl9hdHRyaWJ1
dGVzLmgKPiBpbmRleCBlYmNlMjFkLi4zOTQxZmRiIDEwMDY0NAo+IC0tLSBhL3ViaWZzLXV0aWxz
L2NvbW1vbi9jb21waWxlcl9hdHRyaWJ1dGVzLmgKPiArKysgYi91Ymlmcy11dGlscy9jb21tb24v
Y29tcGlsZXJfYXR0cmlidXRlcy5oCj4gQEAgLTgsNyArOCw3IEBACj4gICAjZW5kaWYKPiAgIAo+
ICAgI2RlZmluZSBfX3BhY2tlZAlfX2F0dHJpYnV0ZV9fKChfX3BhY2tlZF9fKSkKPiAtI2RlZmlu
ZSBfX2Fsd2F5c191bnVzZWQJX19hdHRyaWJ1dGVfXygoX191bnVzZWRfXykpCj4gKyNkZWZpbmUg
dWJpZnNfdW51c2VkCV9fYXR0cmlidXRlX18oKF9fdW51c2VkX18pKQpIaSBZZWdvciwKVGhlIHYx
IGlzIG5vdCBhcHBsaWVkIHlldCwgJ19fYWx3YXlzX3VudXNlZCcgc2hvdWxlIGJlICdfX3VudXNl
ZCc/Cgo+ICAgI2RlZmluZSBfX2NvbnN0CQlfX2F0dHJpYnV0ZV9fKChfX2NvbnN0X18pKQo+ICAg
I2RlZmluZSBfX211c3RfY2hlY2sgICAgX19hdHRyaWJ1dGVfXygoX193YXJuX3VudXNlZF9yZXN1
bHRfXykpCj4gICAjaWZuZGVmIF9fZm9yY2UKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxp
c3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQv
Cg==
