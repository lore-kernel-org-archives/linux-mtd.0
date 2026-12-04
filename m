Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0506606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 11:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fH2/eaP7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/GZbueo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e+0Jp4ZtBS0N3nuSA5OEMb/MYp4Q/E6XAnRRtvivMPM=; b=fH2/eaP7fcA4uekPv0XvjYIEaI
	YUXZCYCDiaMYDZhxaQt+msv7/i5nFr0Ek+NhOb74YuvcSWHUOmFFSFmau/29bMXmm/Hv3mdvn5jBY
	noh1Q5IM32K9mj9HN618ybV61zP++VuWYfi+WwPpxACCKO7Bfc/v7T1RJroiFozNibPIB21unw7h0
	XJpa0DiIUhG2R+rDYCoIjFt3YwCQlBjVISau823thMuIcgEPKFBuQPqq0W1WQD0sb6w0n0F37n6gP
	qV2Xam4ln8iPcn8isd1hSc9fumv4kwHEhGUSgK1j3Lvaw0LZmS9bHr0+byJXuYPclnYBzwrPjrJNA
	t+1zijJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRDk-000000006WQ-1KCZ;
	Fri, 04 Dec 2026 11:12:56 +0000
Received: from mail-oa2-x09.google.com ([2607:f8b0:4864:30::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRDc-000000006Nh-03wA
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 11:12:53 +0000
Received: by mail-oa2-x09.google.com with SMTP id 586e51a60fabf-4ac019524a3so48474fac.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 03:12:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382762; cv=none;
        d=google.com; s=arc-20260327;
        b=YGt2N+Evt1cIOlxQ5GsdEXBUe/vOdneDFSWPxll6/zHz/bApzXc6IKUmpgPRNunv00
         /oiKJ6vTSK7ER5pDDFZ8zrd4nBmX7rflOxeiAF0ADATJACQyNtFD96LX59Ulultxq2mv
         fKLC9L+wmHlnhAA+GTT1uWBsugaxI9HzClL85mgXxsifUf0vG0awTfdX5IGCEEIbZ7i8
         PT9X5YrUrezNqSIyBe1PSuZHizFbH06/qh9tF5slqcGhJOZHRNv5FVSgdzN3LxJ5YmCd
         XR2pMKbXxiYAW3i0H3ZmnWzRDdb2RGf8oq0Q430eGBbagUEw20ZyO+10q/CzRbAFxcko
         0xyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
        fh=kWQcp4Hc6OwpGH9w2IxfsJ0+WFl3q65rH4apox9D3EI=;
        b=anWkdkZLvlIELV2QAzRIp537mc6RgP2POAmfd4hfCOb1m/h6yRPaac2XzaGZUlhzOF
         8hAK04chJf+oKxQiA0REzBZrB07jThp6INZr+nKarYkPf35j0vBdZE8zIs5IvPTpkJZm
         UgGzEi+uCOmBrL9kIakQOpSsoxDu+Di7/XtIAIif69pjxfi2JWXwEyxOT7H32nYjIbEk
         HVChTXdXqfNyC1T6JLN1yTeMf46ZjLqpQ0NZnMWKWKrlIKk8FwSyl9VfuIbIlH3ttAc1
         lKivZSQxCX5FP4HjBw6fRj6xetWD6WondNeSYuF5wFwcxLWPsJ91Pz9IR1fvYieOk7im
         XDpg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382762; x=1796987562; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
        b=N/GZbueoQqXpFmp9/I9axHfDB8cNe8y+JG2Ekhby9uKmYo4ZUojwPuCgU+jgDDOmzg
         Jy8V6pMmBqfeevLf9OYiVDQZvYKS7LRoz9RbWDT9tVePfspHIkznDhTxjHrdxun6a2ES
         UyprXa2fCi13OlLFmQJ4FgaNpirO+9qK5Sa5YrGijN/pZxdwbSdbNabbdbP/xzHXF/rD
         tPsi29SPAbcsyWiYETLiFNAYDYjPufu62zsUo+3uk0KNnqZdphlrgKJGO2bIDa0OyuAr
         VDCLpbQxq/idOrD4j7IXPjzASJBKJppfLdglywsawVQ8hwlu9yKVBWgx6dPJKK9hoxTq
         V/hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382762; x=1796987562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
        b=MP21dEbs+ZrqdCim7el9q45DJ5W9ug0A4lJ9F6B2ocwE1I5ctGDXKkfWOjJR91z/OG
         uDDIp+K1PuvEEiu/5LBa1cOJP05LsdlyVUKYrT1kp6TKj0OHReyGxeR3VUr+pCYcpBVs
         FDgKn/FD1WiUgdvzbWFK04p5dYNK/vBA/wCm3kW1tOsTP9zRnQM1qtcW1OmPVXkLoHJm
         MeG87zjQH9rF5+w1t6pnyfdr2vWPkdb87NSJvXjLoBC8XDSxnlWbfl3AIQDX9Dp12ix4
         /9/LuUz7PcbXLohV/L8pHkNQZ1ZXnbxs0hunldg2QG9L4AOr/x7svtOj96darDPf5+Fs
         s7+g==
X-Forwarded-Encrypted: i=1; AL+hErEsTAcgTSsXQEHKUrUiaTMLRZkh8Gjl8y6mPViqx4le47jtt/+pEK+0fG5pYTf7gs48uZ4bXoYSTZ8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/O+Om+tXoADK7zd1NAS2V1VyeYvuYr7aH4a4SNGxu8ScQ9UYv5
	vsG60yZybHwAaQ9WsgKkY2toho1fTNH1/ucFjWrYCWCG2K2Brjsd7Vm4zDJkEN8kNFvM6uco500
	2/atNZtPxVtfaK83bF6y8p2m9JxuCV+w=
X-Gm-Gg: AZFdTZeyX8Rzme+nqsP5MH/M1s8Vtk7fOr+nNColGTCKFoIfXZ/YlBA5yPviVpotucE
	V7O4HSUBV1JqlCPnpsPV5APGZkG/70yhgpa5GbSpLHfTmsXK893yvQUlmZKqyKrP+YEzi9w5VvO
	6JkpHDZn2+7A9RNSIMpH7baOnzOXU6b+bxokdVigxKajWyGTbT8FUFRbwlkbra2MT4pzlQlfYsg
	I/WFzUiqji7Oros63fRB3qPLwCPTgJ5P1eRlhh9aShGEW433/2tejjjY8dAHS4yK8eXobpWsBLM
	Z4mmFVP7Wnf882C8XQvBKn8uUMLkpQiXO22dtOi39N4p3DA9nLP+IDb0cH9hAYHX2Eoncehc0ZY
	9p/DaUFJgZ4a68KAN0qm79XpU1Bgll/EhRiR3TD0OC+X9etv4kGaX6Nn6rc9p5coJcXLEpTb+bg
	TqEZfd27rSv1vqDtox2BFcGEU4hSN6JqoUNxa29vtrlkX5fSjd7OIw
X-Received: by 2002:a05:6820:350c:10b0:71b:825e:86d6 with SMTP id
 006d021491bc7-71bf208f1b6mr886796eaf.75.1796382762111; Fri, 04 Dec 2026
 03:12:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112135839.6451-1-dennylin0707@gmail.com> <CAGEkeHcvJnuSFhsUkKMFMQNsA=Q4-Zq3G6XmDwtca0VcK7zi0Q@mail.gmail.com>
In-Reply-To: <CAGEkeHcvJnuSFhsUkKMFMQNsA=Q4-Zq3G6XmDwtca0VcK7zi0Q@mail.gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:12:30 -0800
X-Gm-Features: Aa3M54oICowm3dSNsXKbMGdTebSajTA4dRMEuMcz6dOX-qAOt101mQKpA3z467w
Message-ID: <CAGEkeHeazM1+NdjcxVJHJAZ0=2CUyniEyW2=jn1nMgn+Q3J6qw@mail.gmail.com>
Subject: Re: [PATCH v2] ubifs: account for short copies in ubifs_write_end
To: richard@nod.at
Cc: chengzhihao1@huawei.com, lin.nan@h3c.com, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031249_244536_9A2440F6 
X-CRM114-Status: UNSURE (   7.54  )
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

On Thu, Nov 12, 2026 at 5:58 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ubifs_write_end() updates i_size and ui_size to pos + len even when
> fewer bytes were copied. A one-byte write at EOF from an unreadable
> buffer can fail with EFAULT while extending the file by one byte.
> Partial writes can also extend the file past the last byte copied.

Gentle ping. This has Zhihao's Reviewed-by and still applies to
next-20261203.

Could this be picked up?

Thanks,
Hungyu

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
