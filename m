Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75676606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 15:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1OlUVgo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PJ0+k7g9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpYaan3J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-ID:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SDSXLH7KoiWp+WR9pMT/VLI62GuCGro+nYydmzrn2MM=; b=A1OlUVgoCb8ixHLvSqJuVNx6iU
	ThshEHwYNa8HdqMid2CKM4ffHGc1i+yOxQb3tmFEoh9XHmeusaQjnIW4zLyW05jk3hvjcnrue3B2K
	nvtKCGxT3QV/rVFDM+GsBKCpTQPWKjk7Mk/S6jF7CC7Q0UklUMqjT4zC3f8iC8PN74GPBatD/1NgI
	vzbMU6qNSVlhLtOQluVQ8gO8FOBI02Gj5ygd2hFBYbYW4v0shq0DDNAr3GGVe7PRUJyx44q+miHcP
	YcjWDlv521eHA0YQkym6BHpvzotHoidESu3bf67e2acODyqqyrVD7Zrl1c+hklmIWtuHqISdy24Kd
	WpSxh26w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVNG-00000000nWA-0idq;
	Fri, 04 Dec 2026 15:39:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVND-00000000nUd-0z1k
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 15:38:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-ID:References:In-Reply-To:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=; b=PJ0+k7g9IA/DfkXDeyIel79gr7
	Kni7Vq9p7OltMrOufc/YjIz5qcfGLy4GQTKuJuuFMTFve8LbBNhhMP9meb7d9ozjyUFfIP0W34pK2
	1uAebxvHkXRfVcr7Ddz1kE1jokY835A1oDO4QBYxrbAyXVWZhtrZdGSpIPTOpfMGk0Uv5r7hKGk42
	R+qcjT3Oe7Po2iC4XSAWX7LOWlKlQTBs5lv/l0UetaobjkCk1R0RsVjdW+MPNi0LUD+7JJwCj9zAY
	JZdzVrtqtS5Hh1C3D5/swwmKU50InhCPWx4c+DuK3HMhVyCcxkHawBA+FjpSF8iNd8MOEbu41ON7E
	/5QNxsEQ==;
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVNA-0000000EXMg-2stc
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 15:38:58 +0000
Received: by mail-lj1-x22a.google.com with SMTP id 38308e7fff4ca-3afdac6a41eso10534211fa.3
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 07:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398733; x=1797003533; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
        b=tpYaan3JbJGGQpEndVW0whsyJM835mvlrKZsz75efygmymKoMzZQYeN71fELfb0ptw
         rnAnKQS6AKQDZlscfifHX7qAqmilsCrEStCiZ+GQfk2C/R8JbzlhO3Or8GYFmx8CVwzE
         bYCTV23kVvjGoIdOmGLpxNdAbR5kTgmCXtCB/49tNflRF2tmYgfu/OajnH2TvfC0kABh
         /pUYSq2VlBuaHW4SdxUDfaIhYKzk7dUWAFkQgWyqmpGpm2vbhPF089K6TxT6wpMMZsSX
         6nNncKoEq5dkmJRZIc/aTOnzkS8i/xln8C0oXkYod58MCIIFLOCz23C3K0gseB2rb8Jx
         zT2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398733; x=1797003533;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
        b=HPmc9J4/4+vfmxdiwWHA+RlAIBkWn6eSRLWLaoVVCnVsv1Hl9qEv3CKFvjeWR12JUb
         ZMiUM0Z4XltKAJYCajVR+f3bmBqVN/aNNNuYB11U79Udsv5Lvdwx5Rh/lt7Xhc8cKs1D
         JXJQK4Ah+BpVkcMldLfVHQxu9vx++OnLpko0rV4qtf8J0B+YlsPUjQOLOVXNRaWEzrUF
         Ij5WK82LGOfsXlqhsa1R+K28wfHBkyto+7tb0hdmtIT5X9tekPZdd90qQoiKV+V7tAHV
         gqKQjPJ/ECKBVnlSBlNCQrJY3mZp6BtFkiDwoiB5t1n/mZAdRQ5s3ItL+iAMnOZkwMbX
         lpyQ==
X-Forwarded-Encrypted: i=1; AL+hErF+uXdLlAXLqSXusaVAc/d5zByFeYVxJARa4yhsvimxpHAe0ojim+ddRpUW+GzaOogFvo+s3d6P4JA=@lists.infradead.org
X-Gm-Message-State: APuU4Z/8nHZIOalkylzaCEeVxYuLJ7Pz14jJTNZm2UyKvVki82qHF9wP
	dAX0kY3atMM9MXR9SxdjCzhSULj2jKzcwzFws6FPfEJYhbMQHDTKJcxjz17+kYWnz0ivKQ==
X-Gm-Gg: AZFdTZc9AikWihB5MHFgnyki2lioo45BFOmMEs7wpN1+hQ32v57DIUo8VZsDOiSA/hv
	Ym3uAlVoF5IFsD5fTMff5tsrptz3TJgP+dTXl3haWgMbY05DCLqdVDRg0anQZhOW486OMXuqTuR
	n0hbbSzMh5xqdcbE+o4bD5E+/g5MyQvPwXFPj51yup3y1PCmcRnVqukeoRSxPo5fPGSIkWVKS5V
	eVLctG22veuk3wA/3HR7UX6ky0M8w+vlpFBhiEQ/v6WmNJr4zjonZaClO/k/P6xZWjgZ0392Q44
	7j0dldwQewRcNqkP+93X8xKpV+jeDHefUXrcMalcEubmKuQeYimTdHRSK3xv52mN/b+wyYzR9/n
	KBlIDTiL59qEkYV5kTfuspV8/aRYPS3DqA5lDz5y1ETS/Sm4M9CicuivhkweObSNZ6aHax8KxVg
	D7pxeRDkK89coMedgdVDBhojB60kARFigH/7mxtzFg8bASejyCbLy2VgI/8tDhoH9/FfZtbMgeP
	nr2hoD7TDuWQDzYcyObOsi3T9DObZuPxNO1zkcG8Nr3vGePtP6a8cKKvX6kXKJkFHjesf/pQBco
	+5owlVfvEmn8I/Asg57dk+I9A9bgYTCcc0UbC8BwZjmOz5e26Kq0x5U=
X-Received: by 2002:a05:6512:32d6:b0:5c0:53e:6662 with SMTP id 2adb3069b0e04-5c38615b640mr662971e87.12.1796398733176;
        Fri, 04 Dec 2026 07:38:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a71117sm737037e87.33.2026.12.04.07.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:52 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-mtd@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
 <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
 <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
Message-ID: <179639866369.3.18003464810162787848@gmail.com>
Date: Fri, 04 Dec 2026 18:37:43 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_153856_670193_D59833F3 
X-CRM114-Status: UNSURE (   9.50  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philipp,

> The dt-binding calls this reset "shared", but here we request exclusive
> access, which is correct?

The binding is right. Global reset bit 14 covers the common flash
interface for NAND, parallel NOR and serial flash. The Almond+ DT only
has a NAND consumer today, but that does not make the reset exclusive.

The next revision takes a shared, deasserted reset reference and keeps it
for the life of the driver. At probe it resets only the local NAND state
machine through the NAND ECC reset register. It validates the NAND child
before obtaining the shared reset and describes the affected interfaces
in the binding.

The candidate booted on Almond+ and read 128 pages across four banks,
including the same raw OOB bytes as the installed driver.

Thanks,
Fil

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
