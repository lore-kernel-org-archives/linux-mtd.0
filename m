Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0BD606A33C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pshgTquk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4Bapr9o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hXV/2WJB+5PnhE7adY9nItgbDV/nCADYg56aJVnD1Es=; b=pshgTqukRBs9RA2XLbbXuXZYOK
	mqR3h8wevCZvM7U27AldNxXAvzJdqWITCQTOeTdtlDzv8QPjprH8mi2y26hCU6aR3YBn9ZVN55kp9
	ImFM4DwUenNd6wQa5yBVAl/C/TL1WNV7fiMueccYYiFGJeag23u/q9Q8H4X8SdtAnSUKPmXW5eCjG
	e0TbrFKmpclnqCv08hPIs4CXeSu2FZoQHMEg+5K/sYSKYtOxd9YFWcdI9UBz8lhuXU1wCzbK6scy4
	WnRyOKJIrgVDDXmR4N7swvrp+U0OCkyf6ZjepNb1iXPkGWy8RVU3mCK1me+b1Ou9zwYa1hC3ur5kw
	t4yvggfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcIL-00000001ilE-337H;
	Fri, 04 Dec 2026 23:02:25 +0000
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcI3-00000001igq-1rcu
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:02:13 +0000
Received: by mail-oo1-xc2a.google.com with SMTP id 006d021491bc7-716c0217635so1411591eaf.0
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 15:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425326; x=1797030126; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dJUbH/CuX6r4zjSu+zv9ma8buUxxxB+verXRwGHtehc=;
        b=N4Bapr9oYfdOJmvKtF3RIwy23rqSuk0NDIk/f3gcAGFfCe/W58Y8go6knu5aOlzbgP
         2PSZgFABNb8hDhiOe8fPdSyKoh9OJM3qORUAyenzVRnVgDOWq8OAO6bi7m6qs5YfBdnB
         2iWaDvRqIef0cJO1eQp2oD5PeHCbQRNN0lzbsIng2WBy7cUgleIJPU3bkslF75OUbCbs
         GunjyMnJK0TqEspo1HhPIfg9xZrDW7d0RNK6isDq5bK7+x1ZUvSeBt9G6CzFVPA5JQ+Y
         EPwKAIXlhKiNLQ7cMErMN0DmmUF8zul+soLbjUWJfKDQfT6IhJNG0W3Z1Nj/asz8dAlA
         qBWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425326; x=1797030126;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dJUbH/CuX6r4zjSu+zv9ma8buUxxxB+verXRwGHtehc=;
        b=uKOIYC/tF56/o3eLU9Imk76i+sWM+4RdZN0cmrDHavNc4doa/0CEVA1LvnqXPZu5LG
         iICBonaZtwnl0jTT8XjfpY8T4ouaBdOxkMmbdPvSSTP0YH6m25d+hCqb50HY2//xt0A8
         8F1yVmA25PyQXxxyrtLBG6gMl/QqRNchqvOB8Z/CkRYiEN0B7LxxTMM0hPH5JzJwnPl9
         ovfJtssTXAsgPbWuPuz0rA7JSOboF06pjWmvjpPjNXs9uZUMK1TdfmPzjollaW+uR7cL
         1Xo0/0eN1Pw16krWwWuXvHI8SGgKoIbSgvu/zbWsczBaqxVLy3n2d9xUg+MNoccrDGFM
         lbxA==
X-Gm-Message-State: APuU4Z+eYoBEmgRSQ9Gt8aDW511XZDyUEtmcA77CKJWq30mwXVzu/XEX
	JwaqS+thPaTuGxPsrJvXYpf4+5QzKX5eJycPLoGdEIIs2TUDpYgyVTmADPM6N6PzdAI=
X-Gm-Gg: AZFdTZebU4fdTqJine3b87ie7DejYKVahvT807BxYNK6dDHqLKtBfdE8wvzsVegct7+
	cuRiShzLkum12msXrRNUmbtmGnFTgRhsn02HZq1iSLSCcMMNXxMwVXA8gtbLpCarI3vNjYSGnV0
	WXBbTQW9uR1TOdTe3Tmg13acjYxxmMbwSTU1VyVvir0QbAD+e/QKcJIqFa/h6q3HLTX4qnfz558
	tY1f1PPQxw/SkKmXpytJ1avf9/3TOrovti9gGUyCBp2BK1mul+YUenwxiHgwF2NsgSlkRZi8HOz
	wq/+ZYktRwdh/5FppGaOcSrDNUUU7efL9XyJ3GMXU07SxSPoQdc97AFWLbam1aLDmuHz2RWp4Qu
	G8NnYP5d29zkOIog9NIxrhE6yDEMsgCz6F71r14dOwBHqd51g9p+rNnkK6iaSIoykUrbZWJjtf7
	gRzLlQG8QvtzxX7N9q/6i5Z+AsjddEwNb/T8UV7aU9i0YLS4TNuzXA8YjMfCEwoGPq9JKNgKr1m
	X3Ag75Ff5So2bpar0hgGY6t81ywvVoWqg/st2jmrxD+2t++EH4/bJdYyR5sUFWuuAOwR1Jn6fkP
	dvGxqLuXwaaif7OTH6/su1u81MEApxnLtKF2uRgF7nkms+7j2h6KFr31V03idgxDGDg4xi95xK2
	gjAqqFfmOrYsWIQw6GaFOSw9ahZVWA3uI/m01iGqe2fZ1AAVSKHHlAO0ImsT01vFryKhe7PkyMF
	Rpt+vOOFhWSdFEIOGUtlP8tKaBDOJ0vbf1vsjx0w6dgtnY7vimcHFUMA==
X-Received: by 2002:a05:6820:61e:b0:71b:8112:ff69 with SMTP id 006d021491bc7-71bf20875a8mr2249261eaf.37.1796425326146;
        Fri, 04 Dec 2026 15:02:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3651726eaf.3.2026.12.04.15.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:02:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 0/4] mtdchar: keep data and OOB aligned across ioctl
 chunks
Date: Fri, 04 Dec 2026 16:01:57 -0700
Message-Id: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OTW7DIBAF4KtYrEvCT0pIV71H1QXgsT1pwREQK
 1Xku2dINtk1EiweM/p4V1YgIxT20V1ZhgULzomCfutYmFwagWNPmSmhjJTC8HL2ESuPtad55id
 HK2E6px9MI18kN8YabbzwEHpGyinDgJf7D1/fj0zEEUJtbNvwrgD32aUwtSeSt+0muNQ2nrDUO
 f/dGy6yMa+XoSO4Ouy1E/pdSx8+x+jwdxPmyFqZRT179n9PkWe1DYM96J135tlb1/UGjSlgXE8
 BAAA=
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_150208_278970_25E442D7 
X-CRM114-Status: GOOD (  11.66  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MEMREAD and MEMWRITE split requests into bounded data and OOB buffers.
Their chunk lengths and flash-address updates must keep both streams
associated with the same pages.

An intermediate read can consume OOB from pages beyond its data chunk.
OOB-only requests do not advance the flash address between chunks, while
a buffer ending within a page's OOB can leave the next operation starting
at the wrong page. When the OOB buffer is the limiting factor, the data
chunk must stop at the same page boundary.

The OOB-limited case was found while testing a proposed BootROM-format
MTD view with 1024 data bytes and 1152 OOB bytes per page. A 64-page
request has 65536 data bytes and 73728 OOB bytes, but the original
65536-byte buffer limit lets the first operation consume all the data
while transferring only part of the OOB.

First simplify the page-capacity calculation, then bound OOB in
intermediate reads to their data pages. Keep non-final OOB chunks
page-aligned and limit their accompanying data. Finish any remaining OOB
as OOB-only operations once the data is exhausted, including when the
last data fragment ends partway through a page. Advance by the pages
consumed by either stream and limit OOB-only writes to one page per call
for raw NAND.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (4):
      mtdchar: calculate OOB capacity from the starting column
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: keep OOB chunks aligned with their data pages
      mtdchar: finish OOB transfers after the data runs out

 drivers/mtd/mtdchar.c | 82 +++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 67 insertions(+), 15 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
