Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA97606A338
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 00:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VQfTLf5R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwnhneHu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pgokul7hI/XisBLgr+vqSYZBKLpjCLmyNg7T8tchV3E=; b=VQfTLf5RUVjPT+BqZmZ8VmhFEV
	K6SqOXgf/m18aao7lRQTvSldbcDbsbqFPlngEW6QiTDup71MTQLXkrUfDX+HlHONpSvAiNY3RPJxx
	uQ3LT15fjYfY+UQpp7MYVHpur9IsOmKWt2I28QZfkijTlA6E02/9yLLz9CRve1JTWLmf8BLbt1WdR
	13L1EEfiiIflzHhZ/i5b0JF4JEb+yF5lWAPepSA1xy6CqyIYvKHyBdHT2ttF4L4U13PNt0Lid5MHm
	02Iw0ySJQh4ktliei+QFq4d0EW2AGD09soy6JwsqiCad2DOEzfUtj3Kt0gwteCCz/RhR+Ul2XMdp4
	jqZ+8y1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodb-0000000GwIg-1qep;
	Fri, 11 Dec 2026 00:37:27 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodA-0000000GwHq-3GuO
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 00:37:01 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so49699b3a.3
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 16:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949419; x=1797554219; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vMFcBwt6iX30mT5jmegNb4t1Ho5gDg57kw5IYN0BFE=;
        b=jwnhneHuY7vGgzz1gCAIf1mrmaQUg2Sv6cny/1dKxiaamjZGYmAEhitfPP08zKIwDl
         ayj0l3Xc/XcK9UJm8kXV7HX4DlvdYkIzhEssEqn35gSTMGwDl5A4UOfmvXSnm52xuO/j
         DWKDhVtNY/AnJmNXcJuu+IwSuFD7CSEijaW0+XLDC96jVMERhD37uN+m1sbH46fu0sUV
         wYKm32y9/nodcSQ6frRwwsHy8kV1BStWd/iEcJhuaq/4YVbs5QsPZ/sGlZOZnNgwBgje
         XniuIh7wyi5p0Aw/9VXmPeRgocgsigQJTw/EOxrWQw46a75QJwlKSI6PSmcvIl18vKru
         qwAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949419; x=1797554219;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vMFcBwt6iX30mT5jmegNb4t1Ho5gDg57kw5IYN0BFE=;
        b=QpwrRx9zTMfSUFejnZr2KYS0lt1joKsax1p7AfX7U5pDb10vNOudvGsnc0mQcrfMQS
         iupr6oFppkLiSYVtOrAGudD/y+6UTfOVdQ863Rjepbsyx9AeUsVadCf8nvCItdm3IjBV
         BZM5zQMNNqEmnCTm8MTyHi8FcGk0LcCLYXzBQc4BMOzeHYRE2b5lRiN8LWPZ7nyUQGLn
         RrTefPMa0kn61mZKU8s431g3OsLUG5Gt4IWZVtveebWm+Kwc8Kx1DCNwzgFFzbkOYeWb
         or+EPkxcxM1Me6Xx6TV9oTQhAbFl1HmPRZf0lVWQMMs18Z9T4AnHP4vJCWPiGCFI0MiU
         cgyQ==
X-Forwarded-Encrypted: i=1; AL+hErEiN963Zb2H1OZ1NeBmdVXOB0X7kVIpxvX5zOErJcofPtpgRGHnRWTab+go18dGAx5BMr3OdqNpeSs=@lists.infradead.org
X-Gm-Message-State: AB4q+uF7U+g3vkDZ9aV4GfdhX4368IHenG/3r7TNpza25bFk03AI+E+q
	j6KdjK1J9VGD66TOyWl/Iw0SUP0lMJymuSWWpWrMTljkRh6oUmBNGsYU
X-Gm-Gg: AZFdTZen9Qu7jjWodhN62T3XC2MQ+I4+fW44UhXFWovwov5Bf5Wkya5Ppy1MUYN8m8w
	nN8Se+KeMdAVIn/+3DnoiewKVReYAzQsBZEiMIJz5Q3b2hmxLzvf5bTFcVKWWi3riQFu5epiIOc
	uFtyPZGkwgfFr6CLqHzfzebBYWNqity+sMuqDTOJoDnh3FJX0ceieK/U89TNHasQU18tMcaQe4S
	cRqZyda2QwVFI3h6G2EbY3W+X3k9LdzMbL2FAGOygor5/MLeU4ziPVf6NBWrUh7iG5Lc2vnOF4m
	Wv3SLd/yr/gS0j3uHKo9WNQP2Tw8z+Gsru1vhul+/zc88Y4R94F3ogVXb1ICUgNADV5qEzJL7xC
	GsgurtZt2XMJCdLzQFicAyU6mk7DPdvB4sTGvtq3nWeCBtlD0KJVHHYfXuyD4uawj6Ulj8At3ES
	9a9J7tqgrrAHfRaVpzrQ7rGvxtmCoJ3fk4qA1553Ug5wv3lUG4pcYtEPHNmUgMkehkC2W1KeoxA
	qPVhugs1qfBW98HiZk92IKpBkLoFLIkHfLHcHtYlJnUsPQpD/BjielhbtQu7rAvutd8UIhwSEYu
	9Lrie40tyrKTedimdokgl+hQw7eeFAHIO+Mpb3m4/+VD24e+h5MkO8lHSWVJgQ14v6x+FQ==
X-Received: by 2002:a17:90b:4b88:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b8ba1df8aamr682024a91.1.1796949419036;
        Thu, 10 Dec 2026 16:36:59 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:36:58 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 0/3] mtd: spi-nor: fix die handling for unexpected SFDP die layouts
Date: Fri, 11 Dec 2026 08:36:16 +0800
Message-ID: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_163700_841776_DCB3DB85 
X-CRM114-Status: GOOD (  16.20  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These fix three ways a die layout taken from SFDP can make SPI NOR use
memory it never wrote or erase more than asked:

1. spansion: the 2 Gb override raises n_dice to 2 even when SFDP gave a
   single die, so the per-die loops read a vreg_offset entry that was
   never written.
2. sfdp: an SCCR multi-chip map without a usable SCCR map leaves
   vreg_offset[0] unwritten.
3. core: die erase assumes equal, power-of-two dice. With three dice, a
   64 KiB erase at offset 0 erased the whole first die and kept going
   past the end of the flash; with a 96 MiB density and one die, a
   32 MiB erase issued 43 whole-chip erases on 32-bit and returned 0.

Patch 1 comes first on purpose: patch 2 alone makes a table that lists
the multi-chip map before the SCCR map end with one vreg_offset entry,
which the unpatched 2 Gb override reads past.

All three need an SFDP table that does not describe the part correctly.
SFDP die information is known to be wrong on real parts: the 2 Gb
s25hx_t/s28hx_t override exists because those parts "advertise 4 dice
instead of 2", and spi-nor has 23 post_bfpt/post_sfdp fixups that adjust
what SFDP reports. These patches make the code fail safe when such a
table also omits or misorders the die maps, or gives a density and die
count that do not split into equal power-of-two dice. I do not know of
a real part with such a table and have no multi-die part, so this is
not tested on hardware.

Testing: KUnit tests, not included here, that call the real
spi_nor_parse_sfdp(), spi_nor_scan() and mtd->_erase() behind a fake
spi-mem controller serving synthetic SFDP images, and log every erase
and read-any-register command. Run under QEMU on x86_64 and ARM32
(kunit.py, clang 21), before and after each patch:
- patch 1: an S25HL02GT-class ID with only an SCCR map reads die 1
  registers at slab poison + 4 before, die 0 only after. KASAN does not
  see it (devres rounds the allocation up to the kmalloc bucket); KMSAN
  reports it, with the origin in spi_nor_parse_sccr().
- patch 2: vreg_offset[0] reads slab poison and KMSAN reports the read,
  origin the devm_krealloc() in spi_nor_parse_sccr_mc(); after, the map
  is dropped. Tables with SCCR before SCCR-MC are unchanged.
- patch 3: the erase command sequences in the list above before; after,
  16 or 8192 4 KiB sector erases for the partial requests and one chip
  erase for a whole single-die flash. Two-die whole-chip and die-sized
  erases keep the die path.
With 42 public SFDP dumps from the list archive (sha256 checked against
the posted value), the series changes neither the parsed parameters nor
the erase command sequences (whole chip, one die or half, every
power-of-two length at 0 and at that length; 1172 erases in all),
on x86_64 and ARM32, and none of the dumps meets the conditions above.
I can send the tests if they are wanted.

Not done: the volatile quad enable and octal DTR loops would write
registers at the stray address from patch 1; that is from reading the
code, not run. Flash larger than 4 GiB is not covered.

These problems were found with an AI coding assistant (Claude)
reviewing the SPI NOR code, which also drafted the fixes and the tests;
a separate exhaustive simulation of the erase and SCCR logic, also
written with the assistant, found the 96 MiB case and checked the
fixes.

Eric Yun Lin Chiang (3):
  mtd: spi-nor: spansion: only lower the die count of 2 Gb parts
  mtd: spi-nor: sfdp: ignore the SCCR multi-chip map without an SCCR map
  mtd: spi-nor: erase by die only when the dice split the flash evenly

 drivers/mtd/spi-nor/core.c     | 24 +++++++++++++++---------
 drivers/mtd/spi-nor/sfdp.c     |  8 ++++++++
 drivers/mtd/spi-nor/spansion.c |  4 ++--
 3 files changed, 25 insertions(+), 11 deletions(-)

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
