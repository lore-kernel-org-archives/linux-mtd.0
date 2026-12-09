Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43B5606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 08:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CZQIKZ+h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D0R593tD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mhA/GBJsWiml9U07iKDksXRYCyIji2hirF7IGQV++K8=; b=CZQIKZ+hIEGXKS5kBsM8boHpb1
	RJi2QVasC3O1Y3nYse5tfgYyjkj+Wjv5g4w3bjGduz/0U0HE+16leTi+2vP66luX1GT9nHQw1cqGu
	y8y/L8zQwpyftK9u0GmbTbAQajAN1LXMl5dMLMXeyAsEmO68pTN3Q48mAqRF7H5IimW8hoQnRKlnk
	7dZEU1zzYiXlmPaDr4WjbtzQvrQtP2xAcMLD7tlwyqY4Xnv1obv757dcmlLL1aIRMeBI+sZIUqifk
	iHAVIrqC0He9TgBwhpqz8irLJLKVdY9Y5TkPuc3TeazRk9k3DyILhEjc1zRkH4OMJlOOLkBerdTdP
	yUDVLS1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD4B-0000000BFTD-0Yhn;
	Wed, 09 Dec 2026 08:30:23 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD3X-0000000BFMP-3iBi
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 08:30:22 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so244710a12.0
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 00:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804977; x=1797409777; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PmF1p6w7str1ST11xA4t6WSKVjW7AD3/7zWwFFr5e0g=;
        b=D0R593tDwzC9BGZqtFsmFMpbf6RfSMJHXz7sOAln6ptO7iAiCcbQOgx/mpxNlbC3wT
         h/Dnv7QhwZk1t7Z8ZbZnmcaAKQwrKErPIuwb+xCrushE5MpKFbqgkhD3DcOMm6+AHQpO
         9AKjfCrX/tOti6rN/+IKjmgGhuwU1VZku42Cg+UjKS2cOmfA5njSxNEF2xeJNYcmgG1C
         rWfydCi3bW8waOjLspZY4DRrs7518YypKK8ARvB4Loz3Ng2c6UBQ4maONspHIHNtPfNT
         vi967VX7tIViHugDe8Rl0/8mzp8XLusNURddlWIo8iu8I36+BawgtraXa2HR+gAUIV+h
         NdDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804977; x=1797409777;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmF1p6w7str1ST11xA4t6WSKVjW7AD3/7zWwFFr5e0g=;
        b=sR4OGrhEF02mMwefLNR1jPy9aecOAv8mtjvw4bGURhtTxmof7mvmVsq0y00thS/WGT
         4YDYOKv0FZpwHS3GDA84FZ2tCebKfemdv+mHAq8WZ9yAKXRNxbNJOCQJsPL03+zwFV7W
         ZOodFoNFBs5d3clpCv1MnELgXwHQRtj1jX2fX+RPjfW1095dF5x70lkr/RRBAcMCDLkD
         0hHmfzaUiT3kQ0xQUZdaemxoObY+ZChbufbaMJxQXOyGUzyp/9fTRHhEYxZA6xo8pni8
         9Yyn90y0wz9fy+02Hr6NQiAagQxHwDKEC7FZakp3C30gNhR9oY4XTgaiZhGHszDQUymf
         9TCw==
X-Gm-Message-State: AB4q+uFaQOV6ptJ7HBrpJNj/V6ZKkpvx3S6K8vtvI98STt7t1aE1GSce
	+tIzco0BxaWFMsZRtyIyQr2K3WUpe/QLm9C6pmI4WuGV4+kb3JXCM6Rz
X-Gm-Gg: AZFdTZcITr8+5H2uwvFRobamLi012V8QsXBiMNc6vL3mLxK8O5zhjsXad2Q5J8x4FMF
	YZTaak9NkvRJxDndRJhJB1CFl7E8QZIXzCYqCVlNOIboLrwSIroGcZQU8N9BO2bJ0erHXcBFdAf
	sLhUPeYBVC79D8+iXTBj9mD5XdS3aBnFtkSBPFq32Mm0fhq6Er50Rdm4YiS16vfd8F0pXg9e8Zc
	k0J9NlUlThZsnTEZroD8xd//Kt0vSGIH8n5sxERLeWZZFb4mGoA8G2K5tjRolFP+vkvEMT6UoSN
	jwU4vw6t8UzvWeMpotYFmwZzaXThZ4K9Mae/R/9wtUQKVuB/1bfqUfDaKuUA9JkROQWNeqaQr4C
	G39UMGOrqWTcw9pbJFV1FAXGUJFX5GDtBggCr6Nzt7UyT5+pbWlxeWd6geMZ66SoyTMwHeF247M
	qJV5WAUECRPzyn5lMHOQC+Xae7LGwctj7v7CMZDG/a7J2rVpiiQyLZLgkiuIEjSSZKV72Lb0X8v
	pqp6aNBt2goMOj4BxeY6702CpWHaT7vTlkgFk7uymgmC8iURX7kX8KhKNP3WV+Z1u/UxPbZ5PMk
	XcI0sVFNZ+fUj8GXpWs+9EliCEQIvvQIcZtwpLHgHtwVBp4UL5W1UE4X
X-Received: by 2002:a17:90b:2d0b:b0:3b3:a421:7e00 with SMTP id 98e67ed59e1d1-3b86f30964dmr2355097a91.16.1796804976711;
        Wed, 09 Dec 2026 00:29:36 -0800 (PST)
Received: from [127.0.1.1] ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8848218c8sm1106119a91.2.2026.12.09.00.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:29:36 -0800 (PST)
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-mtd@lists.infradead.org, vigneshr@ti.com, richard@nod.at,
 linux-kernel@vger.kernel.org, teng.wu@gigadevice.com,
 weijie.huang@gigadevice.com
Subject: Re: [PATCH] mtd: rawnand: Skip timing mode readback check for GigaDevice NAND
Date: Wed, 09 Dec 2026 16:29:31 +0800
Message-ID: <179680497184.2071056.9894882295366470283@gmail.com>
In-Reply-To: <87ik1itp0g.fsf@bootlin.com>
References: <87ik1itp0g.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002946_204019_AC14F364 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

Thanks for the feedback and guidance.

I actually missed the earlier workaround in drivers/mtd/nand/raw/nand_esmt.c
(esmt_nand_fix_broken_get_timings()), which addresses the exact same timing
mode readback issue for GD9FU2G8F3A.

Also, one detail worth noting: manufacturer ID 0xC8 (NAND_MFR_ESMT) is
shared between ESMT and GigaDevice and is already bound to nand_esmt.c.
Introducing a separate nand_gigadevice.c would require splitting or
dispatching 0xC8 handling out of nand_esmt.c first, so it makes more
sense to keep these workarounds in nand_esmt.c rather than adding a new
vendor driver.

I will drop this patch and follow up with a new patch adding commonly used
affected GigaDevice part numbers to broken_get_timings[] in nand_esmt.c.

Best regards,
Teng Wu

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
