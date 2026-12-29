Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EF6606A685
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 09:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E+YcNMh0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0BaeDYlB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EpD34yai8AiN2dD3ps7j5xP2I8GCb0W1vRTu+8MdQBE=; b=E+YcNMh00a6aMjXMeSdADNkar6
	+Yhu6gZc5cAXXIS+86JYv8a/vWs+VFBXdr4FZs1h7ZLPBFgVN6oe4V9dT2/aaKcN5KBsLnoS1EkNi
	d5ho185HvYmu2W/6yAYVWEFwi+pBtKGgzSNnp6PtkkxhKgs2aor+R+0eZgASPQbBuaYtWRIyHVRhU
	A4GWbAhwbTjr4K5rjoPo0MWvrMuutu/KSvoLnwo+HLO4SLpb8pqqwANW9MUpuZvnolywPzqVfbfYF
	r4+g4H6VoQrgQgsEYHa2aIPeWy+Y1I0y6a9q0JDMCtCJ5zBldh+LjzDzTC1sKTOfeRsnOyiUUo9hb
	/MiXb+dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTGJ-00000003hWt-1r3N;
	Tue, 29 Dec 2026 09:12:55 +0000
Received: from [113.46.200.223] (helo=canpmsgout08.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTGF-00000003hUS-1HX9
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 09:12:54 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1Z6zm5+CGa29RPwGI9HVEsD96lG51Xbrz235NeP7jbA=;
	b=0BaeDYlB/xBBmkj3dsAvx4kB0pP7G2aCIVbc0/HednHtRSbMAq6Aw6bNHdkSJNL6/xvkUDdnq
	s88k/GaMfGXEoY5++gr7aEEzV170D0Qchc56eZu5Mk8C9yNBmeINM8eY2pGjuzA54kzBqU9nt8u
	XWeTzYzBzjECd1Nn4J2G0aY=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jz6r06NRSzmV7y;
	Tue, 29 Dec 2026 17:10:40 +0800 (CST)
Received: from dggpemr500005.china.huawei.com (unknown [7.185.36.108])
	by mail.maildlp.com (Postfix) with ESMTPS id 3252E4059C;
	Tue, 29 Dec 2026 17:12:28 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500005.china.huawei.com (7.185.36.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 17:12:27 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 17:12:26 +0800
Message-ID: <0fa04f85-3953-4969-972d-7c327c249f44@huawei.com>
Date: Tue, 29 Dec 2026 17:12:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>, Vignesh Raghavendra
	<vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261229083231.2224698-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261229083231.2224698-1-zihengw03@163.com>
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq100015.china.huawei.com (7.152.185.230)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_011251_886683_01B40AC1 
X-CRM114-Status: GOOD (  19.94  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgrlnKggMjAyNi8xMi8yOSAxNjozMiwgWmloZW5nIFdlaSDlhpnpgZM6Cj4gdm9sX2NkZXZfcmVh
ZCgpIHRyZWF0cyBvbmx5ICpvZmZwID09IHZvbC0+dXNlZF9ieXRlcyBhcyBFT0YsIGFuZAo+IHZv
bF9jZGV2X2RpcmVjdF93cml0ZSgpIGRvZXMgbm90IGNoZWNrICpvZmZwID49IHZvbC0+dXNlZF9i
eXRlcyBhdCBhbGwuCj4gdm9sX2NkZXZfbGxzZWVrKCkgdXNlcyBmaXhlZF9zaXplX2xsc2Vlaygp
LCBidXQgcHJlYWQ2NCgpL3B3cml0ZTY0KCkKPiBjYW4gcGFzcyAqb2ZmcCA+IHZvbC0+dXNlZF9i
eXRlcy4gVGhlIGZvbGxvd2luZyBjbGFtcCB0aGVuIHVuZGVyZmxvd3MKPiBjb3VudCBiZWNhdXNl
IGNvdW50IGlzIHNpemVfdDoKPiAKPiAJaWYgKCpvZmZwICsgY291bnQgPiB2b2wtPnVzZWRfYnl0
ZXMpCj4gCQljb3VudCA9IHZvbC0+dXNlZF9ieXRlcyAtICpvZmZwOwo+IAo+IFRoZSBvdmVyc2l6
ZWQgcmVhZCBvciB3cml0ZSB3YWxrcyBwYXN0IHRoZSB2b2x1bWUsIGFuZAo+IHViaV9lYmFfcmVh
ZF9sZWIoKS91YmlfZWJhX3dyaXRlX2xlYigpIGluZGV4Cj4gdm9sLT5lYmFfdGJsLT5lbnRyaWVz
W2xudW1dIHdpdGggYW4gb3V0LW9mLXJhbmdlIGxudW0uCj4gCj4gVHJlYXQgKm9mZnAgPj0gdm9s
LT51c2VkX2J5dGVzIGFzIEVPRiAocmV0dXJuaW5nIDApIGluIHZvbF9jZGV2X3JlYWQoKS4KPiBJ
biB2b2xfY2Rldl9kaXJlY3Rfd3JpdGUoKSwgcmV0dXJuIDAgZm9yIGNvdW50ID09IDAgYW5kIC1F
Tk9TUEMgZm9yCj4gbm9uLXplcm8gd3JpdGVzIHdoZW4gKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVz
LCBtYXRjaGluZyBtdGRjaGFyX3dyaXRlKCkKPiBhbmQgYmxrZGV2X3dyaXRlX2l0ZXIoKS4KPiAK
PiBGb3VuZCBieSBMTE0tYXNzaXN0ZWQgc3RhdGljIGFuYWx5c2lzLgo+IENvbXBpbGUtdGVzdGVk
IHdpdGggVz0xIG9uIHg4Nl82NDsgZWFybGllciB2MiB3YXMgdGVzdGVkIGluIFFFTVUgd2l0aAo+
IEtBU0FOIGFuZCBsb2NrZGVwIHVzaW5nIG5hbmRzaW0gYW5kIFVCSV9WT0xfUFJPUF9ESVJFQ1Rf
V1JJVEUgcHJpb3IgdG8KPiBkcm9wcGluZyB0aGUgcmVkdW5kYW50IGNsYW1wIHJld3JpdGU7IG5v
dCB0ZXN0ZWQgb24gcmVhbCBoYXJkd2FyZS4KPiAKPiBGaXhlczogODAxYzEzNWNlNzNkICgiVUJJ
OiBVbnNvcnRlZCBCbG9jayBJbWFnZXMiKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4g
U2lnbmVkLW9mZi1ieTogWmloZW5nIFdlaSA8emloZW5ndzAzQDE2My5jb20+Cj4gLS0tCj4gdjIg
LT4gdjM6Cj4gLSBEcm9wIHRoZSB0d28gcmVkdW5kYW50ICcqb2ZmcCArIGNvdW50ID4gdm9sLT51
c2VkX2J5dGVzJyBjbGFtcAo+ICAgIHJld3JpdGVzIGFuZCB0aGUgY29ycmVzcG9uZGluZyBjb21t
aXQtbWVzc2FnZSBzZW50ZW5jZSB0byBrZWVwIHRoZQo+ICAgIGNoYW5nZSBtaW5pbWFsIChyd192
ZXJpZnlfYXJlYSgpIGFscmVhZHkgZ3VhcmRzICcobG9mZl90KShwb3MgKyBjb3VudCkKPiAgICA8
IDAnIG9uIHRoZSBWRlMgcGF0aCksIGFzIHN1Z2dlc3RlZCBieSBaaGloYW8gQ2hlbmcuCj4gLSB2
MjogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIyNzE0NDUwNC4yMDQyODYwLTEtemlo
ZW5ndzAzQDE2My5jb20KPiAKPiB2MSAtPiB2MjoKPiAtIEluIHZvbF9jZGV2X2RpcmVjdF93cml0
ZSgpLCByZXR1cm4gLUVOT1NQQyAoaW5zdGVhZCBvZiAwKSBmb3IKPiAgICBub24temVybyB3cml0
ZXMgYXQgb3IgcGFzdCB2b2wtPnVzZWRfYnl0ZXMsIHdoaWxlIGtlZXBpbmcgcmV0dXJuIDAKPiAg
ICBmb3IgY291bnQgPT0gMCAocmVwb3J0ZWQgYnkgU2FzaGlrbyBBSSByZXZpZXcpLgo+IC0gdjE6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMjcwOTUxMjAuMTkyNTQzNC0xLXppaGVu
Z3cwM0AxNjMuY29tCj4gCj4gICBkcml2ZXJzL210ZC91YmkvY2Rldi5jIHwgNyArKysrKystCj4g
ICAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pClJldmlld2Vk
LWJ5OiBaaGloYW8gQ2hlbmcgPGNoZW5nemhpaGFvMUBodWF3ZWkuY29tPgo+IAo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL210ZC91YmkvY2Rldi5jIGIvZHJpdmVycy9tdGQvdWJpL2NkZXYuYwo+IGlu
ZGV4IDhkZDAwNWVmMzc2Yi4uZGY5NDlhMTYzYjg2IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRk
L3ViaS9jZGV2LmMKPiArKysgYi9kcml2ZXJzL210ZC91YmkvY2Rldi5jCj4gQEAgLTE4OSw3ICsx
ODksNyBAQCBzdGF0aWMgc3NpemVfdCB2b2xfY2Rldl9yZWFkKHN0cnVjdCBmaWxlICpmaWxlLCBf
X3VzZXIgY2hhciAqYnVmLCBzaXplX3QgY291bnQsCj4gICAJCXViaV9lcnIodm9sLT51YmksICJk
YW1hZ2VkIHZvbHVtZSwgdXBkYXRlIG1hcmtlciBpcyBzZXQiKTsKPiAgIAkJcmV0dXJuIC1FQkFE
RjsKPiAgIAl9Cj4gLQlpZiAoKm9mZnAgPT0gdm9sLT51c2VkX2J5dGVzIHx8IGNvdW50ID09IDAp
Cj4gKwlpZiAoKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVzIHx8IGNvdW50ID09IDApCj4gICAJCXJl
dHVybiAwOwo+ICAgCj4gICAJaWYgKHZvbC0+Y29ycnVwdGVkKQo+IEBAIC0yNjQsNiArMjY0LDEx
IEBAIHN0YXRpYyBzc2l6ZV90IHZvbF9jZGV2X2RpcmVjdF93cml0ZShzdHJ1Y3QgZmlsZSAqZmls
ZSwgY29uc3QgY2hhciBfX3VzZXIgKmJ1ZiwKPiAgIAlpZiAodm9sLT52b2xfdHlwZSA9PSBVQklf
U1RBVElDX1ZPTFVNRSkKPiAgIAkJcmV0dXJuIC1FUk9GUzsKPiAgIAo+ICsJaWYgKGNvdW50ID09
IDApCj4gKwkJcmV0dXJuIDA7Cj4gKwlpZiAoKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVzKQo+ICsJ
CXJldHVybiAtRU5PU1BDOwo+ICsKPiAgIAlsbnVtID0gZGl2X3U2NF9yZW0oKm9mZnAsIHZvbC0+
dXNhYmxlX2xlYl9zaXplLCAmb2ZmKTsKPiAgIAlpZiAob2ZmICYgKHViaS0+bWluX2lvX3NpemUg
LSAxKSkgewo+ICAgCQl1YmlfZXJyKHViaSwgInVuYWxpZ25lZCBwb3NpdGlvbiIpOwo+IGJhc2Ut
Y29tbWl0OiBhZWJiNzI3NDQ3NjQwMzA0MGQ1ODJjNjE0NzhkZjhmNGE3YmY5Y2QzCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
