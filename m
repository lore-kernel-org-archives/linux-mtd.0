Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2307606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 01:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/eex5Ed;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/j1+MHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C5FzGs7GtkdUZ4UD8uoCpl5EK8p62bXDdGs4T6YbATw=; b=Q/eex5Ed5/FbD1xa6GkAb9mAB9
	aE/el2Smig+8Kbh1d+cGkmFgBZWosLh4Hxb9r3vEt+HjI9DaTHTepdiPlbcsJRze3rG0fyJ/uxr4L
	WRDa74Ks3SkqUlkgDEZTh33OXW6+v39lUev9h6c3eW0fiA+oYeWx4QYiVCp/caT9keou+6sRNrBmO
	Fpktmid3DL/l+S/0NtVNCqdtmll7PICddJgOFUgicL+I7TxGgfPWmy2+XqbxrWlKR0PsV3M50DG/D
	F3JR3IT7EPoWGqK9r+4bXExTWEGOn5THzUDWfITCVzzQ8vFIjhDKD57ijcaDX358ZgioxHeRyJTuF
	M5MlqovQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6fh-0000000AgWd-2acB;
	Wed, 09 Dec 2026 01:40:41 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6fe-0000000AgWD-2Dsw
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 01:40:39 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so274630a91.0
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 17:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780437; x=1797385237; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
        b=E/j1+MHHLhulmUMNfUz80HgwzCS99KmTmqknZKXLoGT6do7zIO30Rgq/8wByVu28d1
         u3J30lquK9kOYwdO1hnl3ZXLikIIvHhmjZAaVQUEcPfXRVrTBjZ6hXfTHjyBP0+pUqUx
         CL4BZmHh/lfwjGr6Mvxqzk4KVm+uLgI6menGi0vkEC6S3mbbYQB74ae88KdOCOTgu/l/
         tFUUyGzTvsN4cA4y5hk4XSvf8L9yDjkK+8cC/P96leYoByva8V9oY4/ufr1Qmmrd2u+r
         NhXUZt0XGQcnz5yA6ZdZTnj+zEYBm/dY5rVIpHbYYQUMYd+LoigqoATypBWmKCIlWitz
         lRFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780437; x=1797385237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
        b=mXks38ofK+mvSxxK5/0txp0hj20q1wV8tqJBXFHLv6kF1xraYop+fO+LpOh+ox1Njb
         2A0249c/KavDUT+NqCmsYhxhWBeY9hTD+n9pMDDGz8uL7TFT3O2rZMzZR4qw1+EK/vjz
         bq4ZALhoA7gv6+0IxmhgFQfDJKblHpQLTYPB1lOKAmHKEj/HaBrqDrvetLMp8cIJooai
         GlbQIu6hPHJhO9aiYAcsLewR55iO16QC4IMMIABArYtdSi21asSXmtJ4+fagvxvjZwzb
         7BJS3xOCnMssnf/4EdqThyUfq5AanRGTh/3Kut9cvqxBMpO6FI0pY3FaBdSNS8FcxgH5
         R0/A==
X-Forwarded-Encrypted: i=1; AL+hErHz0Xnn1BXLnV6ScekzZ07dpbeGXTCZ2zkhzQ1rdRzUj+pYJM0fR+Vc8rsS0HuJmWvfJ3L79Ng4x0s=@lists.infradead.org
X-Gm-Message-State: AB4q+uFDxrPVHy4VtK75SaU9o1A4CKPNoR6kurzmi1xb93nNNaELJ71/
	Tr/Om7FwXGQ9f7MZcyLX7jxFqoFfBqEazHtTdkoe5t3jbS35123zojhl
X-Gm-Gg: AZFdTZcU89kWq6PMcHD4E3Jo8GR3NJIZDuYYYNK80lZf+8atJRMYu9vSoq/dXc1Jf+N
	zIDOawzkVVkquda6n5PR+ywboO1zl6sHcu3wVEqYlqvvOOmlc58avHpY2sfMnIUa3afG1ZJGjOg
	HU2bW0JVNOg9X+itwWjjojdHNxbEjioHf9BWL8zmOghUgLKjgBS4eq9CWKE9xmNBxw4al5BZpf6
	faEhc+Y3v43sfjka/cnkg5IBIbGrCKcmI6V7QpbTpG1T+H33PkQz0/Ey4Hg/0vQvw+shKXXQKnv
	wzAmrQcAwJrqmbYaQ5DqXHNxB/PMS6EHk2k7g25tZIDLDnv2PXSdV1b03kr0cwgBrW7QopmSMu4
	rmCB/56RmmvnfLXkP4LyTuYIFuTBR6vTuQOgVV7KGBl9QQXozNIhJFe3DRC534hPPobLuFhRKe5
	HQrvDzw/eeQznJoVSS4WVmUeGl9wvl7eqrBRGHKzMzgQaJG3BHqpP0d+N1sXJX+77tat1qFSLaP
	E+Cs62NBvBR/C2BC8DJmGFJ9HBxTsTBsLLW9dtkNspBozG6/kpLZRw6guAvzeNNDnWVkX5cft5s
	sH5k5a+ezo1mgc8bZOUaW97kodZ1BokaJp7Uj/iCe+QAcrgciw==
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr1490484a91.25.1796780436850;
        Tue, 08 Dec 2026 17:40:36 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fd2ddsm653117b3a.8.2026.12.08.17.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:40:36 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id CA7D9413607B;
	Wed,  9 Dec 2026 09:40:33 +0800 (CST)
To: Michael Walle <mwalle@kernel.org>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Wed,  9 Dec 2026 09:40:28 +0800
Message-Id: <20261209014028.233661-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_174038_634597_609CA69D 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On v7.4-rc6, writes to a MX25U51245G are lost without any error, and
I tracked it down to this patch, now commit 68d7115d77a8.

Setup: Zynq-7000 board, the flash on an octal-capable spi-mem
controller with spi-tx-bus-width = <8> and spi-rx-bus-width = <8>.

The MX25U51245G (c2 25 3a) is a quad flash. Its SFDP is rev 1.6
(JESD216B, BFPT of 16 DWORDs) and its 4BAIT DWORD1 reads 0xffff8f7f.
Bits 31:20 are all set because they are reserved in JESD216B, so
bits 23 and 24 now look like 1-1-8 and 1-8-8 page program support.

debugfs shows:

  protocols
   read       1S-4S-4S
   write      1S-8S-8S
   register   1S-1S-1S
  opcodes
   read       0xec
   program    0x8e

The flash ignores 0x8e. A full chip test (erase, write 64 MiB of
random data, read back) gives:

  erase:  OK, reads back as all 0xff
  write:  mtd_debug returns 0, no kernel message
  verify: the whole chip still reads back as 0xff

Reads are not affected. The BFPT parser stops before DWORD17 on a
JESD216B flash, so 1-1-8 and 1-8-8 reads never enter
params->hwcaps.mask, and the 4BAIT read bits are ANDed with that mask.
The page program bits are taken from 4BAIT alone, with no revision
check.

Since these bits do not exist in JESD216B, I think they should only
be trusted on a newer SFDP revision. As a fix I tried ignoring 4BAIT
DWORD1 bits 24:20 when the BFPT is JESD216B or older, the same check
the BFPT parser already uses for the octal reads in DWORD17. With it
the write protocol goes back to 1S-4S-4S (0x3e) and the full chip
write/verify passes.

Does gating on the BFPT revision look right to you, or would you
prefer another way? I can send a patch once we agree on the approach.

#regzbot introduced: 68d7115d77a8

Thanks,
Cheng Ming Lin

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
