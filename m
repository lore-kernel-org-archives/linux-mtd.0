Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90972606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/e1vtim;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2bD17RO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1mx7sqpNLf9o4t3Q3BSawe9xGtNFppxYSInFTQc8PE=; b=J/e1vtimiM0/PGZ7fKL/S/Zsfw
	xz3avGg3ERwiFxFInELXSr6UUUrWme1A4rtAztz2GjC0etKFAv2PHWHMvWwQVy/aFRnxkFAbgGNav
	3R/AiKpouwuR+lZjgSa3b/szNmoDuFP9aZvwi+3kFLxZxVGjJoHFM1UvdYE3ipG0ZW4dCtfRqHX02
	06uhfa7o32dZD2pCBm3lHrA60Dxx+J7txRsMiZpKm6BKht1/+QA3IA0XhIEuK5SXwbxjRfX6Aft0z
	Aiv/1mOSQni2eAMNYWRrkFQnv71JFrQGowLdTysu95MJZbY49HaZcgFu+ynvqrYWYcTBOIaAo3lrY
	oKwxbJag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDDH-0000000BGdx-0Wpe;
	Wed, 09 Dec 2026 08:39:47 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDCz-0000000BGaa-0857
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:39:45 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1008629b3a.1
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805568; x=1797410368; darn=lists.infradead.org;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T9QgaLomC3M8sHZf1Mp243JG8JMC2dmgT5trNsoKeiw=;
        b=S2bD17ROeoiofJPf+cDBt4zC3QD/hnRHzxp1etUkzPlfjOXcURFKBLDLNBIZud+5Qv
         GtzNeDLnc+pywGgL2xgKqMwuk3reVkomO3DRBXbMkuaJ7/lZXyoHCaxdbOtphk/ASiXN
         kwD9UDd8ilit14UMMoyxnBMNM16sj2kFKxffpbt1I6C3CYjT/z0MSH4VoeM/4xysC2V3
         H6Y0KsZjkaUm/MTLXhyn/KnakjRHhzlD/UozhbIMWCDWi/LLGFnWTx8o5w31oGvOrYI2
         mmU7nlOVViYN9ka6qQIWsgeN9u4qGnsq7OVc5P5lUdDLnBeIZtVyXjbuogyZcSt/eP4B
         vseg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805568; x=1797410368;
        h=references:in-reply-to:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9QgaLomC3M8sHZf1Mp243JG8JMC2dmgT5trNsoKeiw=;
        b=WYR3FKMXqeHcNQs5ijPYKLR01DcWBsCAUI2OPqc2u9N5YD2CXbOAwf6bouBbf6Wjcu
         2MAu4gcodoMkT7f8tYnMLOigo6FBXLG2zVhwht3WxLoDeJAit7DDpfl7hUiv6+iHjXsm
         ucypWge0oSqs6ceJXdqp0sXfOcn3XO1hE2ObH3M5AXiUmjOOA5UhPzB6MdEwAfNaZ8d8
         pouiwPQgB4hR7aVd6YLN8C9vUz3xOAbxvFBvg3/dej6yHr+6h8QmQYXVHq3EceJF5sng
         sve34bc0R/cav89/7aBiF3aQdIdhxU3xRnzzzFe7QVsFuwX93IHcam2XKMDYZQDHLkif
         gdXQ==
X-Forwarded-Encrypted: i=1; AL+hErGqUs51enBiI9PE7UY6wO2o0ljJagG6yjGpQG3FOclwJZ1gfntJxEY6DHeltIACoRuOtURPqGREHL4=@lists.infradead.org
X-Gm-Message-State: AB4q+uGh5xBq7sUUH3jN//X9FKGeLwfWqJFb2IvandCGHZdQJ+t47hA7
	7GVaJTmee3EcyqG8R971AiC4hYwPKVCXJTPtiw6po4z0c7g0LYCQrjzZ
X-Gm-Gg: AZFdTZfHYfJ9slxfArX9eDu/+MD9ypO32jfub+5swPvZXaIZXHA3/GcvLIgP/kUzQNx
	EgeixArFLb5+MY9Yq3f1fo+6bkaHNOM1sv4Td3DcM7ItyjpmvfNbmI+fok0wW0x7vgMTdQiKpYH
	gaDUiR/np1rO5BFvHDGFyP6H3qDvWnAiXH+YwL/uR64gY7T2g0sN/bC27C2RjhK8pfQcVzgmrMK
	4PAsTp7zQVyPzGYUmjbjM6UabTfOeZxv0ozEzcA31FFPHHIhbzjtUMVLwhsTn29cZXhkWKMtngV
	3opGUKy5azTD2katmymP7Xr7xpsaSQdQgHVON80R89meJ6vvmZb5jOultnxYCuJgF9pfW40UMd5
	2qvusly1Zy9/sYEOhUZwSHguLLpRP1ftFN7ErO/7al0NMeEMrktnIvpMJpwxtMaWFZr5FzlN3jk
	qHlPStCfIkBYZ2o12/sakrXqijvlJGxS1kqPJApAc1WY8UB3pG8R1wQtWwqarVFaJ/As5db9Twf
	DXYtfdmbKL7mxu49wMBSjMnZEviq6x4yDXAyrHHKkNbR4AVxnoIulH8o+KanygidOeI6DtG7Y4H
	OiDUiQdEYL7nY+BYVqCa4ah+4Vhm+iFs3vkH4SIrcYx7o5CJuh0Kdw==
X-Received: by 2002:a17:90b:2789:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b86f39c59dmr1525130a91.36.1796805568232;
        Wed, 09 Dec 2026 00:39:28 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8734f995csm1187825a91.4.2026.12.09.00.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:39:27 -0800 (PST)
Date: Wed, 9 Dec 2026 16:39:22 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 1/9] mtd: spi-nor: swp: Clear volatile WIP/WEL bits before
 writing SR1
Message-ID: <axkTuhB9n24SGcrs@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_003930_232021_B1831B44 
X-CRM114-Status: GOOD (  11.32  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a program or erase command targets a block-protected region, some
SPI NOR flashes (such as GigaDevice GD25/GD55 series) reject the
operation without clearing the Write Enable Latch (WEL) bit in SR1.

If a subsequent lock/unlock operation reads SR1 via
spi_nor_read_sr1_and_sr2_careful(), SR_WEL remains set in status_old[0]
and is carried into best_status_new[0]. Because WRSR ignores the
read-only WIP/WEL bits and automatically resets WEL to 0 upon
completion, the readback comparison in
spi_nor_write_sr1_and_sr2_and_check() fails with -EIO even though the
flash status register was updated as requested.

Mask out SR_WIP and SR_WEL when reading SR1 in
spi_nor_read_sr1_and_sr2_careful().

Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

Tested on ASPEED AST2700 EVB at 50 MHz ("aspeed,ast2700-fmc") with both
GD55LB01GF (1.8V, spi0.1 / /dev/mtd6) and GD55B01GF (3.3V, spi0.0 /
/dev/mtd0). After locking the chip and issuing erase/write operations
that are rejected by block protection, flash_lock -u now succeeds on the
first attempt (return code 0, no -EIO) and debugfs immediately reflects
the unlocked state:

  # GD55LB01GF (/dev/mtd6)
  root@ast2700-a1:/tmp# flash_lock -l /dev/mtd6 && flash_lock -i /dev/mtd6
  Lock status: locked
  Return code: 1
  root@ast2700-a1:/tmp# mtd_debug erase /dev/mtd6 0 2097152 >/dev/null && \
      mtd_debug write /dev/mtd6 0 2097152 spi_test2 >/dev/null
  root@ast2700-a1:/tmp# flash_lock -u /dev/mtd6; echo "UNLOCK_RC=$?"
  UNLOCK_RC=0
  root@ast2700-a1:/tmp# flash_lock -i /dev/mtd6
  Lock status: unlocked
  Return code: 0
  root@ast2700-a1:/tmp# grep -A4 'locked sectors' /sys/kernel/debug/spi-nor/spi0.1/params
  locked sectors
   region (in hex)   | status   | #sectors
   ------------------+----------+---------
   00000000-07ffffff | unlocked | 2048

  # GD55B01GF (/dev/mtd0, offset 0x05800000)
  root@ast2700-a1:/tmp# flash_lock -l /dev/mtd0 && flash_lock -i /dev/mtd0
  Lock status: locked
  Return code: 1
  root@ast2700-a1:/tmp# mtd_debug erase /dev/mtd0 0x05800000 2097152 >/dev/null && \
      mtd_debug write /dev/mtd0 0x05800000 2097152 spi_test2 >/dev/null
  root@ast2700-a1:/tmp# flash_lock -u /dev/mtd0; echo "UNLOCK_RC=$?"
  UNLOCK_RC=0
  root@ast2700-a1:/tmp# flash_lock -i /dev/mtd0
  Lock status: unlocked
  Return code: 0
  root@ast2700-a1:/tmp# grep -A4 'locked sectors' /sys/kernel/debug/spi-nor/spi0.0/params
  locked sectors
   region (in hex)   | status   | #sectors
   ------------------+----------+---------
   00000000-07ffffff | unlocked | 2048

 drivers/mtd/spi-nor/swp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mtd/spi-nor/swp.c b/drivers/mtd/spi-nor/swp.c
index 7e667e4ca84d..d4bdeddd7973 100644
--- a/drivers/mtd/spi-nor/swp.c
+++ b/drivers/mtd/spi-nor/swp.c
@@ -237,6 +237,15 @@ static int spi_nor_read_sr1_and_sr2_careful(struct spi_nor *nor, u8 *sr)
 	if (ret)
 		return ret;
 
+	/*
+	 * Mask out volatile read-only status bits (WIP/WEL). On flashes that
+	 * leave WEL set when a program or erase to a protected region is
+	 * rejected, carrying SR_WEL into a subsequent WRSR write causes the
+	 * readback check in spi_nor_write_sr1_and_sr2_and_check() to fail
+	 * with -EIO because WRSR clears WEL upon completion.
+	 */
+	sr[0] &= ~(SR_WIP | SR_WEL);
+
 	return spi_nor_read_sr2_careful(nor, &sr[1]);
 }
 
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
