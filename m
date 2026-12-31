Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86309606A31F
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 04:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UIqzsuv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH2SsG4f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MDa2Tggm6zNktGzWyfPVnjLPa2IQQGY1qQQHfU1pkWk=; b=3UIqzsuvlcOSx5+TbTSBpCpXT9
	kv+4d3GeNTsEYIWxdwES+W/5sYMJvHnXzxI6ASjODqKAYbPqedmK4CrQtaTtJv3yGZvqOpOSJI6oD
	L4xxA5NfNkosb3t4dzzToCPBPaSnn50z1lRnLLMhLMai2sVLmwaBNHNEE8rAtjIMMMFqIjbnYdVkv
	xE9yh6f5FHIGj90EA9uWpJpBmQ+wYb3AoM0cdomtyW0fsikFtbzjqEQjkLQvPgl3sc4VnPpbLS9WJ
	k3iIKoTi6xdv6f1hESRXUj6cjPxu59T717MRAjWfXvYI/gmdtqJPm5XlQe8jHP/IO72Z+EIwLGcAj
	jERzsQnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj83i-00000006t2I-0trk;
	Thu, 31 Dec 2026 04:46:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj83g-00000006t2A-213I
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 04:46:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C811C60200;
	Thu, 31 Dec 2026 04:46:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3DD1F000DA;
	Thu, 31 Dec 2026 04:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692394;
	bh=TAEEenFsERVOzWcRz+22qTtmfvu/5wJS0hS5CDqWQvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gH2SsG4fbAUAXsEIer8sSCxQlmdS0XtRn5Ijou1BK7Z6wvuo0TOi+6qjrumLPIknV
	 c/WNLF4hl7vFVmPQKJ9eLjrELvUf6fa/Dmz398Kq+cFyFlLyJ6GUiA2WfhcinvWD+d
	 4hzt0absBnZAVwLAgjFVsOtECRXBlmw5Kk/HIKVA+m/gwZNKF5mHeN7HhiP1RZ6rnu
	 JGBVcyPJopdyDMgzasVr+JHb+ijbm/1P5/g5fotkZ6QsnBIzeh1OGiuijq6FYIkRcz
	 t16Ew39MXB0ZMcCx+rOpBB6l+Pfbdu6JtCMmswnS/K6vD3PHMJbGNXgVFk0lLSx0EH
	 6LdJI3KZYWlvQ==
Message-ID: <sashiko-outbox-293587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 16/19] mtd: spinand: negotiate optimal controller
 operating point before dirmap creation
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261231042344.2052320-17-s-k6@ti.com>
References: <20261231042344.2052320-1-s-k6@ti.com>
 <20261231042344.2052320-17-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 04:46:33 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGluYW5kOiBzcGlu
YW5kX2V4ZWN1dGVfdHVuaW5nKCkgbGVhdmVzIHdyaXRlIGVuYWJsZSBsYXRjaAogIHNldAotLQoK
Y29tbWl0IDY5MzBlNGYwOTQxYjExYWY5MzZmZmVhNzY5MjcyMmI0OTBkYjUwNDUKQXV0aG9yOiBT
YW50aG9zaCBLdW1hciBLIDxzLWs2QHRpLmNvbT4KCm10ZDogc3BpbmFuZDogbmVnb3RpYXRlIG9w
dGltYWwgY29udHJvbGxlciBvcGVyYXRpbmcgcG9pbnQgYmVmb3JlIGRpcm1hcCBjcmVhdGlvbgoK
VGhpcyBjb21taXQgYWRkcyBjb250cm9sbGVyIHR1bmluZyBuZWdvdGlhdGlvbiB2aWEKc3BpbmFu
ZF9vcHRpbWl6ZV9jb250cm9sbGVyKCkgYmVmb3JlIGRpcmVjdCBtYXBwaW5ncyBhcmUgY3JlYXRl
ZCwKdHJ5aW5nIHJhbmtlZCByZWFkIHZhcmlhbnRzIGFuZCBmYWxsaW5nIGJhY2sgZnJvbSBPRFRS
IHRvIFNTRFIgaWYKbmVlZGVkLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9zcGkv
Y29yZS5jIGIvZHJpdmVycy9tdGQvbmFuZC9zcGkvY29yZS5jCj4gaW5kZXggZWJkMzQ5MDNmN2Y4
OC4uOGNlZGI4N2RmZGFjMyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3NwaS9jb3Jl
LmMKPiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3NwaS9jb3JlLmMKClsgLi4uIF0KCj4gQEAgLTIw
ODAsNiArMjE3NCw0MDAgQEAgc3RhdGljIHZvaWQgc3BpbmFuZF9jbGVhbnVwKHN0cnVjdCBzcGlu
YW5kX2RldmljZSAqc3BpbmFuZCkKClsgLi4uIF0KCj4gK3N0YXRpYyBpbnQgc3BpbmFuZF9leGVj
dXRlX3R1bmluZyhzdHJ1Y3Qgc3BpbmFuZF9kZXZpY2UgKnNwaW5hbmQsCj4gKwkJCQkgIHN0cnVj
dCBzcGlfbWVtICptZW0pCj4gK3sKPiArCWludCByZXQ7Cj4gKwo+ICsJcmV0ID0gc3BpbmFuZF93
cml0ZV9lbmFibGVfb3Aoc3BpbmFuZCk7Cj4gKwlpZiAocmV0KSB7Cj4gKwkJc3BpbmFuZC0+bWF4
X3JlYWRfb3AubWF4X2ZyZXEgPSAwOwo+ICsJCXNwaW5hbmQtPm1heF93cml0ZV9vcC5tYXhfZnJl
cSA9IDA7Cj4gKwkJcmV0dXJuIHJldDsKPiArCX0KPiArCj4gKwlyZXR1cm4gc3BpX21lbV9leGVj
dXRlX3R1bmluZyhtZW0sICZzcGluYW5kLT5tYXhfcmVhZF9vcCwKPiArCQkJCSAgICAgICZzcGlu
YW5kLT5tYXhfd3JpdGVfb3ApOwo+ICt9CgpbU2V2ZXJpdHk6IExvd10KRG9lcyB0aGlzIGxlYXZl
IHRoZSBmbGFzaCB3cml0ZSBlbmFibGUgbGF0Y2ggc2V0IGFmdGVyIHR1bmluZyByZXR1cm5zPwoK
c3BpbmFuZF9leGVjdXRlX3R1bmluZygpIGNhbGxzIHNwaW5hbmRfd3JpdGVfZW5hYmxlX29wKCkg
dW5jb25kaXRpb25hbGx5CmFuZCBuZXZlciBjbGVhcnMgdGhlIGxhdGNoIG9uIGV4aXQuICBFdmVu
IHdoZW4gdHVuaW5nIHN1Y2NlZWRzLCBhCmNvbnRyb2xsZXIgbGlrZSBzcGktY2FkZW5jZS1xdWFk
c3BpIG9ubHkgaXNzdWVzIGEgcHJvZ3JhbSBsb2FkIHRvIGNhY2hlCndpdGhvdXQgYSBwcm9ncmFt
IGV4ZWN1dGUsIHdoaWNoIGRvZXMgbm90IGNsZWFyIHRoZSBsYXRjaCBpbiBoYXJkd2FyZS4KCkJl
Y2F1c2Ugc3BpbmFuZF9pbml0X2ZsYXNoKCkgaGFzIGFscmVhZHkgdW5sb2NrZWQgYWxsIGJsb2Nr
cywgdGhlIGNoaXAKaXMgbGVmdCB3cml0ZS1hcm1lZCBhZnRlciBwcm9iZSwgaW5jbHVkaW5nIHdo
ZW4gdHVuaW5nIGlzIHNraXBwZWQgb3Igb24KcmVhZC1vbmx5IGRldmljZXMuICBJc3N1aW5nIFNQ
SU5BTkRfT1Aoc3BpbmFuZCwgd3JfZGlzKSBiZWZvcmUgcmV0dXJuaW5nCndvdWxkIGNsZWFyIHRo
ZSBsYXRjaC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNjEyMzEwNDIzNDQuMjA1MjMyMC0xLXMtazZAdGkuY29tP3BhcnQ9MTYKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
