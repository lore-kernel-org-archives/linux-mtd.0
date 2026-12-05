Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF3C606A336
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 06:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C75nY+pf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YVUjHpd1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pF+xu8RV0diwFrNRHvw0ua+urROK0ZhqML2xVx1Yonc=; b=C75nY+pfg2j83Iuc8QCvR2DlKD
	SavzAcxLL429Qa7bJK+wB+Wi2D8oFgdyFMhpu0eqTQw2eGYw/NcHMpUfV2+dNVSMHWt6P3WnEhtBi
	fVebxsDjQME8Ztxno/DxFrIzI28IDYukYbVzkb81bjrkYaPWtCOqSRNi17Z0XqD+Xd0natfiQ5BvY
	aH/nEKl+yGhcTo/7xa5rurpRxY8PuDjWz6aKPKavKc9eJxgRzUwQWVXW1rfU2gau8astdTmXhLB72
	ijVsG0NHTZescTMZn8aXzpsKLkUe7CnglxzNKSTSWPY1ZMPzX7SMN1nxBLMeRl1xRoiQKmPKGesiB
	Vmu4Elwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjeU-000000025wq-1mLI;
	Sat, 05 Dec 2026 06:53:46 +0000
Received: from mail-oa1-x33.google.com ([2001:4860:4864:20::33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjeR-000000025w6-3M8y
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 06:53:45 +0000
Received: by mail-oa1-x33.google.com with SMTP id 586e51a60fabf-4b563403c7eso413579fac.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 22:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453622; x=1797058422; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
        b=YVUjHpd1sGEHOnnIvcUWeauU1kgT4YxgZXCp5FMrDHbOUBeNKOgo7UX7AfUT/VzxF3
         KkRX8jlp/61vwRpR/k6pXibhVpGL8dA4qCMDto1u4cmikJEE+pSbMYGiXJ8fS3kUuUaB
         zFY7aPSXMhGASO1DQgsseDHh8VKC0X+suPh2HmI4ZoNPLVMforQsJrsDqTs+OV6o6COc
         u4bGjtIa9WzYbru2EQo3qH3hir9ZU+3R5S2ioCmtaIEgedquueI/nXK/OTorNSKrgiLQ
         VyoBUGoUws9m3JNRWrybuaVNgE9amYHsc7sKDJsdiEbpeEaa4cWMf6xeU2f7t3r9H9Vg
         9q8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453622; x=1797058422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uy7D8O79FAVoJE5u5LdkXE9GygBfKn9Qll8B0BZOihY=;
        b=qFoGhUo0dhrHy0zYleh/ibih9ufVSNfvYxiw0mDTIABQg29On8bQoOot/s2w7rmuqD
         9sE0Nj0KdiEps+McKvzjWykU+0ElldIR2uSPmvZEOYS/bEwTM0RxxUp2/9th2dFvKfyf
         LWVUPY2BsaM9VIWkap4bZIcD/zOSq5Ez5JCtGJ+aLu9xN5Hobcl4sOEcHYWuN4dbv9Od
         4AmbZ1Q4xfvE5WAVabfd+HrO5Q/Z12zjPeYNtCV9uDIzTmwvAu0FwujJMjNtL45oZj4Z
         hwJgyO3SMe3qWX7ZQyYACVkhtW0KE0kPP8bzVVlJIEE5MPE4LeV6Sci0Rmt6KKjvnnow
         0Q9g==
X-Gm-Message-State: APuU4Z9yWYMSVAAygwvsye4zIFhhyGbQbOmccpoyMgwHpwqU3G3dR4F9
	PYuI2RdL32JBoor22L+QQgxGOnoJcdlk0JrP1Kn+jbwJRAgAQUx7jWvy
X-Gm-Gg: AZFdTZc3xj4IeLmzziWnsjUTR5NzX2+PfRYGnDfEEgmf5yCzjFcnr1pj8DOGoZHNi0s
	RoRGN8nPUdUJ29FgQHdu7XDcu3aCAbumMzvaqDYjFgZwmMIjTVocQ4y1nbf3IN3vFJ41zmVMe7c
	Al3RJ677siu4xT0Ze3utFOHs4lI051c33Tmpv1VLC40RvaRqN93U4vHzydq9ouLkYRQMjSMJuz8
	NHcC8EDw1KW53u8Lvko7j+JOIhmmd6RRoL/KWsvq/rouOfgykXBQrckGOM8UmpsSp2OIYtI0Rqo
	n8Dwu9+a1Z9HphSeGtAmyJO5XxD5v5j4I0Sd6XVlK/UNdYEeDPWeomMrYDY6RT1KZUVq/WC55qS
	FWo2ZktvHX74oJMXKpSuvTk3WlciOcYr+sRLQieAI/UNPF0zeZekClK63Cbi55mrMt8CXftMKiR
	4KOixdIckoHT+0fNVyMf3xQpjr/rF7mMRX269nCteMeWCg53l58vSnXs4AO3UMoKLBtXrS6MRzf
	dtAsoKF45hjFOFPsCY0Zxna2dueKclCheIwt5O/Gtu43bZRecVI6iNO5hNV6TZ8EYmKJywfhUEq
	QIc0vLdTWsTRAZqZsy129BnKwBrgWtzjS+8YOwB3ihLbh2tAxKnQNNmIMQGqN/8V6fajKRrMg6y
	Puji7f8CYBofBk5QxiF8A1lGyx55hm+r/Lje9dPipxlz5Tmq8qr3AWBcVDNUu1Jpzdl61HcFKNz
	esAv8cKoFzfvKnhvNe2HJkWJjEf1AzFq1EiilathAQrmcQewhuppvNx6c=
X-Received: by 2002:a05:6871:73a0:b0:48f:e0f6:c45d with SMTP id 586e51a60fabf-4e3d72daca8mr3489427fac.43.1796453622621;
        Fri, 04 Dec 2026 22:53:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm3049259fac.0.2026.12.04.22.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:53:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
Date: Fri, 04 Dec 2026 23:53:32 -0700
Message-Id: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAxEr1J5jUUSIpC4CmKRj0uNVAclaVWp6
 t1JYOHF88y8HQplpgL3YYdMKxdO0kCfBgiTkxchx8ZglLlqoyyWxc9cMQmJk4gpeRx5o4KrRq2
 iv9hbGK0P0AyfTL+sCR7PP7f5m0Ltyt7wrhD67CRM/TXXeO4ntFU4ji8mXPM4ngAAAA==
X-Change-ID: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Thomas Gleixner <tglx@cruncher.tec.linutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225343_848819_D5BFB666 
X-CRM114-Status: UNSURE (   7.83  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A spare-only read that ends partway through its last page can copy more
bytes than requested. Separately, OneNAND uses low bits of the main
data address to select spare bytes, so a read or write can start at the
wrong position within the spare area.

Limit the last read to the bytes still requested. Take the spare
offset from the OOB request and have the bad-block marker writer pass
its offset there as well.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
James Hilliard (2):
      mtd: onenand: limit the last spare-area read to the remaining bytes
      mtd: onenand: take the spare-area column from the OOB request

 drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++----------------------
 1 file changed, 40 insertions(+), 90 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
