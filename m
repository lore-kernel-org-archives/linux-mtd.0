Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B319606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fq5Cvkgf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1LSqo4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XeipRSu5/aYiGTL1ZO1beoJxhAtdJr18quG/uF+LJtU=; b=Fq5CvkgfH7U8IgoR/LvIfeBaAF
	6BuAUblQ/GuwwMZoJctdFZ9PCtIzdDwYqqa37EUlMZv7qLO8/lEfRPtaqYJhixiYrl/t8B4NslrG+
	5ApC4hgQP6N7ZH7BMbDD8yU4KW4DxD208OJNZkY+Mp/fOwMSxEfWiNFKRjl6232rg/5BVfAJq8WjL
	+oxABfC8rZ5cnzKV2zdphsoKxYeJy2rXwCIGkDZSfrr44Q1YK3UFlVFXdgXiNIqR0ZVm1+r0McB47
	2fk1vGUlfZn7X2/l9PDSgxD5Bbi3LrUlXWIExSwhONEauqjRr1VEHOS7tqW/9VOXKoNgjKYcYJUWA
	aCQpQnew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDCu-0000000BGZI-42gB;
	Wed, 09 Dec 2026 08:39:24 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDCr-0000000BGXd-1afO
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:39:24 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cc758830601so394044a12.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805560; x=1797410360; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+dwlUFX1BnkL/65xt+2jBjz1O3VHxRVejnWtALZo88k=;
        b=s1LSqo4bjUtOu5cuOPMKDdmumqJzynOg2eDrObKj3VD365gLKfN6IlhDfWrs2D84qJ
         +iAC/0A/RA3dQPG/ev15fa+HIZ52xt+ItWjDIvh2/U0dZLs7PmLur+J7ZinyPOcNcsDS
         HlLtI4OFRhgZanXv1EJi7IDtW8f4e4jq0uOeUWkBzA8EWgKVW1+yVwKv5YEolJDDPaMQ
         e1JyafM+Ea96tNTjFMbu9+ZdxIWuv+W4d5x9sbmV5JWLUtuCI21xyTTalDvTEuU6jJDh
         T4ZpRL28HfxUIIwPuIOOJB+3dUYntRLQ9NmFxXVYsDliFTNgdBwwJOKin+ecafqBva0f
         hfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805560; x=1797410360;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dwlUFX1BnkL/65xt+2jBjz1O3VHxRVejnWtALZo88k=;
        b=0XEs2rElpUtruAl8qCz3s1RlA5QuU/SZGjyqWYqhodMyOd6wnd2/K3x2owdnoXcSVj
         t6L53e+p918XeIUi20Hr5PMediJfO91fCU9dFc6/dVKbN3XFsTDUlLctS36H54n7yK/o
         EU4XOUQ1LUqNcab53yg4pD4bPD202O6GRCqOVS6EXSGpByLpgbcqFkHZLrykyuVtH79O
         wJe5c+ZGoCux9RJZdVdgwJdpJRWPRGBe8sZSmA6gvTzsEZpiUPmxcnWhDW9SOE0EslWo
         z33RxHjkdaaphOTzLA3NRqBVTY6ABnLPBAYhgmvjxvKIrIOM/S9jDzyGj8JSD1YL+iws
         l6iw==
X-Forwarded-Encrypted: i=1; AL+hErHJ1bPq6J3ZxJ5nY530e5Xot6Er6jQbS5BdUjnRP7lQWfBEEO1wGiWGhk7W6bejBNEy6TjwHBk/4ME=@lists.infradead.org
X-Gm-Message-State: AB4q+uGbdM3xe5SirsQHBNoI/zsaO4fmx5fRdkhNLROvPdtCK6flduSm
	h3fgeLCgbUsyMFAR0/zpEmPkdMXGMzlyqd2u+Zve8Qy2Y7sRa3o/FJHrEJhePD0+7V0=
X-Gm-Gg: AZFdTZfpNRZOvWMl244EOfN39Rq9m0+J/IuYr2rOwaIK+tVebCcpX3O34b8uiOtg1k/
	aMyINx8YoggD9NysINF43dwk1Waw8D55ACkeZWSA095NXaFxQ2HePb92uHq34sv00HJ7r9On7Jz
	9LiaukAO+V51Z+08nx0D+qDpQovwjkdt6yszOmWU9e/X7h7Yg5CNeQPYOTsrp1L4i5/TzKjMRmG
	OIkc2+gW5oUYRe+ZWc8Eymo5d7mOw+b1q9KbhzsWCDpLR1I4/vtcvQBHPDh/xfGOdgZKAODAHQm
	bzqV3kvXKD08sjXEvFbo9Tt4F+pQdpWQ93EpaA9Y91vMDzDULKa5G5CnxBrBzvp32lilEjJtf44
	wARyzT3e+NwAy+4GD1NIzeeAnlZt5+UdPPPSG1mn+/sg4jHlBDjj+qzgMWIiA9hzu7z1KCNFaVC
	cSkJr6e+dNiEIJcoZf+WbaxPTHtPIzqzq1OF6EfhTHC4nIHpqyaPXnJbThoX3V2VfdqGK0Q8pmf
	PEaG8dTyR4CNU/KVFXAC5ejBMlQj0aOD1dE/N0anvSQxb0rplSwrtRd1KU8DHMuUEoT+W2cGNKw
	drbktL4onC88MgoXLmn5Ny0l6lewJ09JMQ==
X-Received: by 2002:a17:90b:5843:b0:3ac:9df3:6b07 with SMTP id 98e67ed59e1d1-3b86f38caa9mr2252654a91.24.1796805560496;
        Wed, 09 Dec 2026 00:39:20 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa7adsm1180903a91.10.2026.12.09.00.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:39:19 -0800 (PST)
Date: Wed, 9 Dec 2026 16:39:10 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
Subject: [PATCH 0/9] mtd: spi-nor: Fix SWP SR1 WEL handling and add GD25/GD55
 flashes
Message-ID: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_003921_434635_6B8D470A 
X-CRM114-Status: UNSURE (   7.89  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 1 fixes a false -EIO in swp.c when unlocking a flash whose WEL bit
remains set after a rejected erase/program on a protected region: WRSR
clears WEL on completion, causing the readback check to mismatch unless
SR_WIP | SR_WEL are masked out when reading SR1.

Patches 2-9 add flash_info entries for 8 GigaDevice GD25/GD55 series
flashes (3.3V and 1.8V) to enable software write protection
(SPI_NOR_HAS_LOCK | SPI_NOR_4BIT_BP) while relying on SFDP for the rest:
  GD25B512MF, GD55B01GF, GD55B02GF, GD55F01GF,
  GD25LB512MF, GD55LB01GF, GD55LB02GF, GD55LF01GF.

Tested on ASPEED AST2700 EVB at 50 MHz ("aspeed,ast2700-fmc").
Patch 1 was verified on GD55B01GF, GD55LB01GF (see Patch 1),
GD25LB512MF (Patch 6), and GD55LF01GF (Patch 9); the remaining per-chip
logs were captured prior to Patch 1.

Note: corresponding SPI NOR entries for these 8 GigaDevice flashes will
also be submitted to upstream U-Boot (drivers/mtd/spi/gigadevice.c).

Teng Wu (9):
  mtd: spi-nor: swp: Clear volatile WIP/WEL bits before writing SR1
  mtd: spi-nor: gigadevice: Add support for gd25b512mf
  mtd: spi-nor: gigadevice: Add support for gd55b01gf
  mtd: spi-nor: gigadevice: Add support for gd55b02gf
  mtd: spi-nor: gigadevice: Add support for gd55f01gf
  mtd: spi-nor: gigadevice: Add support for gd25lb512mf
  mtd: spi-nor: gigadevice: Add support for gd55lb01gf
  mtd: spi-nor: gigadevice: Add support for gd55lb02gf
  mtd: spi-nor: gigadevice: Add support for gd55lf01gf

 drivers/mtd/spi-nor/gigadevice.c | 36 ++++++++++++++++++++++++++++++++
 drivers/mtd/spi-nor/swp.c        |  9 ++++++++
 2 files changed, 45 insertions(+)

-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
