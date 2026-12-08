Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAC2606A32D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 07:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JME6oVQ8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=K8vnVdoo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCB0Wxgw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/b8MABeWEV/Um63jhXZdkUTcgg/IId4joRlr4JCjAs=; b=JME6oVQ8JYDhFo59rUgr5JEeb8
	xJS2fqmFzTweu/1S2lCL+k8FUdmxKlC08YsOCrMbJVqOr4a7EqS9VJHW42fiW0xVHa7m1YMIy7J8c
	DYvXeQ5X6SbmWkwVPxd1bFejqyeO2PlL9z+cuWLtk1mjtw+HkEC3rWtitS6KQhAuYwjZnMcIJRNlI
	ny6o4BOyLCj/Oe7ZG+WZYBaQJr2JTmxENUlmuQfsi0WwCTENyOcq2j4DyJmfnXTcEylSY9/dpMG2y
	kSanxWDYAY88nkCeuChFHoBLvX53lkOBzgo6JsaTq+TWUb7HhaqJHYmbRaFoHVskDJ02MxFEudTCL
	FB9HL4cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapIF-00000008NGn-0IX6;
	Tue, 08 Dec 2026 07:07:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapIC-00000008NFL-4C0x
	for linux-mtd@bombadil.infradead.org;
	Tue, 08 Dec 2026 07:07:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=4PswJ2qsexH92TmaATWemhR+qqorFdJjWA8w/e12Iig=; b=K8vnVdoogSu1aTG/DDogqivoec
	oICmWXKYxAX5IkS9c7k/DEYfJufnsvL8icBzRsbHmup8ujzb1J8L8WgpnGdty/sNJvJtKAJx0vaQ/
	iN3hVDDie21yrViq/OfOJx2ufCy6VeE5yhnKSIk7vT5NYFOoa9QneuOCyULjN6yJzRRkwJqP5oegG
	I//+NFAFzSv8UXE/T9BHNOOLDQBHm8SVQ6QUd/cJ9ikzcRuVgmmnNFXN2ngHjk5yDZsQvB5k7Y1Tn
	NSYi2f+twy/YXh7webS7UedZ2u6X9lxSAgdamZpdJS9XtsVol8BjQFbTaNnb8f+CH8aprb+83D4zb
	GI4yl1zg==;
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapI9-0000000HAzb-031R
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 07:07:15 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f1a4443407so23392425ad.3
        for <linux-mtd@lists.infradead.org>; Mon, 07 Dec 2026 23:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713628; x=1797318428; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PswJ2qsexH92TmaATWemhR+qqorFdJjWA8w/e12Iig=;
        b=eCB0Wxgwxzj2bWHRhL0Jtw3HlTOChg2F2VP0xJBJ34sAyB6Ot+oOsJ7xt3FIZkI0rM
         7pQSVZf3JmJ0sC+j0Oz3DhovZk7YtQu7yQv+q4aYAUweFq+ZsBsxJKLTQ9jG4FSfb83X
         TIY0bfxeFQGr4oGyhkLK1mDwAdQye5Qu/T41hVEB48j3L9yWnZC35D008q2hAMhmzzyA
         I9kl8zak1imKb6eML96tgzLvOviwxhrFr37eCqYJMUejtsJASvDFS6Ku5hHnc8kiAJkW
         gpIMvkuqLuuc35txu3WXtEFWjG+740C4k3UH9HrGe8P5grS2FTmqSqg7dyu582EFYtdM
         RM8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713628; x=1797318428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PswJ2qsexH92TmaATWemhR+qqorFdJjWA8w/e12Iig=;
        b=h2+aWXtoSQ1v7ajedygwyuY21PdX0Q+zlncfE9gFRtqxPszekaHms4xIH57RchFBS0
         xqpSnFO3WRMWj6Bx3RAhlKKpV0VU2tmb2xnmzRLLrzdYtVGafrtSyLIAt1t2shu8BZT3
         StPBV410qkAbdd31ypk7leXPOaMop9wN/X8+h4+RUHslkzBuZ0iCcc5aUfcTllceZJPY
         ndp+EdWH6IVz6UXjebcYZnE0G+nFp9h/JBs15g2ZMAgNq9kgmRruiZYHvpx8S5GV56xh
         z4kFvRZ4MkNosOakdsJvIzW1eB1H2zTRmz4rDsWd3OEzc8QQP+YDPWMXYMN8eLDQY5gE
         GelQ==
X-Forwarded-Encrypted: i=1; AL+hErF8FsKweAk798P4sYdvCzdKWxRiFklzb/i50vk3X5UFy5zmlFaPf55Qd6Kv3YlQNoNwxwLTKfgnm+0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRUkHhngb2F5+THqZRPPiqiKbf1J9MHqmFHSJIzC4TxdwAX084
	I5nkzfo/0hxl+RtAf6z7v8ikFy+R7ae75yDdGL6jv7++Qqdob2Olq/6N
X-Gm-Gg: AZFdTZdAmKj4PXE5xaQnZH+hj3fq22AxmMXhbvQUlXsK4l69laeLZbAXQ2BN+aXSB1Y
	QFi2KHh608ZTQoSIBAWPLhOlZ0MSrnePTcE7pU5LCaZ8YD7HdAtXI9jcXQXVh18oiJynmhEyYbg
	Rv+pZDeANYCXTdUxf9ycUL9LBZ34hH6URqHd7fLS207ErrDlG/UbJTs6XhdvwgPKyQaKlRi5APH
	2AFgTay/tMKzyQIpPqfOS+aZgX59Z26vJq09n8Mwk57oXLRsJOEKK7OhYnTUBnmHsjQKpkCGef7
	n/rnUp7u567JHTWWfa4k3y+HkVNhXvkoSkozsGymXS0GzAPCWX9ZIXr5vBCZsVkHxbd1T7UAcy+
	J1ULlyPtT4tkuq2Z/gMzv7m6wjmlQu3S0Cek4n8eBqBatN0qXr/tMSi3XyMB2XI2hO01KSr1wdj
	TJ7mdZb5FlVXpH80qOvtchHvQ0JetuL4E1mTDUXPsrEX4yH1wqpPgUfhZaL8rBQTCLORgQaF+Ay
	I+BrIDRigIdh9qDVZ3B1Et9j6Q1pLGVAQWRpXZGwb8E6v37kjNnDSMgUd9lnwIJpmFCdpW5dMjY
	56f7OfpOWN/8P+SU+SJhK6bGhzVivd7palGkkkxOa0GbcklSReKXdLnheDkjSZ9wWt9RPg==
X-Received: by 2002:a17:902:e946:b0:2ef:ea94:e04c with SMTP id d9443c01a7336-2f1b9ffe9ebmr124936995ad.3.1796713628365;
        Mon, 07 Dec 2026 23:07:08 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3bdbc4a8esm27081395ad.28.2026.12.07.23.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:07:06 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] mtd: spi-nor: macronix: Improve general support
Date: Tue,  8 Dec 2026 15:06:27 +0800
Message-ID: <20261208070627.3238067-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126-macronix-upstreaming-spi-nor-cleanup-v2-0-672a59abed62@bootlin.com>
References: <20261126-macronix-upstreaming-spi-nor-cleanup-v2-0-672a59abed62@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_070713_493670_0EA3DA6D 
X-CRM114-Status: UNSURE (   8.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on an ASPEED AST2600 board with two Macronix MX66L1G45G
(JEDEC c2201b, BFPT QER 010: QE in SR1 bit 6) on the FMC
(spi-aspeed-smc), spi-rx/tx-bus-width 2, read op 1S-1S-2S (0x3c).
The series applied cleanly to v7.4-rc6 (not on its base-commit); I
compared v7.4-rc6 with it against v7.4-rc6 without it. Read-only: no
erase, program or status register write was issued, and spi-mem
tracing shows zero write-class opcodes.

Without the series the probe issues 9f, 5a (x5) and 05 per chip and no
configuration register read. With the series:
- both chips probe
- debugfs params add "SR2 read 0x15"
- the trace adds one 0x15 read per chip at probe; both return 0x0f
  (not checked against the datasheet default)
- jedec_id and the SFDP hash are unchanged
- /proc/mtd is identical (13 partitions)
- md5 of both whole chips matches the same reads without the series

So this covers the RDCR read path (patch 3, and the RDCR opcode part
of patch 1) on this part only. Not covered: the quad-enable path (the
board does not use quad mode), the 2-byte SR write change in patch 1,
patch 2 (MX25L3255E) and patch 4 (MX25L51245G locking).

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # patch 3/4, MX66L1G45G read path

Eric Yun Lin Chiang

This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
