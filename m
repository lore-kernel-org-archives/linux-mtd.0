Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47706606A32D
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 06:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zc3rlYRH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=BiY7K0+m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5e5NqsaLEfm8WDd2qgg9nR9wavPIKKVjeU0cawWA2wM=; b=Zc3rlYRHvgMGdNukj5tX/IjlC3
	htMMvOMchf8gWpmtjp273jHtafRwXfdxeIkvYB7EXqcHihIiOTBpFndYg/amSD3QB63vQC2098Hob
	bcp5TwNnG1V1d5oBSgATBdUu1iN+JqOqlnKzOitNwUFeOuwbMWXGnpDHjsEpCtNQOwk6lU67/o3mU
	Hc00QqoRBUB36YbsVG+D89wRqtz9HvIDM92AGJWVzlCWJaG69rt+u7TVu7vTbBEEwyJFDCuy+cGDq
	7u3SRRGX/fi9gD8Ww4xrOsns+RG/V8lGMLyAk2aFER2h3PNikQ+cspKg7j45NuUgTJLKW3+Hr2Prh
	8qX3eQwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeo6I-00000004Edw-2TgS;
	Sat, 19 Dec 2026 06:39:30 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeo6B-00000004Ecd-0T1n
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 06:39:22 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so15780725e9.3
        for <linux-mtd@lists.infradead.org>; Fri, 18 Dec 2026 22:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662355; x=1798267155; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=BiY7K0+m3s6Ltfuj5DWBsVD0+7YBQU27xHEvi5Lw9kBQzK9BXqnqr4EDCrfhdY40Nq
         ZhJn0lYyVdEANY0D91aNNTmbyj3CYjTZzYHsWeqYnJA5YN3K1vMD1xuK8gGRpJcGi7y8
         oCcjxODbXfy90kypTtkxi7VOC8RrsNtnTPBp425iXkazeGMmJVzunmnS1tg5fhMF00Fj
         muIBnLkUN00l4E0ya2SiauefuP/1CPKoz9nXoJ8G4vaza+bcZJ1CXXwCt5Rq3vRUvnWj
         m1j7T1uYbcdMlCpsiVRWITLefPPTdBIOiRzvqbnix2rEsw7Qe81a/EsCzo+2su9xHHBf
         VVGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662355; x=1798267155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=z5XebIwa2YHt2Bi0jmJuRwQnyplDalhS9D4YVwdfHPDS34IciYwYDfgfPKYU7VbuED
         c4KLixo+GX9xFefnNG5v5Dbo0FC9nH3VePnElizvLz4Lsxd0okwGCCSQPRN8XORL4hOM
         hWEP9YQlUj+ygvmspT27oov6u1sJzB/EEw8ddTEQWSzWEhpVLEK5zuUWdLg4Nob6dINN
         ICNs0QgOYSZeG9oOo7MYa3fcIJfVj860hpmpFEjtuF0rT63gvP9RnuzsJCezhRaGYP5/
         DdZULGn5LzocpRQuTZri/bRlkZyzm9yvkXL2DOpE7oZ12D0YRelU4oRpDW/wAIAZu43Y
         wghQ==
X-Forwarded-Encrypted: i=1; AL+hErEXkoLgZR9UmNC9xhAVzCnaYQVfW/iC+Ygu9Q3vbpT2bICyYKrkqUiyvnwjeBAqUnG+ShMsa3/NRwg=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQOrWCPtYIdHCsj2S7/nF9s3/QCpzWr4w84KZLhdnyzhP/fn9n
	CiAuUxxqzpIO7ipGSi2J0qJvvWaw1cFTo98Vj+p109QyZMvkaIWmznBDYkapWPwaQRUc0aXgWS/
	pM/4DvoEF0g==
X-Gm-Gg: AZFdTZcTAffCAsYKcWl+YZ9jJAHKNUr0NRfYwbTrw/7HHt4KNwolYfFFtNA7ht6ubtx
	JUWzfkzsDRyBrzFFD2tHuNeAwM598xhF/qJr9dMfisCWa01UhPbOLB9B71vok0p95udmlHCpBHm
	Jw3VwCHF3NQfDhis2/BwdZoPe8Ouawy+H/tX+PPPyZxk/fhZcGlTi/wijsdFUlCAgOjJJgnnahg
	rkssxfkVM7YXat9BU6rwpH7Bm6O343nx/MEQ8J16r5NkgPEkcaRwGIVV3ODYsfqhcEeSVKvLh1K
	JGrURz9FxmRxJprj2bMzVlOA8aauffBhwKVmnU4En5ZX17C7igdL2FazBMSV8zquxiM/bPVptwz
	ZkhmLd1RvcrY4JiXyhDgrnJ+Bn/dLMRB/H587HtZOltJH/5QkRzZCPCoT7sIYEIZsIOzY8hSEDL
	34a1phtrC4hBI3yrET0YpdZUy8Pm2kPodnRGo8Ki8z4+IGhi7GGZOFK1PtesY7TiA+UR/U4kTsd
	uTZhmZHpWup2D/UryogVvp/7jdTpKmjVyab3Ek4Vv+15plgxcBYvgKuozxzX84OUwNfiEkm071D
	6WE3TcJMRk2+Ocwvd0aztjSKZPg0/3mpyzOV1vnyqcTETV+V6is0FsJx+qpQRlCqOVAfePc4e8E
	1uqG3CLwTQbpY2ZKvkFQOuBuAH/pAtrlVEFpWhJMYmYcU3RFjicn6WtB0y20yddQDXF6/Xc1fB/
	XAKXBaBboE7Jd7dJ83Mt7fB7bQC5Z5Cw==
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023;
        Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_223920_293649_320688B3 
X-CRM114-Status: UNSURE (   8.62  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2hhbwoKT24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMTI6MDU6MzRQTSArMDAwMCwgQ2hhbyBZ
dSB3cm90ZToKCiA+IEluIGNlcGhfYXRvbWljX29wZW4oKSwgd2hlbiBmc2NyeXB0X2hhc19wZXJt
aXR0ZWRfY29udGV4dCgpIGZhaWxzLCBlcnIgaXMKID4gc3RpbGwgMCwgc28ganVtcGluZyB0byBv
dXRfcmVxIHJldHVybnMgMCB3aXRob3V0IGNhbGxpbmcgZmluaXNoX29wZW4oKSBvcgogPiBmaW5p
c2hfbm9fb3BlbigpLsKgIFRoaXMgdHJpZ2dlcnMgdGhlIFZGUyB3YXJuaW5nCiA+ICItPmF0b21p
Y19vcGVuKCkgbGVmdCBmaWxlLT5mX3BhdGguZGVudHJ5IHVuc2V0ISIgYW5kIHJldHVybnMgLUVJ
TyAKaW5zdGVhZAogPiBvZiAtRVBFUk0uCgpSZXByb2R1Y2VkIG9uIGNlcGgtY2xpZW50IHRlc3Rp
bmcgKDUyMTE3ZDE3NmUzOSwgNy40LjAtcmMyLCBLQVNBTikgd2l0aAphIHZzdGFydCBjbHVzdGVy
LsKgIFRoZSBjaGlsZCBvZiBhbiBlbmNyeXB0ZWQgZGlyZWN0b3J5IGdvdCBhIGRpZmZlcmVudApj
ZXBoLmZzY3J5cHQuYXV0aCB0aHJvdWdoIGxpYmNlcGhmcyAoYW5vdGhlciBtYXN0ZXIga2V5IGlk
ZW50aWZpZXIsIGFuCmVtcHR5IG9uZSwgYSAxLWJ5dGUgb25lLCBvciBhbiB1bmtub3duIGNmYV92
ZXJzaW9uKSwgdGhlbiBhbiB1bmNhY2hlZApvcGVuKCkgZnJvbSB0aGUga2VybmVsIGNsaWVudC7C
oCBUaGUgc2FtZSBoYXBwZW5zIHdpdGggLUVOT01FTSBpbmplY3RlZAooZmFpbHNsYWIpIGludG8g
ZnNjcnlwdF9nZXRfZW5jcnlwdGlvbl9pbmZvKCkgb2YgdGhlIGNoaWxkLgoKV2l0aG91dCB0aGUg
cGF0Y2gsIGV2ZXJ5IG9uZSBvZiB0aGVzZSBnaXZlczoKCiDCoCBjZXBoOiBbLi4uXTogSW5jb25z
aXN0ZW50IGVuY3J5cHRpb24gY29udGV4dCAocGFyZW50IC4uLiBjaGlsZCAuLi4pCiDCoCBjZXBo
OiAtPmF0b21pY19vcGVuKCkgbGVmdCBmaWxlLT5mX3BhdGguZGVudHJ5IHVuc2V0IQogwqAgV0FS
TklORzogZnMvbmFtZWkuYzo0Mzk5IGF0IGF0b21pY19vcGVuKzB4MzJjLzB4NTEwCgphbmQgb3Bl
bigpIGZhaWxzIHdpdGggRUlPLsKgIFRoZSBmc2NyeXB0LmF1dGggY2FzZXMgZmFpbCBsaWtlIHRo
aXMgZm9yCmJvdGggYSByZWd1bGFyIGZpbGUgYW5kIGEgZGlyZWN0b3J5LgoKV2l0aCB0aGUgcGF0
Y2gsIG9wZW4oKSBmYWlscyB3aXRoIEVQRVJNIGFuZCB0aGVyZSBpcyBubyBXQVJOSU5HLiBUaGVy
ZQp3YXMgbm8gS0FTQU4gcmVwb3J0IGluIGFueSBydW4uCi4KClRlc3RlZC1ieTogWGl1Ym8gTGkg
PHhpdWJvLmxpQGNseXNvLmNvbT4KUmV2aWV3ZWQtYnk6IFhpdWJvIExpIDx4aXViby5saUBjbHlz
by5jb20+CgpUaGFua3MsCi0gWGl1Ym8KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
