Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB2E606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 09:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AFuMVSKG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaDk9dLO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mh2Bi4IAItFYprZV/xN9idtv5MZc0OsdaKwVpa9ktUA=; b=AFuMVSKGciN8BtKuQh/D7A5SXP
	SHGyKyVOLt81UEy8vs/632XsdRP58OuCNaP4ar0tbWnkW0oYlv3+R1fe8VXz1JF4fcMRBu1Ggza3o
	wSxb1Z2kz7DLILv4M6W9j9y1gDDi6r/BOhbihtlTt/v3feyPOPzK9az2LaoB0X7vVHnxNbh7QO018
	06k9dr37qWfK9KGOqpfE4IjIkefov+iJMRC4mrbxRR2PSEE9N7ftm5lVtnjH0uQRTcrrCAf4UtMVm
	z4h/31MasdM+8Ll71xvNu3rogzH0pD2nXBpW4kriVCBKbpzpJXKnCBFyE8hYlP36hJ/ITnS21ekJL
	uVi/0QyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgoi-0000000AtDq-0fvK;
	Wed, 02 Dec 2026 09:40:00 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgob-0000000AtD4-2Z0D
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 09:39:57 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so4988521fac.1
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 01:39:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796204392; cv=none;
        d=google.com; s=arc-20260327;
        b=lzGKuqcF0UEJfK0wDfSa6CD/7nb4hjQz1vLRPMMKIxJQ4tmPXM58GHt95I50xFcFi9
         nvQzERK+7QdgDfIC452WAoTp7ZPd5S0GZQupVPeK97fo0YIFcxm/GS7PM+Bi9FyfDQtF
         AOzMwiWheDkuBdMEP0HAkpymeG82HZ7Zlarg4JeHAPLx1wg1wiNVFrP0BQJroxRNLllB
         LHET09S4rqtjaSnYKOmCm3GxhtLgrTckLpsVHRAIpqle1MUoXyrQOlGNQXpk6rwrD17j
         QUB9tF0yNXcQU3UWb/cGxCDUL72RdXtLgJynFkmIwQmBwW1EkrHCHCSSlVKbBkxjcQfR
         ammA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
        fh=MWcCjSIDJMniUyL0FXLj5jGHvRAE3fEQiiS2V9agHGo=;
        b=LRVbg2OKMY8Z/3V5ok0rwqF5xZk/DQKou14chRdCvL49wG2LUsdxapnijaTPyVEn8z
         t/mT7N7qD6RQv0bcm6MVhk6mi1hIpgO47uwWkVwbpJOlVTZ5q3WJsGdAbkLwD1EbqqSX
         psU0iddSEHW4Vl5b/WYW5xeypvitd4Gp/tFIBoeUh4OXG4g7xoVmH7pFhUXnxf4Gj4B0
         ye1lLLfIXqSq3il62ukVl9eIczxGT1VQ023TjSIWxJLCgUFdRWBfv+1H8ggM19agV1KM
         HtI0QZBvhHKvhI85Wp778KxFKCPlHY1mt/9PfS/n7kmH4eHaRPEZ/bZiPnarOGxuihZD
         /GcA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204392; x=1796809192; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
        b=WaDk9dLOI5+h5sU49TQfwqBgx7wJNw+W5EfpQc76v4905qXu4Tn0lPQa+7SzfaReYw
         aUaI/RT2r/884hEikBBnq/S1j3VxjYagmc/c6SoUQVooZXjjYklm98e3SgqPRkzVDs85
         0bsW+qCk4DvmixR4WoWdyJd8Rx2bLBQePtjNqkHDqR7bUXggSJtF4EDbhNJCtpwU+2Pq
         EGqxRKco0LRQJFx3zE92iOVPqpwgn7zKJPcs66t+Ggf9KEXnFE8eGQCQe/kZnFmCIxK6
         +kmlry6TK+63736R7XS6mYV16jXCiXZ9QhhubqOVi2qiEecX0bfOySfpUT201M5VWFs6
         PVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204392; x=1796809192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jRRemVTImE0oZFR70BqhmvFryDREavWI5W4u1GQwqVk=;
        b=QeuKEE86SpEtusMCDqwQC1y//Am6AGyqf3mU3B0fRsDv69AFrDR3RxWyphR/3N3WiX
         /ozYwBSD3VtxX0Z3Y8ODlhGormg4mqKfDa4hLNjAyj/c/KyTP0dFX7pQp4ieedQPXr43
         wmrDkmmKTZbFabWHBm0u2HhM4Xq7EIhNRDojWRB78frtaiQa1OAyOKHoFbKHaLwfHcFa
         2xwyVrKuAO4sXmV2RdEoX7dgIDDUgo5T5bAnBZ3AwYgwUv34LnpoECBaXqt3qB2CBuSv
         I86TKEnoEJqpiqma7Oz36VXYwD4w5NMROuoItUCKwul57gKrWCg3rmJBikbOsiRPaboh
         lReA==
X-Gm-Message-State: APuU4Z+5wKr5rBlLNt8X2B4ypdduH/OL7bh8hWt4zi4VGrNYyb4PH1+k
	GcVlb15xRasaAIf2d4AKb9u0SAkgQ7rkA3g95ZZoX2IYsR/5wQjPw3/ut9gNia0m4VVw8Bze03B
	PjPdKn6cfeQ2e2D77P2zH/Da/P9U+9RE=
X-Gm-Gg: AZFdTZctK01SqOxeXQvNLaGGLQz3kO9usfzx1DMbHQYO57MIXaE0jI1W88ypF3EwRXE
	zDNP0QYVsq0y5GYuSv8GBrXYWSZlkM3eURGOsrkxaeq2AVfwTs05r+ziohYBdyzppeTmkwiiilg
	j1ZEOpmyIZ2xW7Lt66MG+mCnUgR1UCUeL1Vua4E3Wk+FdJwrJCYz7v1Ou+8H86KS5+sZTXrgej1
	R5Xv/xkimKrBMzIkg2kt2iZPvj8IhmdApONNkJY8+3XWm6XEzP55zw8ltjMuEnWDnzSgDLhAwX/
	wwdiH1dxngFCRZA/TXxYGuk8JkoDZtUYeybQvs9TpU+PibwEOLucxU+G6T0CbQquytu6cQOhV+J
	hRdMW3kjjTyxeuJqxWGXvNuwhG9RATaDtpjys2uaMxpCXbiZ01/UDadKmR2rS5lkfSlaM2cJCi0
	lCtF/VVxqHsg2G24O+UgBuMyO9swb77MSPsN+ZY0pcpSjk3yf1C+9r
X-Received: by 2002:a05:6871:5306:b0:4a7:455a:b186 with SMTP id
 586e51a60fabf-4bc82c91abbmr37377003fac.26.1796204392464; Wed, 02 Dec 2026
 01:39:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Wed, 2 Dec 2026 17:39:16 +0800
X-Gm-Features: Aa3M54qeW5HBsr2ZsfXVFIUYoE657UblCNhASzLl3K3POk-B45R4Is0vyaLeHiI
Message-ID: <CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-mtd@lists.infradead.org, bcm-kernel-feedback-list@broadcom.com, 
	David Regan <david.regan@broadcom.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	open list <linux-kernel@vger.kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_013953_655571_6C89ECFF 
X-CRM114-Status: GOOD (  21.11  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:33, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> From: David Regan <david.regan@broadcom.com>
>
> Add support for the FM25S01, identified by device ID 0xa1. It has the
> same manufacturer ID, read/write/update cache variants, 1 Gbit array
> organization and 1 bit/512 bytes ECC requirement as the already
> supported FM25S01A, but has a 128 byte OOB area per page instead of 64
> bytes.
>
> Unlike FM25S01A it exposes an ECC OOB region (64/64 split with the ECC
> bytes in the upper half). This is the same layout as FM25G01B, so reuse
> fm25g01b_ooblayout.
>
> Signed-off-by: David Regan <david.regan@broadcom.com>
> [florian: commit message]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
> Changes in v2:
>
> - re-use fm25g01b_ooblayout rather than create a new one
> - update commit message description to be more specific about the
>   device's geometry
>
>  drivers/mtd/nand/spi/fmsh.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/mtd/nand/spi/fmsh.c b/drivers/mtd/nand/spi/fmsh.c
> index 6352e9c9e502..a2bdf3a44503 100644
> --- a/drivers/mtd/nand/spi/fmsh.c
> +++ b/drivers/mtd/nand/spi/fmsh.c
> @@ -216,6 +216,15 @@ static const struct spinand_info fmsh_spinand_table[] = {
>                      SPINAND_HAS_QE_BIT,
>                      SPINAND_ECCINFO(&fm25g01b_ooblayout,
>                                      fm25g01b_ecc_get_status)),
> +       SPINAND_INFO("FM25S01",
> +                    SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xa1),
> +                    NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
> +                    NAND_ECCREQ(1, 512),
> +                    SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
> +                                             &write_cache_variants,
> +                                             &update_cache_variants),
> +                    0,
> +                    SPINAND_ECCINFO(&fm25g01b_ooblayout, NULL)),
>         SPINAND_INFO("FM25S01A",
>                      SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xE4),
>                      NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
> --
> 2.34.1
Interesting, I have the same patch, byte for byte at:
https://lore.kernel.org/linux-mtd/20261123165702.641230-1-hjf3108@gmail.com/

Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
Tested-by: Ho Jie Feng <hjf3108@gmail.com>


>
> ______________________________________________________
> Linux MTD discussion mailing list
> http://lists.infradead.org/mailman/listinfo/linux-mtd/

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
