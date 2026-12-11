Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4ED606A685
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 06:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MIfN7vmW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zRy5kgtl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b0ivfL3PM1cbawFzJ69Gg5FukWviMxooid0x4TAdIoA=; b=MIfN7vmWfIbm6IqWD82k1mzH3u
	5ZL4hZYW+Y2eB/L+zmrXwH0kIhbgDPzDPrsYG6klFQvHu5tnpK30mfTJDnS3zlUXpzKCMAwH+3XPC
	2ew3e/CUwTf/+t5Ncjo2z12SKKKtGEJm83bjJBS31FkEWQRHkwS5PS6YPgPLxpOfzEeDRdHI7qiZx
	U9Ncy2G9F7NiHB8hjW625dXnyQF2vOer4q5bOKpwTfPTMmUpznB2Gkb2DuWWsNNL+OeNDoTmz1O4E
	gmwUsKcVRf6Kqa0c21P2rNqZhJGDFrLLvu5R22wR+l5lwGPoosZMpiFVRz+IGrI8GRlviao18BQU4
	ijeV89HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtz2-0000000HQXr-3rPF;
	Fri, 11 Dec 2026 06:19:56 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtz0-0000000HQXR-2yui
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 06:19:55 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so318595a12.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 22:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969994; x=1797574794; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ufc3g0BpCLkWrR2bECaDG1xV0eILFGE3xmNQSogjEE=;
        b=zRy5kgtl3ZxDskeritwM4ajb7aCSJe7ARxb1wxaeq30ezStpyCZEdazTa37ejivSF5
         8/w+lxD9LHw8w6fca5dk2ITt+TavMR20wjm5EtWfrkL1cUF0pthH9li6YIgLzXz3FY9n
         lxzsSlYm65CHM/NhFXS/E7UKI5egk63sm0UkD3GTbjRhhmOiLk8Rp+ZAqStVPix6qatn
         IGbKZ8xwjbEj2CQu7uKJPz4cNwvdbpt/DM6RU170D9QMO2cjw1TcS/yVmsSLhIzpZE2/
         uC7siI7P9oTYZswamRwNkTUzg8cplchE519eZJkiKVX/QYnt8Ba7nwy7rYuRXG8jWWFS
         hNMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969994; x=1797574794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ufc3g0BpCLkWrR2bECaDG1xV0eILFGE3xmNQSogjEE=;
        b=WmFJG2jPhPwhTC9T7V5Bej2kJJ4KzWm0kTrza44ACveIyvYI+MoLznYZ6doVvGc1pK
         a5ahLVq9j3hpgjOEgwuje2dYRQ+zFVlrpp0H7gY2BCRks616gsD9lp/etHVIwrip38rV
         XiO5nJfh+WN92DE/DeiijyRSGXC4QTJRRIRJ92wRwTN/daGoddIgtQXZXjcw6y5L2C6g
         c8UPQNdSqHyaTpYDvoTb/N1hopfHIddiToZ+iS5QnT6ujU/sX/fzXIseD3M5irj6SDI3
         1ONs9T9aLagA08C6nzmI+5eSblNejivr1+RLGilA7/EDmudbFAypoqGQBqvp9yfHvA11
         4OGQ==
X-Forwarded-Encrypted: i=1; AL+hErGvvF88Hi5UNmU5a0XzwB9kBp1KOrfUmw4TN0rOobI4qNbtsh3WPFp8+GaIY25SpGe+nwfVMpibO5s=@lists.infradead.org
X-Gm-Message-State: APuU4Z8G91iwGW7sw/mh84t//YnHjW9legeY+ZSmlgA/o6VrBtDcxx5y
	otmNtFpGiP7+aHqVeZN+2MaCVBoPny68HDUFX/UHEuD65ZeDOPFMQUWx
X-Gm-Gg: AZFdTZeXU66ca2QE8P1vcMuclWEV6L8/kwYVbkRigZnhkYPjcRcSwmwBxCp/mo7Fncr
	hplAYCWteb/wSx3yA9u8CJTg7c7fJCPm0mDMcbfm0nhOXVSHPNQ2OgIPnffEOlQ/WiHZlxHA6yX
	2mqfA9Epk6HuDj0P2G6EJMGKRPppP72eKz+JhMcDxgDLIV29wogCUHB1AiT0pwYCBoqEqoa+dL6
	LABeCqFxlPS6CUWWCztAPh4i9jP9QGtX6yWzKV0H4GdKEnZW4h0lO66TTgQqY+c8Pr8fDxM8VFq
	ocJuK0C3St+Q2EXmAP08B6N8+N840mUNc5/sZwT1hw2+PVMaM2f67Pbgn1RFk/QozwDyEuLW6yi
	RFwkLLYd0LK/N91G3wlqJ+bZVsSDYCQlC5WPdyCJW1tjA8paPK1BdU/0UyyDDpOFOm7RuPhlsP7
	JDDAVg83BaKGy87vbyA3pjM2e+sKtfx39YlxTf8pXwniAa4Kd6XHc2L7O/qkDWB5NRKUO/TYI3g
	eX6NvlueeO7IDTKBIErEmrrjA2dk8nx1HSRx/Rn8kvr3KGhvjqOoVuBKGnDK0mjc60H9Ui/qDRx
	09AP2D4OBvMKJRDzbnxOLkhFPhQL18EVa9wnvQhUNEUsRG8xk8s+B5y6WeVC6Kf/aKUJOfiPrPq
	yoVLQfF0MiZou
X-Received: by 2002:a05:6372:4582:b0:40a:56b8:2555 with SMTP id adf61e73a8af0-41f31d9130bmr1880649637.40.1796969993699;
        Thu, 10 Dec 2026 22:19:53 -0800 (PST)
Received: from localhost.localdomain (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm887747b3a.52.2026.12.10.22.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:19:53 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: sashiko-bot@kernel.org
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Subject: Re: [PATCH 3/3] mtd: spi-nor: erase by die only when the dice split the flash evenly
Date: Fri, 11 Dec 2026 14:19:15 +0800
Message-ID: <20261211061915.328549-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-262271@kernel.org>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com> <20261211003619.178630-4-ericyunlinchiang@gmail.com> <sashiko-outbox-262271@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_221954_754510_9D5CB664 
X-CRM114-Status: GOOD (  10.51  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 00:49:32 +0000, sashiko-bot wrote:
> Can moving the alignment check outside if (n_dice) cause
> spi_nor_erase_dice() to underflow len when instr->len truncates to zero?

Yes, this patch introduces that. I reproduced it with the KUnit test
mentioned in the cover letter: with no die maps (n_dice is 0), a 4 GiB
flash and a 4 GiB erase at 0, u32 len is 0, the check passes, and on
x86_64 the loop kept issuing chip erases until the test controller
refused (40001 commands, -EIO). Without this patch the same request
erases nothing and returns 0. On ARM32 die_size is 0 there and nothing
changes.

The fix is to keep the check inside if (n_dice), as before, so the
n_dice == 0 case behaves as it did:

	if (n_dice) {
		die_size = div_u64_rem(mtd->size, n_dice, &dice_rem);
		if (!dice_rem && is_power_of_2(die_size) &&
		    !(len & (die_size - 1)) && !(addr & (die_size - 1)))
			multi_die_erase = true;
	}

With that the 4 GiB case matches the unpatched code on x86_64 and
ARM32, and the other test cases are unchanged. I'll fold it into v2;
please don't apply v1 as is.

The u32 truncation itself is older: on the unpatched tree the same test
shows a two-die 8 GiB flash on x86_64 erasing past the end on a 4 GiB
request. Fixing that means either 64-bit addr/len in spi_nor_erase()
and spi_nor_erase_dice(), or rejecting a request whose length truncates
to 0. I would send that as a separate patch unless you prefer it in v2.

---
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
