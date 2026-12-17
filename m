Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09052606A333
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 10:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AC9Y1Zl8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Puaxsey/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=knCQaItiWz3Tv6fGF7955d2ajreq8L4KH76V5OhpNLg=; b=AC9Y1Zl8pS+B5A1vjLqcnf8D77
	PQr14thOwulPlCZyHX1bZ6Cz/Xv8LaXfWH9HGjwAowG9W1+JEUpVmwgxVxH0NPc7wPOiAJS/zHZVS
	cUbGKGE+7jBAl3V7unMzz2/OTwtV1pq+6dZuxwickkuWTFTgYr6zyn6SfVg+OJwbFk2cuAm8xjmMp
	CpHS8ODLYoYPP745B2M3xt9jRVEsNCEDDs17yP/IV3TWW/y9a25JhOni1zrEIfWb8KaZbA+vkS8ID
	j0TID7WavuzIP7D9CscHM0HqFSy4g/6DKevlKkxr9t4un88QDNXoLUO6GKV4o444ii85Yzg17zfDD
	TwG/6eVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8uL-0000000GRYE-2Ihy;
	Thu, 17 Dec 2026 10:40:21 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8uF-0000000GRXV-0JFQ
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 10:40:19 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so288671b3a.3
        for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 02:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504014; x=1798108814; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6U8akUFmu8UM/dTKn+bHP9hoVyvifmw4nOURht7qkE=;
        b=Puaxsey/IBs6Y0qYI6Bs2myq0JKT/pI4c0hLoLgXDtKzL+bCMjHNPSh/n7k1UQyecJ
         kDccEKqmwEvcYYxIftQhXecHF4zHzalgpwPVKxEinZ3ZuQIPwU77muurX0x/zRFFTHnE
         pQHmBQkNP+vWHLaM+kCVzkkZLYEoCch4sKQ6iYcCytdACHJ1jWhbhJKYLfpuG6cCGGJH
         d7cvjOA+1OyaQaFgmtc+SHXLMDv7+GXpy50iQfUJ99r9L95mGGh1P/MTjdrV5Ewl0y1I
         LeLgRXxBj0mfvOUvNy0O70i0WHgUC7U+V4efHhxQqHjWxuyXELfRKolvZlweOvOdIANv
         mlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504014; x=1798108814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6U8akUFmu8UM/dTKn+bHP9hoVyvifmw4nOURht7qkE=;
        b=Bnb8RKOpKvGlerg5AHuY4DmMz69X7bKcUt8Zp+GeXzcbaXv1DR0rRYECxe6Axhr1kn
         GmVnOQLwesxlPo4R/xmE9UpCPbnPWA4M+jCrTY8yhxgGfT+cKsicDX0lnKIakruH5KWf
         qNv/xYfoUSNFrcA3faDmwGjMCRbvwPLu1hZdESRv7s+wuvpmHQYSMzt1hbFcbT2SoF1d
         3y36EAhHfi10o3fxoc4k2RAZqa2Y64OuwkU4ILtKScI90yMNXnohylj40R3LVnj1w3Nc
         dOYIPHowbgop3OEkSRFLDsDA8yjQNJT13VDqtYsh5gp2/56922krf4CdKkTvromv75kK
         SxOQ==
X-Forwarded-Encrypted: i=1; AL+hErF2TD48AZBVO7yg4cyyOHlvU/hY7gtc8lWtpk63cms61j1vwDKnJqvLJTN539RlRFwuDeenZXAnf0A=@lists.infradead.org
X-Gm-Message-State: AB4q+uHnIkdnWrlZF/N+Z6PUhWwjsVI1eOLMQ3UVW7Jf4zg8uQ6YCyOR
	MOK4rr1CEnKE0e1KWAV53BFsXrm28EzGy740fzI/RYzqJVR8pdh95ZC4
X-Gm-Gg: AZFdTZfhobmv9jRc5O0QBzeLsAtz1d6p6q5wbKy6u8NhJ5Q0eAtC1kPPa+9jLJAnK77
	U5a4Y7G+tVK8IpmpRv+chexxL6cy+m9IxY7genuaJHbe4bJMyee+sXAmimgk/Y5IjjJT7ioccr4
	ofwn4b3kOr/+xsLGMrONzkS0Dq5NkqxISNWsNkFBAVVJ2ALYD+ms/83NrL8bSYub4yWlXCF48DN
	yH4fvXkJ++bOM3MGdmO1I84yhLPoYeXixnkZfrztMlswc06kOlHf0lqm353/UNcIMI7GcNM0XLE
	0wToC7BYRSgbJKYNLA7MY0aEw6nYOEgwmn07mbIdkyoludhpRtCrSg+1IvzKysynZpbH/lXRIle
	hUZ2JtXIpsHY/RVCudgNggQkEGCUnuGi/7G79w4Q+FIKJ7qx6YYyyqG1rK5HZtBOfoGTTnoO6f5
	tFcldpJN/COV7v5mIU4U/AhEhUTg3UwHt46Rhob61KpTYH9/eOM+p2plyY92yjOrRjDlMB8moHP
	pp6VlPd72tGUNH3ReonQJ2RF+NhGK2wxHV9tmCkEpnn50cOPdH7eOJrRcrbuvHZGIUrqsA6hZrj
	49WR1s+G3Pa55XkhyXYU3c9H0DRaEUBV6JJbt3gD/gtzoEH5ESAAotofI/hBkKZMLUMaB5pgQL4
	DzPJQq1a6zR7Fxs48EIpFCadKDfB28Nshog==
X-Received: by 2002:a05:6a00:2e92:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f2123b417bmr1056580b3a.47.1797504013712;
        Thu, 17 Dec 2026 02:40:13 -0800 (PST)
Received: from localhost.localdomain (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm7792003b3a.48.2026.12.17.02.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:40:13 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Takahiro.Kuwano@infineon.com
Cc: pratyush@kernel.org,
	mwalle@kernel.org,
	tudor.ambarus@linaro.org,
	miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: RE: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2 Gb parts
Date: Thu, 17 Dec 2026 18:39:37 +0800
Message-ID: <20261217103937.767283-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com> <20261211003619.178630-2-ericyunlinchiang@gmail.com> <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_024015_118603_CF017D40 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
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

On Wed, Dec 16, 2026 at 02:25:21AM +0000, Takahiro Kuwano wrote:
> In s25hx_t and S28hx_t families, 2Gb parts are dual-die stacks.
> If SFDP reports fewer than two dice, it should also be overridden with
> n_dice = 2, although we are not aware of any such devices.

Agreed. With only the SCCR map, vreg_offset has one entry, so raising
n_dice also needs an offset for the second die.

For s25hx_t, v2 takes it from the datasheet: 002-12340 Rev *S (Chinese
edition), table 87, page 206, gives 08800000h for the volatile
registers of the datasheet's die 2, which is die 1 in the driver (SCCR
multi-chip map DWORD-1). The override adds that entry when SFDP
describes one die at 00800000h, and otherwise warns and uses die 0
only.

For s28hx_t I found no public document with that offset, so v2 keeps
the SFDP count there and warns. Could you give the volatile register
offset of the second die (die 2 in your numbering) of the 2 Gb octal
parts, or point to a public document that states it?

Eric

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
