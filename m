Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13EF606A333
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 06:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hkyeDjis;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBemOVBB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lSQDoWXj/mkWz6T2ZT2wDPBssdj/J4OnCc6v+Z2/EFY=; b=hkyeDjisV49wATx8pkHRm+6Cde
	Go1osuwnPDKsZVQy6/LTxFS+v4levTqh8zzdZzZbtWwdFcNsWCGApi0N15tgpVBFp4BBXo7Eo5a+X
	NDnsi65CL84zlIenQx+V7uhL46RLGsjfufHix2kUANOmsddqQIiuOPwLkBl2O2jTrLoo9zxgHgs8q
	V7RvG4cL3rfySX83ditT+T5YZIwC4rwtQZS0GQ3cGMHhqzV2l187jXf7nuCjGcNZ5VADOfsWYaaQ6
	eRcHA1z/dLl4miNCufSXmN+dqeqeirheVWrkZZ9V1QtQvYFY7PNFRjVWAUyvSRXA0+0lqOhlGRhAY
	ZYJuFpjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xft07-00000009nrN-1q5B;
	Tue, 22 Dec 2026 06:05:31 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfszx-00000009nof-1nMW
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 06:05:22 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f596345d15so2663805ad.1
        for <linux-mtd@lists.infradead.org>; Mon, 21 Dec 2026 22:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797919520; x=1798524320; darn=lists.infradead.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bO6eoO0eHnzwou2bFf8qbaJkPPIJO/uTVfq093EwRDQ=;
        b=aBemOVBBhChvA/LIHuSH4ezZOAiYcla67wBGAlY9rXqyhQlfM5ko5rJ2EjNTGu2EA6
         Ag3oh1K5zKZ1cIR9s6C4mBNERplP4X+H9FpRMg01JRyy+IRas6iSaVbN/WpILvANw5Wy
         3ggMlqnjiDCF7QtuSj2wG/tkPliO02kBbPwBXmEv0aNZ11JlT0DTguI9TPt7HgKzuJfF
         AmecGPvs6kkqQ90bStEK7Txo9LyL0XY5bAjLPZ7ng8kQXOq3Od11ytsh9ffgOwHmYFeY
         LKshN7HuYF+NXNHUaMv72PZAY8P0i7/CPr2tjKdDYCW4F95syd6PA0NpR1p/u8/FzaSA
         IUXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797919520; x=1798524320;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bO6eoO0eHnzwou2bFf8qbaJkPPIJO/uTVfq093EwRDQ=;
        b=S6jAWaS3TyJrzhspcU3z4JdnW74tuKh/u2VLhZPggbA9A6HHCDDXg2KZjT+o0QzCwo
         v8gaN83sZxOeU4lJnyOEziBkcJUTQV8TBtjDDyoe1KJRhiLBpszFB7XRDqHxUgEOJeve
         lYT8EcAxEYlZnUD8fVApCpNYQilhNo4kSHm+qbv62jm6g+MwfUeDz5hc4S0L8FuePt9W
         wudaSLKF1d7ZwrdQfb+o3CAidqF4i/6iZ0bwDY2QC6iaE7JyNDyEkM/u79iYhrU8MAsY
         NfGpgVLC2MWipG26oZfGHtq9f9VXHkb8I/Sjc8f6Fj4zn+8Bo/LPetHuGoEUkbRB16M8
         7cqg==
X-Forwarded-Encrypted: i=1; AL+hErGfb2pGkWurRplROO9DEm+jCyXtwIGtUzOAt8d8HiL5qlDbhRX4nKc+I8KnDqvVAuwUtbXFZy6+D2k=@lists.infradead.org
X-Gm-Message-State: AB4q+uF/uEy1LLFHXCo5bRK8AjB24aipiAE6rpa8592XZKoz2XHM/XYT
	IT2YAHyS3DMsA6IVgNeDJTCxlpgNEqaDq84ns+cTtgc3Hw+scP7TkaPf
X-Gm-Gg: AZFdTZdwicIYS4hqEBD+u/ey7OZTWedl5muK+MvoWRpzVIvt2i5sf0cgcTOEdBBCaRx
	sFpC5uNs2l3AVA6IiOrC0OUNIrzbgVN6PtULsAUHBCfGItRDvi24N47tBIDCkveD+62pbEHlKor
	3cbZQtWlsk3CTT5oaHDOuPEYjAuA0r2nSV8FVRR8zBc6aOojr7+wF+1Pdm0e1wt76KIcmwfi6OS
	cxztgbh6SrEtbp017Bcs+VvBgu+ZlMGDHYNElnR9EGs2Tq7GoxVbx1qF9rglfVj6CzCCo61ihf7
	2apQSq/XNzpahxqJUetYtzocuV96FHI2/NpQ2wXthAuitpO9xwVaWCDPzsMycOo7WrrhAzAfwde
	5jITXGqVHbaEd0nPzHT6deMHO4m7JAzay4Y5l53IaUqszYmCJe9cKRj3hEVdu4UMpU9PxCj4C/f
	zJEjqjKQ/7v82e/fT8WaISp0OjN23rIdWr67drL79nl7CfxiWdzsYAmhgEZXioqs6CJdINLd9eT
	giCG8vX55pRf7d6R813bRBISeoKmyZ3/Wwyr0cfHHb2d6a2lCCup7fVvjlIlqekZv4y8aqcRBbn
	B76zY414j3oGpyZB7zWSY/GtJecTw46vtEn7+2OnS2YkjxM/O5OSHdY=
X-Received: by 2002:a17:902:cec9:b0:2f7:43a6:41e0 with SMTP id d9443c01a7336-2f77236e366mr9699445ad.48.1797919519917;
        Mon, 21 Dec 2026 22:05:19 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19d09asm61071415ad.7.2026.12.21.22.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:05:19 -0800 (PST)
Date: Tue, 22 Dec 2026 14:05:14 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH v3 0/9] mtd: spi-nor: Fix SWP SR1 WEL handling and add
 GD25/GD55 flashes
Message-ID: <bb21f4a4dc2d44bf910dbcf8a13460a2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_220521_472355_CAA6363A 
X-CRM114-Status: UNSURE (   9.78  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UGF0Y2ggMSBmaXhlcyBhIGZhbHNlIC1FSU8gaW4gc3dwLmMgd2hlbiB1bmxvY2tpbmcgYSBmbGFz
aCB3aG9zZSBXRUwgYml0CnJlbWFpbnMgc2V0IGFmdGVyIGEgcmVqZWN0ZWQgZXJhc2UvcHJvZ3Jh
bSBvbiBhIHByb3RlY3RlZCByZWdpb246IFdSU1IKY2xlYXJzIFdFTCBvbiBjb21wbGV0aW9uLCBj
YXVzaW5nIHRoZSByZWFkYmFjayBjaGVjayB0byBtaXNtYXRjaCB1bmxlc3MKU1JfV0lQIHwgU1Jf
V0VMIGFyZSBtYXNrZWQgb3V0IHdoZW4gcmVhZGluZyBTUjEuCgpQYXRjaGVzIDItOSBhZGQgZmxh
c2hfaW5mbyBlbnRyaWVzIGZvciA4IEdpZ2FEZXZpY2UgR0QyNS9HRDU1IHNlcmllcwpmbGFzaGVz
ICgzLjNWIGFuZCAxLjhWKSB3aXRoIDQtYml0IEJQIGFuZCBiaXQtNiBUb3AvQm90dG9tIHByb3Rl
Y3Rpb24sCnJlbHlpbmcgb24gU0ZEUCBmb3IgdGhlIHJlbWFpbmluZyBwYXJhbWV0ZXJzOgogIEdE
MjVCNTEyTUYsIEdENTVCMDFHRiwgR0Q1NUIwMkdGLCBHRDU1RjAxR0YgKDMuM1YpLAogIEdEMjVM
QjUxMk1GLCBHRDU1TEIwMUdGLCBHRDU1TEIwMkdGLCBHRDU1TEYwMUdGICgxLjhWKS4KCkFsbCA0
IDEuOFYgZmxhc2hlcyBoYXZlIGJlZW4gcmUtdGVzdGVkIGVuZC10by1lbmQgb24gQVNQRUVEIEFT
VDI3MDAgRVZCCmF0IDUwIE1IeiAoImFzcGVlZCxhc3QyNzAwLWZtYyIpIHdpdGggdjMsIHZlcmlm
eWluZyBTUjIgcmVhZCAoMHgzNSksCkhBU19TUjJfQ01QX0JJVDYsIENNUD0xIGNvbXBsZW1lbnQg
bG9ja2luZy91bmxvY2tpbmcsIFNSMi5RRQpwcmVzZXJ2YXRpb24gYWZ0ZXIgU1dQIG9wZXJhdGlv
bnMsIGFuZCBQYXRjaCAxIHNpbmdsZS10cnkgdW5sb2NrLiBUaGUgNAozLjNWIGZsYXNoZXMgaGF2
ZSBubyBmdW5jdGlvbmFsIGNvZGUgY2hhbmdlcyBzaW5jZSB2MiAoZG9jdW1lbnRhdGlvbiBhbmQK
Y29tbWVudCB1cGRhdGVzIG9ubHkpLgoKQ2hhbmdlcyBpbiB2MzoKICAtIFBhdGNoZXMgMi01ICgz
LjNWKTogRG9jdW1lbnQgaW4gY29tbWVudHMgYW5kIGNvbW1pdCBtZXNzYWdlcyB3aHkKICAgIFNQ
SV9OT1JfSEFTX0NNUCBpcyBpbnRlbnRpb25hbGx5IG5vdCBzZXQg4oCUIHBlciB0aGUgZGF0YXNo
ZWV0cywgQ01QCiAgICByZXNpZGVzIGluIFNSMyBiaXQgMyAoUzE5KSB3aGlsZSBTUjIgYml0IDYg
KFMxNCkgaXMgU1JQMS4KICAtIFBhdGNoZXMgNi05ICgxLjhWKTogQWRkIGdpZ2FkZXZpY2VfcmVh
ZF9zcjJfZml4dXBzCiAgICAoZ2lnYWRldmljZV9yZWFkX3NyMl9sYXRlX2luaXQoKSkgdG8gcmVz
dG9yZQogICAgcGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyID0gU1BJTk9SX09QX1JEQ1IgKDM1aCkg
YWZ0ZXIgQkZQVCBEV09SRCAxNQogICAgUUVSPTAwMWIgcGFyc2luZyBjbGVhcnMgaXQsIHByZXZl
bnRpbmcgMi1ieXRlIFdSU1IgKDAxaCkgZnJvbQogICAgY2xvYmJlcmluZyBub24tdm9sYXRpbGUg
U1IyIGJpdHMgKENNUCBhdCBTMTQsIFNSUDEgYXQgUzgpLgogIC0gUGF0Y2hlcyA2LTkgKDEuOFYp
OiBFbmFibGUgU1BJX05PUl9IQVNfQ01QIHNpbmNlIENNUCBpcyBhdCBTUjIgYml0IDYKICAgIChT
MTQpIG9uIGFsbCBmb3VyIDEuOFYgcGFydHMsIGFuZCByZS1jYXB0dXJlIGFsbCBmb3VyIDEuOFYg
aGFyZHdhcmUKICAgIHRlc3QgbG9ncyB3aXRoIENNUCBjb21wbGVtZW50LWxvY2sgYW5kIFNSMi5R
RSBwcmVzZXJ2YXRpb24gY2hlY2tzLgogIC0gUmViYXNlIHNlcmllcyBvbnRvIGxhdGVzdCBzcGkt
bm9yL25leHQgKGRlZDhiZTc2YzBmYSkuCgpDaGFuZ2VzIGluIHYyOgogIC0gUGF0Y2ggMTogQWRk
IEZpeGVzOiA0MGI3ZDVjY2NjNTkgdGFnLgogIC0gUGF0Y2hlcyAyLTk6IEVuYWJsZSBTUElfTk9S
X0hBU19UQiB8IFNQSV9OT1JfVEJfU1JfQklUNiBzbyBTUjEgYml0IDYKICAgIChCUDQsIFVwcGVy
L0xvd2VyIHNlbGVjdG9yIHdoZW4gQ01QPTApIGlzIG1hbmFnZWQgYnkgc3dwLmMuCiAgLSBQYXRj
aGVzIDYtOTogUGxhY2UgMS44ViBlbnRyaWVzIGFmdGVyIGdkMjVscTEyOGQgKDB4Yzg2MDE4KSB0
bwogICAgcHJlc2VydmUgYXNjZW5kaW5nIEpFREVDIElEIG9yZGVyLgogIC0gUGF0Y2hlcyAyLTk6
IFJlLWNhcHR1cmUgYWxsIDggcGVyLWNoaXAgdGVzdCBsb2dzIHdpdGggUGF0Y2ggMSBhbmQgVEIK
ICAgIGJvdHRvbS1sb2NraW5nIHRlc3RzLgoKVG9vbGluZyAvIEFJIGFzc2lzdGFuY2UgZGlzY2xv
c3VyZSAocGVyIGdlbmVyYXRlZC1jb250ZW50LnJzdCk6CiAgLSBUb29sOiBHaXRIdWIgQ29waWxv
dAogIC0gU2NvcGU6IEFzc2lzdGVkIHdpdGggY29kZSByZXZpZXcgYW5hbHlzaXMsIHRlc3QgYXV0
b21hdGlvbiBzY3JpcHRzLAogICAgYW5kIGNoYW5nZWxvZy9wYXRjaCBmb3JtYXR0aW5nLgogIC0g
VmVyaWZpY2F0aW9uOiBBbGwgcmVnaXN0ZXIgbGF5b3V0cyB3ZXJlIHZlcmlmaWVkIGJ5IHRoZSBh
dXRob3IKICAgIGFnYWluc3QgdGhlIG9mZmljaWFsIEdpZ2FEZXZpY2UgZGF0YXNoZWV0cyBhbmQg
aGFyZHdhcmUtdGVzdGVkIG9uCiAgICBBU1BFRUQgQVNUMjcwMCBFVkIuCgp2MjogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvbGludXgtbXRkLzNmOTBhZDAxNGQ3ZjQyNGU4Yzc4N2JjYmFmM2FhODI1
QGdtYWlsLmNvbS8KdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LW10ZC82Mzc3YjAy
YzY5OGU0MmU5YjFmZmNiOTJkNGQ0YjM2N0BnbWFpbC5jb20vCgpUZW5nIFd1ICg5KToKICBtdGQ6
IHNwaS1ub3I6IHN3cDogQ2xlYXIgdm9sYXRpbGUgV0lQL1dFTCBiaXRzIGJlZm9yZSB3cml0aW5n
IFNSMQogIG10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogQWRkIHN1cHBvcnQgZm9yIGdkMjViNTEy
bWYKICBtdGQ6IHNwaS1ub3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1YjAxZ2YK
ICBtdGQ6IHNwaS1ub3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1YjAyZ2YKICBt
dGQ6IHNwaS1ub3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1ZjAxZ2YKICBtdGQ6
IHNwaS1ub3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDI1bGI1MTJtZgogIG10ZDog
c3BpLW5vcjogZ2lnYWRldmljZTogQWRkIHN1cHBvcnQgZm9yIGdkNTVsYjAxZ2YKICBtdGQ6IHNw
aS1ub3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1bGIwMmdmCiAgbXRkOiBzcGkt
bm9yOiBnaWdhZGV2aWNlOiBBZGQgc3VwcG9ydCBmb3IgZ2Q1NWxmMDFnZgoKIGRyaXZlcnMvbXRk
L3NwaS1ub3IvZ2lnYWRldmljZS5jIHwgNjggKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysKIGRyaXZlcnMvbXRkL3NwaS1ub3Ivc3dwLmMgICAgICAgIHwgIDkgKysrKysKIDIgZmlsZXMg
Y2hhbmdlZCwgNzcgaW5zZXJ0aW9ucygrKQoKCmJhc2UtY29tbWl0OiBkZWQ4YmU3NmMwZmE5ZWMy
NmZmYTAzZThkYTI3YzBmNjBmMGM4YzFhCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24g
bWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtbXRkLwo=
