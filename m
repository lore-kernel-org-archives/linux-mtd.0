Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E161606A689
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 15:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s0aNPPe1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSxKcJbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kx5Q7I+JrfKhKlVnVUA2M3CYva3JNxmxTLFUANz2ITU=; b=s0aNPPe1VFN8OK34yk4qBKoZUV
	7GYu+CowxJlbrYODZKPjgayP8UN9SCVa3/0ypawhQ2uqo1T7lznJKg/lC1ZredQiqeIFNwMGoH20h
	ndldhBpgi/tROjfsTTfOnOeQ92lkBjIS1BHU4UBk2zQ1xHPzF6QBkGU6sZpSTEyIxvUR0MSvYQ53u
	BTZet/XxQ2sUTRZOk0RicMokvv1/v1f8crTXngBTOTyNBeFz5cX8RRBI/L57wgOTXTX3rTiLbSsLK
	79aun01PqLXMfnFynoDkGYndX0q6I9tQK7xVJhZujXY3b0uXLUeOtQzExdDNpSkOkt78+cnp/sP/2
	JLTynC3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaZh-000000069Ww-1tQS;
	Mon, 07 Dec 2026 15:24:21 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaZf-000000069Va-0T97
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 15:24:20 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2394072f8f.2
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 07:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657057; x=1797261857; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GhUSREPT/WotYapagTBQdaDHXnsfTf39DahKK2nILxU=;
        b=aSxKcJbRF4OglmyFwXYj4LDOvHdKs2Q/rFAdh6e0z4Ms6iqVFDJh1Jto3wkV0Qeh2s
         wxowcN38jMK29WKZCwYX1lNZxh63ZhJqJN+pFd2tY0vOvd5Qsd2uVy1CxqGVq13uw9Cv
         wNVUX2M1aKGMehzeNhb6AX7b/6n6p412fHPC2+lkDI4FGvrcE+YHVuOffPdvpdRwVB2w
         ZypmS7R34p1KCwIT6AdAFQBfZUeC/s75rRVmoKoIVgfgWpUF6ZBpvyYAFYKSPUdxTpRZ
         SKu1RlermSTNkKZGKwtjoky9XeOgNYLkA/6sKBji7GfSJYj8sSZCOSLR6qYPUwjMGbuq
         L4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657057; x=1797261857;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GhUSREPT/WotYapagTBQdaDHXnsfTf39DahKK2nILxU=;
        b=TPNZNXisoX5mTcntqzWJ/gK7Ndmsd3nlp4v3LjZgyz/e1ox4tSibCkCfSVrdDzyn3T
         Cjb36dC6ELIWODi2E4fz2cdAM+gnTWPnpV9r4ar4JQfTmQziv0YJYA7DvNajxXofH6ej
         eQREqLm1YsaMJKLNkH8+eA6LdTaJFHYqfPEgYIirTwm3bfdPEGNlFSSxjY9kkxYW/bgq
         wjZq+MRHnrT9SkJkiO+SLC3oTqGJeCdIiuZJOfk09uJLhXQqInX+j/bVOQozMERqXkme
         YD0QIMu8/EPY1xZH6hUQ9a2dFX2/c1ZH8n0OT9mKrqBk/P3ayPHVoBkPX1Pc1e8pfzz5
         mtxQ==
X-Gm-Message-State: AB4q+uH/cm1OKgp9rHI0k/MclmNcODJo3BJ19lIEyblPL6/Ig4mP+lGQ
	V0RAQVr54N83maQdChaB692xZ85kuKXUG56ZkeRTvOcHw0XUzdZ9yCRZS08PrQ==
X-Gm-Gg: AZFdTZdc43QC53JvOu9PBohvZ0AI7DswtsJfJyiQfE8191CLo+hSDEfDsyVIbYeoToT
	1siWWdtwILuDwwO7dmG6PQDl2WP0lWEJPAacNhlugxnx0uV0W3sZevoHwkHKTeW3Oi2HTEUtM91
	2hmFqW3dxCiC+y5AInJ0sKYFMEl0+gcuHvGmLDnkxjDPNw6gCKtZJS2PBbEEah+TahQ34kiVlA5
	qzEHUtX89klglqXvkCiJW9+LDGG80Z1Gd0NotBIVG47OsKD0T+Dca9O4JVr0eOSxwI/qmSmrErU
	n80ud7gGsZCDfkPNoCZq75+rr5kTFnRRBbVBFJWIjKk7zKrs1n0xAuVmvrLM8jkcA9MFamnd+Zh
	jMdNE52GUQ9x1u11PXjJ/0Ohaak0p1M6msQZMlN0G+/G3TOv5uiAu/xDGxgXmwRegF7H/oGw1Zy
	x2UedXuN4i7yyhOLHMuT1G3FSki9DpeTrbdscvuhYX4Gel0Y5XbLW1gXybRlTJWCZ81fUarX3/b
	4wxookhP8eGBcCR5ku48EfI/cH0+AmwpeKBtMxIPmJZBjnUy+C/ZtjN5fmfx3AvC45tDAEReWLi
	L1ZxN6wX9R9dHxqDgp2ZMK12aX/wGi12Y+w5bBXwAPAH76cdEzAsZfThCAY=
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4d1e8dbd2efmr20836234f8f.13.1796657056438;
        Mon, 07 Dec 2026 07:24:16 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm19329205f8f.1.2026.12.07.07.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:24:15 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 07 Dec 2026 16:24:06 +0100
Subject: [PATCH] mtd: spinand: don't refer to the STATUS_READY bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-spinand-drop-status_ready-v1-1-e607ec3a3e0c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQqDMAyA4VeRnA2kPTjxVWRIaLOZSy2JE4f47
 is7fof/v8DFVBym7gKTQ1230hD6DtLK5S2ouRkixSFEeqBXLVwyZtsq+s77xxcTzl9MJDSwjJR
 igNZXk5ee//f8vO8ffQicSWsAAAA=
X-Change-ID: 20261207-spinand-drop-status_ready-c0e06ae80c21
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072419_171604_C9FC8FA1 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The spinand_wait() function checks whether the STATUS_BUSY bit is set in
the status register, however an internal comment and the kerneldoc of the
function refers to the STATUS_READY bit, which is not defined anywhere.

Update both the doc and the comment to reference to the STATUS_BUSY bit.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 drivers/mtd/nand/spi/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index df199457fc41b..8f656805bceb8 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -672,7 +672,7 @@ static int spinand_erase_op(struct spinand_device *spinand,
  * @s: the pointer to variable to store the value of REG_STATUS
  *
  * This function polls a status register (REG_STATUS) and returns when
- * the STATUS_READY bit is 0 or when the timeout has expired.
+ * the STATUS_BUSY bit is 0 or when the timeout has expired.
  *
  * Return: 0 on success, a negative error code otherwise.
  */
@@ -696,7 +696,7 @@ int spinand_wait(struct spinand_device *spinand, unsigned long initial_delay_us,
 		goto out;
 
 	/*
-	 * Extra read, just in case the STATUS_READY bit has changed
+	 * Extra read, just in case the STATUS_BUSY bit has changed
 	 * since our last check
 	 */
 	ret = spinand_read_status(spinand, &status);

---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
change-id: 20261207-spinand-drop-status_ready-c0e06ae80c21

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
