Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FF5606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 06:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vC5ZDkuT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X9zr/LtQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:Subject:References:Cc:
	To:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bnyMEwzL9euGKotQQGYe6n4yjXWXjyaZQegV20DhERg=; b=vC5ZDkuTbVKVlGh7riPbJ8yhp7
	YjUlV1JVEO/ypv56V+wPtnkw76t8ynsTvQNts+0HthGJspx/T5S4AmSXHZNBkt7LAis9Rqa5XQZ+/
	7cIxamSU7QVLrBP5wGoIeT4oxy1WvkIN5PC5mnYjdJwbxefp6vxUe0iOYr5bu9fpZ0l1ufwGEHeV0
	tBAPk97IoBJitjK8gwF/iH7i479C+/nzTCZGuUPypV9RtZfAXwIBtlW1HuxeZ1DLGOPqIQH1YzAde
	OyYezydJCjOtttufvRFeqLUU2Ib+pQXP3BmfmSur/Ky1SMeVMmpf0pcPN+ybq8MdVfV5Wlq7NWbdn
	SMN4o2YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSNl-00000004jC0-1j0I;
	Mon, 07 Dec 2026 06:39:29 +0000
Received: from mout.web.de ([212.227.17.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSNa-00000004jAd-11bh
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 06:39:25 +0000
DKIM2-Signature: i=1; m=1; t=1796625553;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:HK5Eo/r20BgQVZdLh/OT7srMTBhY
   B0dZX2gwWq8YpW4H9NRJKgei3Rzx9sD5OILE9KBmBEypRSavLK+gWXV+HwFUg8xcypJ43Lyscpd
   c79YMypxaWo4rLPhFmhS46PLUl0DH4EZgOfFGwwH8RkhyMVcCHQyMtiO/PQOaIOSPASxkXKQThu
   wpQSOtBVxD9BTf5ZcVzEckVbpWJCGWZ+IWWbVim/8vrvxO5U5lR5AcAHOlLECsGL+FCv5ZbAnYw
   6XBIKY9DIaJwCnCKQxA8e2bKiluFLsq0OwoeMP2npDaxv99f/mV7BoChhDfPOF16Fs2N1pvli+L
   RQaNZYGO5kML0A==;
Message-Instance: m=1;
 h=sha256:
   JOHewuVeUNrZqEsfguUWx4WO06odv1eR/LBIT3P17gk=:
   fYz0YqTehjkvmXsPL6bX+RaF+8iY19c0FRP1XGZY1sY=,
  sha512:
   nZD1JQxpnD8/xv3K4LQ9kTO4d4OkS+iLBDCjtu9XKBn4bJW8B77Xhu7p6ZtRyUnnbjaA1Bb3B2yUSq8A8ylahg==:
   0BIT0Cz0bNNQ0Krv3s+VTNASKHhrahojzWwpnHUJA/vEowRl9fpeTTyBfTuHHIzrSO8xSp/mZ/KEusHUao9ZhQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796625553; x=1797230353; i=markus.elfring@web.de;
	bh=uz5QjmAIwRxBHlvNVCLVM2Rj6oZwAvMpojdAsDmnB4k=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=X9zr/LtQPa/gasXBoZ90ho4wOaarJ5Woe4TOgQs38e0aLaMQ3m6RwQKUX1J2I+K7
	 kaSz41Z9BSiuvSmRhwV2lQ8+TYKvjf1f96f1/jGbOcgaw5Jq0AM2GwijWeW8BFTZK
	 StpDpWWczxoy2oSP9TZbiLUim9yMJZTAZySSW6/HXh3pVlOpy53GB/2zob7Acsdmy
	 ODR24RpECivw3oC8jBLWls0X1i9FYIGNWdg4+NCXUYfpdBiUd/tu1SXiuLTIfKko9
	 P6uR5FxLCrL7l5UM3lQbjZUuIwuL2uFH4bCe3hoqyDQnteZ2yX2Pu16I3v6/sQzDn
	 h8BWcKHy7grD0FT84w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MKM5t-1xsosY1txn-00YMWW; Mon, 07
 Dec 2026 07:39:13 +0100
Message-ID: <82937e33-6051-48c7-8fdb-5a20c2549b96@web.de>
Date: Mon, 7 Dec 2026 07:38:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fil Dunsky <filipp.dunsky@gmail.com>, linux-mtd@lists.infradead.org,
 devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Richard Weinberger <richard@nod.at>,
 Rob Herring <robh@kernel.org>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: LKML <linux-kernel@vger.kernel.org>
References: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
Subject: Re: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
X-Provags-ID: V03:K1:O+obauZIa2Q7Kq1yfXDuvzhMkFdzYDQSXDZYxokuWQYZ61gbcMZ
 tvPm4tbxw/4vot8zAKWFevLrv32iu8rgtKanTSAo0QsgpPG7rje1ORsd6Q1KtrbgSCysqz+
 U0yfXAicBC5nBH6L2XmkmGo3fzga2c1hNzBoIO4jdFF2p+aXzMKdKU4nc98w5elvI0v9s/v
 Fr76vhJf3hH6sJYu5F+/Q==
UI-OutboundReport: notjunk:1;M01:P0:Hdey1yjXxaQ=;2O6n4XANpvyFxeHXKD0CtFzyTl4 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 M/AUGIObF1W4JooH+cRyw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223918_675962_DBCE3302 
X-CRM114-Status: UNSURE (   7.10  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

4oCmCj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvY3M3NTJ4X25hbmQuYwo+IEBAIC0wLDAg
KzEsNzY2IEBACuKApgo+ICtzdGF0aWMgaW50IGNzNzUyeF9uYW5kX3Byb2JlKHN0cnVjdCBwbGF0
Zm9ybV9kZXZpY2UgKnBkZXYpCj4gK3sK4oCmCj4gKwlzdHJ1Y3QgZGV2aWNlX25vZGUgKmZsYXNo
IF9fZnJlZShkZXZpY2Vfbm9kZSkgPSBOVUxMOwo+ICsKPiArCWlmIChvZl9nZXRfYXZhaWxhYmxl
X2NoaWxkX2NvdW50KGRldi0+b2Zfbm9kZSkgIT0gMSkKPiArCQlyZXR1cm4gZGV2X2Vycl9wcm9i
ZShkZXYsIC1FT1BOT1RTVVBQLAo+ICsJCQkJICAgICAib25lIGNvbm5lY3RlZCBOQU5EIHRhcmdl
dCBpcyBzdXBwb3J0ZWRcbiIpOwo+ICsJZmxhc2ggPSBvZl9nZXRfbmV4dF9hdmFpbGFibGVfY2hp
bGQoZGV2LT5vZl9ub2RlLCBOVUxMKTsK4oCmCgpJIHN1Z2dlc3QgdG8gcmVkdWNlIHRoZSBzY29w
ZSBhIGJpdCBmb3IgdGhlIGxvY2FsIHZhcmlhYmxlIOKAnGZsYXNo4oCdLgoKUmVnYXJkcywKTWFy
a3VzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
