Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF32606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 02:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eTayUFkq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwrA/Q/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UkLgSp4LpDKUNngTb+90Re6RSV2uvNBZctQD4CEXOl4=; b=eTayUFkqdZQjRU3uzd1L3cXRVc
	57fE9BNf59z+5QEPy8ZUUg99wFdGxOhOY0ci1EpD/SFgDNZT/Fqu990eY4ufrIu6fNCWmUvlte5BB
	C2KuZh9HEPV3QmuToFZGJw4i83Kwp2bjZdhzE/6ZeBpwflfeYSVLwQXOu/lJ6kBtlUzdiTxe9Uczt
	ikl26+ewY1S5tevYx4addhIVlfk/l7CXlWnSL+sxfuf6UH/QwXSDlqkPUXWR6OaFmnhEw7a5PKF9A
	hWYrbJo/k5JvKIzYKH9KoVS8KOKsRj5JSq54Ab76YXqGBUXicx4tmCD2jv811z9ydM2qkGrD0hzly
	mfKzH5Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTmt-0000000Dgvn-1JJf;
	Thu, 10 Dec 2026 02:21:39 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTml-0000000Dgth-2xJP
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 02:21:38 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f01f296937so14734855ad.3
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869290; x=1797474090; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h/zgUvWaki9lIsVPpraj3/VbTs27c1MbeNAV0W2CLyk=;
        b=AwrA/Q/CyW+NbgqU5DwNWDbw20yMf/fFhcRL+jxpAt3UPiH7lJ+eunUseGjxKVQoRc
         frehLu0DEzF3QUkq9idZJsuP944E5tZmnuihoNIUqCFIIrv5Q6rMWfBdOKg77HFyVC/W
         UTu4AFy5Wa2MHsy3Ff18pjKO6viANkkDfR5VWgm3vmLNLemI1ai5RB1UmPdzA7SoHJsk
         jCkoCNv0mJfbz0fgsA5QPL5UoaA4eRmHxNw/ttponf3Vf3p2HlZw/8rDrjuHtgFfjs1J
         LQt0FcBjd7/c/8M8h73YeNyDFQcXXW4Sb1UedZ8eY+2Nryfh6N/8tNfRgVIkvCXeMNDn
         I5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869290; x=1797474090;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/zgUvWaki9lIsVPpraj3/VbTs27c1MbeNAV0W2CLyk=;
        b=UdA7+5HUTcf3GrCehYWLdjQaEEFzC6lwD/iVrlLZ1+c/+gY8ia/Lq7+QtbSiixWf0B
         xw7yd0Cwyyjqn/nKFUe3k3+5py0zetc1I0mrrCuT5uNGR6onMNBScW+dcffSojlVpHlF
         ik0JrLAERD8T9xwtP+dDXSORhuusAO5HGryqpsRrMkN+vFcDBaHEbuJzId8EOP3+Nfmh
         yC3KhmC2F1/oAYeATQvsonYdcN4mflohPlRrQxaoxvdZtNvKFJ/2/+XxOJjGMvm7tVo2
         JcuXxJy70WbJUtmsDGJ0CDk/ez99n1F3So7MlTqX9gOyNEUoSKbZTtNnEuRY5AxwD5JH
         eOZg==
X-Forwarded-Encrypted: i=1; AL+hErFb9495TJu8RNpvjHPhNhvOt0xyM64q/WCFAjvYPRujRws/AxZTMh7yzUe7uUGFwNDddMDDax6K2uI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGN6wdCXpbQnFh+cK74eVUAG96UgcNmWhpnfFST8STcwOrAP8zd
	1XWba0djfaF5QxcGDcjazgIA5jFeb+ceGHbSR2b1Fj3ssYkUe1eNDnJu
X-Gm-Gg: AZFdTZcTayRyJWjIJpVk+U9SbDWARrBNxRMZtxZnRGTrx1dpikXIYRJNhptGqj4z7O6
	30JCiEQEziI+Np7wLK+2mikrWeM8KbObSOF9NA7/4cjPzPbZu6FTezx22qJaBrNueeaKupV65rG
	6QANUReNOyKTjHbBS1LUr0yuC+N2HXWLJ7sCVjbfN0XWeRELNieM2I4JHIk+sKO+ZkVFTn2CJjQ
	vNV4DMqUx/vTcUX7ixSwVhWOxZ8EZy3MsEh6G859AcQYT8811Vk9EWvYYUongf+XnxoNcuZGYog
	eprNiayOlcqT9Ci1YW+0tXiCzpk+Zgx1cuOP6XBhBXATGd5vA/7hlZfA7Dup2MU4X2OAx1Zdq1+
	sh+aMLoulzNTIyYGgitzsjdCiwiFSZrswmwplWRWPQAYtTjIB/YJGEATXcP2PIOegZ4qYhXMaJF
	KYZcNifSdT2+HSw0wmK8KXL85yTqDMV2URy/GEBgP29i7OsGngF0nE+U28MFstW8CVFoKkidQfe
	3WXaIVKXagIzz/nG3Rb1Gt8d5jk4BCr0k5/sNHmgLS64cYecCvt7nEKdGHinM9sR+VmpTLWlYT+
	BHBsLF+5cFY84sjMHSem2MLvFd3jxEo8CbUyqV2Bn05meId32JBq1253gKlJb3E1D1KKfFQ=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr52490935ad.31.1796869290100;
        Wed, 09 Dec 2026 18:21:30 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dcc3fsm28243715ad.43.2026.12.09.18.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:21:29 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id 266BD4163B7C;
	Thu, 10 Dec 2026 10:21:27 +0800 (CST)
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] mtd: spi-nor: Ignore octal PP bits on < JESD216F
Date: Thu, 10 Dec 2026 10:21:19 +0800
Message-Id: <20261210022119.337822-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203154644.144198-1-paul.cercueil@bootlin.com>
References: <20261203154644.144198-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_182131_752138_60DBBAD7 
X-CRM114-Status: UNSURE (   9.96  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paul,

On Thu, Dec 03, 2026 at 04:46:44PM +0100, Paul Cercueil wrote:
> Octal page program support was added in JESD216F. Before that, the bits
> were marked as reserved.

As far as I can see, the 1-1-8 (84h) and 1-8-8 (8Eh) page program bits
of the 4BAIT 1st DWORD (bits 23 and 24) are already defined in
JESD216C, not only from JESD216F. Our JESD216D parts describe them in
their datasheets too.

With < JESD216F, parts that do support octal page program would lose
it. Could the check be < JESD216C (minor 7) instead? That would still
cover the case I reported, the MX25U51245G is at SFDP 1.6 (JESD216B)
with these bits reserved and set to 1.

Thanks,
Cheng Ming Lin

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
