Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D2B606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q3Ay8wfj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnxISmSt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BH9m1Bq/c3zc7fyOXxkCi/CWIUQS/Z7O9qgCN+vXSDI=; b=q3Ay8wfjPGZGRC1wIUTPOa2xvT
	1mPpyAIHxACjOEKCVeCJQbDE619m2Efea/17hwliwGJUkMbMg8+J3xnBm4kTiBLUoTkfCQRHsHbED
	nLY8HNYAm5itkNZEzd5wbS9KpbxiSx9Fuy9pM8cjd54MScAkjEohOGQli+FeP+mVwKR8JS3CPulCR
	zpBbAu/xSZaxrig2K3Xz2UCI/mMQCXnPjC8KjUKPyNTNKSerAdZyMRo158Eu19W65WuzGwlprYDws
	82PtuR49OkV61wXqE/QqTAZj/qkbLlS9f75pjQCrie89NOxfQ34XId3P93D4QZSd6srnebUZwZmgO
	3Ma5xosg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctY-0000000Ev6L-3b7m;
	Thu, 10 Dec 2026 12:05:08 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctW-0000000Ev3J-0q7K
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:07 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3874d36674dso219731eec.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 04:05:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904303; cv=none;
        d=google.com; s=arc-20260327;
        b=X6ilDEwuzWnmy4WjUA5cAFcUCxdKNWKOCsG/OF9s9rpM/dWV+DkkvbM/4BfwfUWMwK
         qh257IUe4eziVE1rIuDqPcMhJYnA5ylhUyOfCEQSgvzpxmQkJwyxV/wdjsyjTqjGpVPP
         akgf8E4SFT/HMdGcgeY2Js28IAnCo49zOeROpCFez0eOgbHz5zQESkQZYZVgQLSWQgIk
         vmgV5VpoB1rmdjpLYfBoCZbQnjyJ5DTa7J8jmERpgEwGvjOlgGFPA6PbJWZK/mSAZsBl
         czTekZ3bDXjLOsBFdD1B/prY6vBAVmhA8DM22gNmt3gByFLjqzA+zv5s9hyhqhn9bDLf
         hlYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
        fh=ZGgo0S0BXA+zKqU5bQRqyxnqIPzGuVd02AwZtw3SFbk=;
        b=OktaBztWpVmMYmgZqijGikjRrFIl9nmvHi/yfec/hvgE/8NBLE/XF/jUMrBulnB4x4
         ry6Wq799asto5NqBmUJWcPtYpam0zucsupzObmGZOzy21EvjNlXfM5qzcGGY6JWp9NVc
         SA950L5qryZ0S8vLPyVuaxN7+pD36LJW2yV8Wd0ZkCG2HWu7ZZtI5QfhiHZH9hXunU5u
         W27RB8N87+ROXZc+LlD8r0K6nhAjL468u6pqteTxOyuRbUSLwAMcRWe5/79d0YMMrVJV
         tI4dMVbPbnZJun8txF9EnbGFUqe/1/9F0nBnSkKBYac5J+NawnLHeKe9RMcLiElXMApx
         TIuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904303; x=1797509103; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
        b=mnxISmStwuchMOm3ZtYGY8nu4ueZA5aDzlXUBKO/Jbqq/IFVWbwFbXaeBHJ5MokxoU
         mE3dTKrdEvpnHHZ1nRBSFEQjAf1f1dU2G+O0pUKwlZtFz/JIbEqtJFn53YA0LbffkUNa
         Q6pSBhxOTS2ebzjyOdUf2cuaBxBwB5jLDV6+DMde2s+lqf8PqGacN+vWsE153roR1QVi
         nR4ki9yyDO4oNp6BpcSOZYAgqm+bBS1EViqbIw0cHoYzTxB0DsV16c9GmX2HQ4+IlJF/
         j++mBSYOaDEJ7e0VtPznyd7hjKmWu8+v6F117xtiaeuONdLHlRj7cplOAyYud7NXBywm
         DAqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904303; x=1797509103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AH5qI+nF7AjuIxv7ekehp3tOo/d2IJpiXGLgAFXMRnI=;
        b=XAqlpk+zIQpDsvcTxAQ+YEBbQ6jP+DqOiALee6MiLSovzfS1v3XXqk9vws2tbpucIB
         Sn4IlA/vfjqAfvrzP+DfHZ7dXRkyZL7XPdmSKQEcLCG+ipObdhGxIoOBEbE7x82sejRI
         mgLwghzTsX64qK/gwnt3hlOAbzG3VdstHQB9Gq81tp70nAcXfAB6xHXs0Rt/5CxbPRGv
         7ExY/z4AeU6vL2msc/92psMNMOay3ArKqD/XXNN/i6i5uMwSQPtqH3FacyWQdG+DnR9P
         rQBMcBrgNuG0BzHw2zO4z0B8+knxOUfw9Nenqo+BEQrUldixerQfHdEffwlt4RAqf+qR
         QTvQ==
X-Forwarded-Encrypted: i=1; AL+hErGSibjrCivxqFvLtAuZMJt3lPmf9rWnFV91Aly2u+t2d1kzEuL4s92gGdj/4REy/HT7Hs4TZjBVaH0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGnXEyC1jEFf89LrdQG9eTFxDuUxARWR6eP4UC+3sEmJorPC8wi
	i0gILO4Tv77a5elb9adXX+xibGW2DN7QArIPVJdtPQVdyIsKfAABoN76WE0DKnZp4i7V4meRHpC
	esuyToLol2DoUCtztcZXyT/w9C8FZxPE=
X-Gm-Gg: AZFdTZcgioZTkkTKMEnh8eZKlCKBdxan6I/TWwCkbg29b9mIpFmYLlhh6arTx6O5uUw
	kKEI+zxWkpUhzBpG9ReUuFK+aoQ7Y53MHqOuAvfh6e3ZDqqMV19r0dwMYacojIpfG0O6uqz0YuX
	K10hTtTWD6ilw4pJ5sKr9+u4TC7HXxQRfShWxrZKHzajZWpq54Mm7eN8v1qaEDDI9ZqHIQ2wtpX
	6eRUQ783Lh6FWs+GH+TOwnMhr5FK6UOGrq9fZg1OSx2jeD7k/853B8kMjdTS+X4hj0v0OQrVbbD
	EyX6HwPNmdEyql8W5NGjpl8h2QXTne9TOF0RsBoXQo1DLZhOMwrDNgeYiKL2AsaQ/+87eAwqKI3
	WRdvoc7ORL/4iVuUI4xl0fQwGfl3XM0o6kap8Yn7rs1POWyF+NgT2pQKIBJ7E/iK98Tkyl3DebP
	C7TieEhcMT+oo3tSejtsYz6VM=
X-Received: by 2002:a05:7300:f897:b0:386:a698:6755 with SMTP id
 5a478bee46e88-389c33c166fmr6318144eec.0.1796904303358; Thu, 10 Dec 2026
 04:05:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
 <MA9PR03MB6724385A7275912DAC333B1EB4934B2@MA9PR03MB672438.eurprd03.prod.outlook.com>
 <874iculnw7.fsf@bootlin.com>
In-Reply-To: <874iculnw7.fsf@bootlin.com>
From: "Naresh G. Solanki" <naresh.solanki.2011@gmail.com>
Date: Thu, 10 Dec 2026 17:34:50 +0530
X-Gm-Features: Aa3M54qtvc1s6NdNBw2tuaYIBSbo9gEJ-h4jpXSvuQk7db5Y4iAanb5VcxI1fw4
Message-ID: <CAB-+3=DkEqJHZ2LPMJ78f9xwdC690rT_UjzC2-UC5o1E_ZmUCw@mail.gmail.com>
Subject: Re: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to s25fl064k
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro.Kuwano@infineon.com, pratyush@kernel.org, mwalle@kernel.org, 
	richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_040506_246343_8368508C 
X-CRM114-Status: GOOD (  28.35  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVGFrYWhpcm8sIE1pcXVlbCwKClRoYW5rcyBmb3IgdGhlIHJldmlld3MuCgpPbiBUaHUsIERl
YyAzLCAyMDI2IGF0IDI6NTLigK9QTSBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3Rs
aW4uY29tPiB3cm90ZToKPgo+IE9uIDAzLzEyLzIwMjYgYXQgMDY6NDA6NDAgR01ULCA8VGFrYWhp
cm8uS3V3YW5vQGluZmluZW9uLmNvbT4gd3JvdGU6Cj4KPiA+IEhpLAo+ID4KPiA+PiBUaGUgczI1
ZmwwNjRrIGVudHJ5IGFsc28gbWF0Y2hlcyB0aGUgV2luYm9uZCBXMjVRNjQsIHdoaWNoIGhhcyB0
aGUgc2FtZQo+ID4+IElELiBCb3RoIHByb3RlY3QgYmxvY2tzIHdpdGggdGhlIEJQMC0yIGFuZCBU
QiBiaXRzIG9mIHRoZSBzdGF0dXMKPiA+PiByZWdpc3Rlci4gQ29tbWl0IDNiMWZiYTc0MzA2YiAo
Im10ZDogc3BpLW5vcjogd2luYm9uZDogVzI1UTY0SlYtUS9OOgo+ID4+IEZpbGwgbG9ja2luZyBp
bmZvcm1hdGlvbiIpIHNldCBTUElfTk9SX0hBU19MT0NLIGFuZCBTUElfTk9SX0hBU19UQiBvbgo+
ID4+IHRoZSB3aW5ib25kIHcyNXE2NCBlbnRyeSwgYnV0IHRoYXQgZW50cnkgaXMgbmV2ZXIgdXNl
ZCBmb3IgdGhpcyBJRCwgYXMKPiA+PiB0aGUgc3BhbnNpb24gdGFibGUgaXMgc2VhcmNoZWQgZmly
c3QuIFNldCBib3RoIGZsYWdzIG9uIHRoZSBzMjVmbDA2NGsKPiA+PiBlbnRyeSB0b28uCj4gPgo+
ID4gV2h5IGRvbid0IHdlIHJlbW92ZSB0aGUgcmVkdW5kYW50IGVudHJ5Pwo+ID4gV2UgbmVlZCB0
byBrZWVwICJzMjVmbDA2NGsiIG5hbWUgYXMgaXQgaXMgaW4gc3BpX25vcl9kZXZfaWRzW10uCj4g
Pgo+ID4+Cj4gPj4gV2l0aG91dCBTUElfTk9SX0hBU19MT0NLIHRoZSBibG9jayBwcm90ZWN0aW9u
IGlzIG5ldmVyIGNsZWFyZWQsIHNvIG9uIGEKPiA+PiBXMjVRNjQgdGhhdCBzaGlwcyBmdWxseSBw
cm90ZWN0ZWQsIGVyYXNlcyBhbmQgd3JpdGVzIHNpbGVudGx5IGZhaWwuCj4gPj4KPiA+PiBTaWdu
ZWQtb2ZmLWJ5OiBOYXJlc2ggU29sYW5raSA8bmFyZXNoLnNvbGFua2kuMjAxMUBnbWFpbC5jb20+
Cj4KPiBZZXMsIHRoYXQgaXMgdHJ1ZSBhbmQgSSBkb2N1bWVudGVkIGl0IGluIG15IHByZXZpb3Vz
IHNlcmllcy4gSSBhY3R1YWxseQo+IGNvbW1lbnRlZCBvdXQgdGhlIFNwYW5zaW9uIHBhcnQgZm9y
IHRoZSB0ZXN0cyBJIGNvbmR1Y3RlZCBvdGhlcndpc2UgdGhhdAo+IGVudHJ5IHdhcyBpbmRlZWQg
cGlja2VkLXVwIGluc3RlYWQuIEkgZm91bmQgbm8gdGltZSB0byBjb3ZlciB0aGlzCj4gcHJvYmxl
bSB5ZXQuCkknbGwgZG8gdGhhdCBpbiB2MjogcmVtb3ZlIHRoZSBzMjVmbDA2NGsgZW50cnkgZnJv
bSBzcGFuc2lvbl9ub3JfcGFydHNbXQpzbyB0aGF0IGVmNDAxNyBtYXRjaGVzIHRoZSB3aW5ib25k
IHcyNXE2NCBlbnRyeSwgYW5kIGtlZXAgInMyNWZsMDY0ayIgaW4Kc3BpX25vcl9kZXZfaWRzW10u
IERUcyB0aGF0IHVzZSB0aGUgbmFtZSB3aXRob3V0ICJqZWRlYyxzcGktbm9yIiwgbGlrZQpsczEw
MjFhLXR3ci5kdHMsIGtlZXAgcHJvYmluZzogc3BpX25vcl9tYXRjaF9uYW1lKCkgdGhlbiBmaW5k
cyBubwplbnRyeSwgYW5kIHNwaV9ub3JfZ2V0X2ZsYXNoX2luZm8oKSBmYWxscyBiYWNrIHRvIHRo
ZSBKRURFQyBJRCwgd2hpY2gKcGlja3MgdzI1cTY0Lgo+Cj4gPj4gQEAgLTEwNjUsNiArMTA2NSw3
IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZmxhc2hfaW5mbyBzcGFuc2lvbl9ub3JfcGFydHNbXSA9
IHsKPiA+PiAgICAgICAgICAgICAgICAgLmlkID0gU05PUl9JRCgweGVmLCAweDQwLCAweDE3KSwK
PiA+PiAgICAgICAgICAgICAgICAgLm5hbWUgPSAiczI1ZmwwNjRrIiwKPiA+PiAgICAgICAgICAg
ICAgICAgLnNpemUgPSBTWl84TSwKPiA+PiArICAgICAgICAgICAgICAgLmZsYWdzID0gU1BJX05P
Ul9IQVNfTE9DSyB8IFNQSV9OT1JfSEFTX1RCLAo+ID4KPiA+IERvIHdlIGFsc28gbmVlZCB0byBh
ZGQgSEFTX0NNUCBhbmQgUVVBRF9QUD8KPgo+IEkgZG9uJ3QgdGhpbmsgdGhlIFNwYW5zaW9uIGVu
dHJ5IHN1cHBvcnRzIENNUC4gRm9yIFF1YWQgUFAsIGl0IGRvZXMgbm90Cj4gbWF0dGVyIG11Y2gg
c2luY2UgdGhlIGV4dHJhIGdhaW4gaXMgc21hbGwuCkFjY29yZGluZyB0byB0aGUgUzI1RkwwNjRL
IGRhdGEgc2hlZXQgWzFdLCBpdCBoYXMgYm90aDoKCi0gRmlndXJlIDYuMjogU3RhdHVzIFJlZ2lz
dGVyLTIgaXMgU1VTLCBDTVAsIExCMywgTEIyLCBMQjEsIChSKSwgUUUsCiAgU1JQMSAoUzE1LVM4
KSwgc28gQ01QIGlzIFMxNCwgYml0IDYgb2YgU1IyLiBTZWN0aW9uIDYuMS42IGRlc2NyaWJlcwog
IGl0LCBhbmQgVGFibGVzIDYuMiBhbmQgNi4zIGdpdmUgdGhlIHByb3RlY3RlZCBhcmVhcyBmb3Ig
Q01QPTAgYW5kCiAgQ01QPTEuCi0gRmlndXJlIDYuMTogU3RhdHVzIFJlZ2lzdGVyLTEgaGFzIEJQ
MC0yIGluIFMyLVM0LCBUQiBpbiBTNSBhbmQgU0VDCiAgaW4gUzYuCi0gU2VjdGlvbiA3LjE4OiBR
dWFkIFBhZ2UgUHJvZ3JhbSAoMzJoKS4KLSBUYWJsZXMgNy4xIGFuZCA3LjI6IG1hbnVmYWN0dXJl
ciBJRCBFRmgsIEpFREVDIElEIDQwMTdoLgoKVGhpcyBpcyB0aGUgbGF5b3V0IHRoZSB3MjVxNjQg
ZW50cnkgZGVzY3JpYmVzLCBzbyBpdHMgZmxhZ3MKKFNQSV9OT1JfUVVBRF9QUCB8IFNQSV9OT1Jf
SEFTX0xPQ0sgfCBTUElfTk9SX0hBU19UQiB8IFNQSV9OT1JfSEFTX0NNUCkKYXJlIGNvcnJlY3Qg
Zm9yIHRoZSBTMjVGTDA2NEsgdG9vLCBhbmQgZHJvcHBpbmcgdGhlIHNwYW5zaW9uIGVudHJ5CnNo
b3VsZCBiZSBzYWZlIGZvciBpdCBhcyB3ZWxsLiBUYWthaGlybywgcGxlYXNlIGNvcnJlY3QgbWUg
aWYgYSBsYXRlcgpyZXZpc2lvbiBvZiB0aGUgZGF0YSBzaGVldCBkaWZmZXJzLgoKT24gUXVhZCBQ
UCwgc2VjdGlvbiA3LjE4IGFncmVlcyB3aXRoIE1pcXVlbDogYXQgaGlnaGVyIGNsb2NrIHJhdGVz
IHRoZQpwYWdlIHByb2dyYW0gdGltZSBkb21pbmF0ZXMsIHNvIDMyaCBnYWlucyBsaXR0bGUuCgpP
bmUgdmlzaWJsZSBjaGFuZ2U6IHRoZSBzcGktbm9yIHN5c2ZzIGZpbGVzIHdpbGwgcmVwb3J0IHRo
ZSBwYXJ0IGFzCndpbmJvbmQvdzI1cTY0IGluc3RlYWQgb2Ygc3BhbnNpb24vczI1ZmwwNjRrLiBJ
J2xsIG1lbnRpb24gdGhhdCBpbiB0aGUKdjIgY29tbWl0IG1lc3NhZ2UuCgpbMV0gU3BhbnNpb24g
UzI1RkwwNjRLIGRhdGEgc2hlZXQsIHB1YmxpY2F0aW9uIG51bWJlciBTMjVGTDA2NEtfMDAsCiAg
ICByZXZpc2lvbiAwMywgSnVseSAxMywgMjAxMS4gSSBjb3VsZG4ndCBmaW5kIGl0IG9uIGluZmlu
ZW9uLmNvbTsgYQogICAgY29weSBpcyBsaW5rZWQgZnJvbSBodHRwczovL2R0c2hlZXQuY29tL21v
ZGVsLzMyNTUzOTkKClRoYW5rcywKTmFyZXNoCj4KPiBUaGFua3MsCj4gTWlxdcOobAoKCgotLSAK
QmVzdCByZWdhcmRzLApOYXJlc2ggRy4gU29sYW5raQoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxp
bmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LW10ZC8K
