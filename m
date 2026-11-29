Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2740606A31C
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 17:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GZIFJ+dK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hME1SRBK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uMmOfc7ynWaUkfuUBIsS4WwKG+in9pzw2OU4ABwQ96U=; b=GZIFJ+dKdtL2zoOeW83IxZiszM
	NrwYCM6nDuGOHkpw4o/7ZvoUTN8IjPlP3IvS7kubXzD0lvIyJcqRwzq0Gwh7EW7PceQhZxIzULqHx
	LDNLnzP8yu/vvm6aOA7OHb2nWYVglE9zUvmnXXicgXkfmkCuCtf2slmcJPYnxaAgFKwRH7CXKpHXG
	efsyFsaFmDt3DcmizZtSb/3IJ8H2nSjGnzEjz2JEQQ9isIxaEuolURVGAWx/kMxc38eHwREWSlcLK
	rUgcFDgHTgPN+4ThaPIi8TQ5QymIvimVow0NVZSgFP3WtGhZUG7ZcQFzWgYzwnTmvi8xIBb05f0xO
	BSEOvDXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiTY-00000002I2X-0LTK;
	Sun, 29 Nov 2026 17:14:08 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXiTP-00000002I1n-3pL8
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 17:14:07 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38699cf08dfso12854573eec.1
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 09:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972439; x=1796577239; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2jNpdxtwHtlPtiGPVaZooJ8YiMjFJQammJtl91P+uI=;
        b=hME1SRBKi9ppXI4RNIk4ivVNDu6NnBDdJYCRzLi46qBCHYycYpqDpVTNVRlPUabROY
         1aK8b+QM1P7BvlbcVZGjycl2Bm6+Um+uSGeHgyN4toXXl2IcKVqpESQ0gon+/GzI4uhQ
         F87Ycbbh3ciqDFSK1eV/zT2mpKQmLtZsdi6eEKTOaIWt/UUe0jzZ8u/J+8KmvwF4webZ
         IiLTKKs0JzY2mLVUtW8bF/dDCp3/EHPceC7EWcHoC7kr//Gk2+sZoEbKlKq/4oyMlhBG
         8gAqL/YKjGEzgSyHUHBuYHAj4+xGLOEA1/xQjeZiVNa/XUjSzgbdsX+rX8Ws+seS6JiS
         Gqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972439; x=1796577239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2jNpdxtwHtlPtiGPVaZooJ8YiMjFJQammJtl91P+uI=;
        b=0AvvZJeB9r8XAqPc6liLz1kwHVMuld/9IdN70dMDBhqAtqvciw482qqXKirvG1YATD
         y2icVLE5JUXvXZCRey2nwTyTHf7Kzs2b88TMihh7XARXxVZ7eMEFuwhO7aUAsNtngc5B
         4yAmyE6mQ9SO5aTj+H5bWA7MEmZhgQEAY0x2iT57hrizhjaoqV0mF3BdPpAkZmAm8i46
         vrvYyQmh3EMTXpqoZ6w4UhpvkRBaewOvkm7MuR9tHqQeyto3A8YBjXsCSsYcVtYGJpo6
         C/0aoXPPIKlgm9dwm/HGGqMG5BvMYGdIzOXPGrALAgp6Y9BS6kFlCAdBk0V7qBJsMeM2
         Vohw==
X-Gm-Message-State: APuU4Z9SHDMviBa1B6DUrIXXWsEG4OCmNq1KZHFH3OtvMNtdvIkwP/0k
	OTU1FQzLWSgXKX8REbxeC/2G4nGkxPBrMWTAM21G8jGsQVmGwUMIPRJhAA+EjQ==
X-Gm-Gg: AZFdTZcvFOrXGGMf0fk4dkEGL87YD4QnPwGlGT0R5SjoMQTmbaUTB6FLGz0eSSG0trC
	g3ahUyyGddo/nJbt+VMALTOlLvGQnp6PxjTHhTZ9sf41PkRNr/UnkpITop36l8EKJcszYYZXA1p
	Eer7MNtkqY8m7peilqyUe+e+yKTnl7WxWFNLkWv5bufZ9GLVTR4W/7TKOkZSeWpMLrKpnQiQV6E
	VjfMb7iP8Q/lQc3VddPLNswjgVw3MjFhiTixRctN3Ri3SjmjgdX170zSFhrqq+mJZMkCyJ4MOWX
	80SzoMGv9Iw0ZAW9jZOLfIaJmjh80Rcfuzu/ybwtMFIPp1in6/FwXJIBwSuplFTwwHjtEoE5M8w
	YmAFQcGA277F1y1w3B+lyRXj3BL87laDAuOluAjeWEoJP+9lH+6pwYfsmuDMm9J6MxPtTweqHgk
	O91EuHUg+5VueoH/EKeGcWuqlyUl3xeB282OUz9KwIOyYEdbfoU80j8DoeKIDWQi0ofCMnlHUPK
	Fa4tJ1vXR2wG4O9jhFejAmv4Cn0bnqIYseS4fobREkDmbiDKhH8rV1fcYGenEErnRdx3UeKx1DN
	sRUerZeC9KezX5RlcP0KL3om86WEhUubr++pseF+sZDVLav2FXjq5KLjmrWn9u8Cx937
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr34978135eec.34.1795972438820;
        Sun, 29 Nov 2026 09:13:58 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm103414908eec.24.2026.11.29.09.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:13:58 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: ndfc: clean up the NAND chip if registration fails
Date: Mon, 30 Nov 2026 00:13:53 +0700
Message-Id: <20261129171353.476707-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_091402_989747_91BB8EEB 
X-CRM114-Status: UNSURE (   8.78  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If mtd_device_register() fails in ndfc_chip_init(), the probe fails and
ndfc_remove() never runs, so nothing calls nand_cleanup() for the chip
that nand_scan() set up.

Call nand_cleanup() when mtd_device_register() fails.

Fixes: a808ad3b0d28 ("[MTD] [NAND] ndfc driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/nand/raw/ndfc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/ndfc.c b/drivers/mtd/nand/raw/ndfc.c
index d7b119028a71..9f9d124eb0e5 100644
--- a/drivers/mtd/nand/raw/ndfc.c
+++ b/drivers/mtd/nand/raw/ndfc.c
@@ -174,6 +174,8 @@ static int ndfc_chip_init(struct ndfc_controller *ndfc,
 		goto err;
 
 	ret = mtd_device_register(mtd, NULL, 0);
+	if (ret)
+		nand_cleanup(chip);
 
 err:
 	of_node_put(flash_np);
-- 
2.25.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
