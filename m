Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C911606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 09:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tH4DqtLN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=abggN2Gx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Lp8Hh4B2DC8f4BPxEs0nTwcKj9pQroGUPunavAlQHkg=; b=tH4DqtLN51cOf23F4q/j0JLris
	gYm3BWzqQuFwT1nM7XZNTMRcc931EwViLsfl6yx7mHv0tb8YaddGXSxa9GSOYCqGkJovYzj7Z+fnV
	r4zsaVjkJrQfbm8nCygHvpbXkaLEx/L4xT9LpqYtWgpVnEoQWHTW6hdH9LgLNGLtOlFfzwUVeguyQ
	2i7MHbRP1L3FutNlmdLSd0hpqxDsxHonNgljCK8u9JpFFGMl8aVEVeX2LOZNHlZyjRlvYqZq/BIem
	lC6eFZEZlmX3r3AtQGHyUL1GxZ4shjoQU9VhMecXMZ2jSDN4CCzifP5w6dVnYTQ0q7jlTDG8mBQnt
	Zjs8bTVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy8h-00000004227-11gu;
	Mon, 30 Nov 2026 09:57:39 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy8V-000000041xE-175u
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 09:57:29 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c4322d310e7so757738166b.0
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 01:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796032645; x=1796637445; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbhAs6YaEOkH2dPSRlaiptE8J2MJfpjD/gaI0/9qI/E=;
        b=abggN2GxkXSmacJoDS6YrwztR4+mEX3z/JvnXr1zuYaSHcpwtetmwFmdjcUeRp0N1x
         xZ5rcsnExAveybCkxCMNd5N3DU5UivpnDqLMjlS+6WipFIQHJIEtxfSJt68qGrAACwGl
         TmiXJrAKMfpPEfQ+psc8+lqCJiaPg3p0dKHNvly/Ml/7LiyAK+Xp6YhAMt2s5bb8TMIt
         SAXLe1N17ZoqQ0iE6+Hn5cs0JvlltElYqfsnPyVzskrs3rTfB7mVkarEmQjPJBsfdB03
         cVO6wwchLo2aXuhQKx3pAM3eY/R/y4h4ZKwSaGmPPks5wD7L6do5ponFp6BM8kkXUFE3
         OF5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032645; x=1796637445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbhAs6YaEOkH2dPSRlaiptE8J2MJfpjD/gaI0/9qI/E=;
        b=xVA7Vkobzldn+IK7gSccekv5kW++5MsbcpcDl0ALsOu7YeM93jBD2YKEW9TIh8wfjC
         oUj9LcmGH1C56xH1q6l/vT8uqhel5OWvsvoqrfdYUbj/wLELwaobbiijvr1DWg29lp/G
         qUF22d/lamTp8Win0+pXhvi490SA7xSM+9se2OJjXM5/DqIpYwz5obvMk87GZYTBHHOF
         EG2xnaMcsXLEVsnwYWosubxzBpQGu+UE5r4fRESqMi3x/q9eHITNw0Mo2NqcO509RaB6
         0GYvdyvIY24z1vkil6NkESekephPX2RbwUk8Iiqt8Flm+LPqkdxEd8zHS5tWBlvMQFbT
         n3uA==
X-Gm-Message-State: APuU4Z+uFxt/Q1ItPspgAesoHjVwW8vlq8JeF1vOy5VxaTYbW/4mLq6H
	ByhXvN03H8+N+UkTEZEq5MwnCDaXVumdNpg8ZWxxAI0mHcsLBzc2eo3DSXBDag==
X-Gm-Gg: AZFdTZdcY+rIurvIsarzmXdq9n4eGt/zTHPSbSMJwQELWZMhx9wfklo1OfrX3E8E13O
	ReUCbA/eVyCjuuyFUm2LSRkhogAlw2ETzKuMQ5eYofwbE3fFddluCWQJ7nW6HSo44hftdKeVQpP
	zIFPzVg7N+7XMWKiZScnCBJ+m7o15cGQMgHdq7eMlpBnz9tCyBymw7T8jeIQCQEhtPK6Vf3rq0f
	jl8EtY2EwbaaM3C9JTFme35dsZCYOa6m5y7HfZs6m4uwAdyPQItXNdZH7vjrPDrMFaJ5jdeOsWU
	na0eeE6o+6+SzoShA7TX52NVnjRiJu/EYByWeltadyOsUbCJppt+VFSIPCYAL/04VVHO1aCcMfS
	/0cGir5YRh7azfF2xJPHqlBZCCqVOK0+plcq4iIrR8G1Y8bbKTsRpSsmNWuasV/8xVQdW9FJ6Cj
	F/0bVtu1dZHViDM/uFmOn7ynF7w9pfPeB2amjZFAXIwQMgtqvrBxsbqoUINdDxJFf9y9Zwwcu5C
	E0zII3rV2Lpg0s5ROD+yLVEn/6pBH+v9YCI+1qXZVYvyi9c7OqAurSTNktLI4NC/DoeCG1pjDch
	u4fp07EiawxM6eJEwpnJEfjrSAnFm0gdVYkG1uh/LTHO/+u75tc8ASX6+dMQDro7TelXZ4AbRvd
	UoyZsIlAF
X-Received: by 2002:a17:906:f5a5:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c513ac7e167mr3011037866b.39.1796032645100;
        Mon, 30 Nov 2026 01:57:25 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de. [213.209.99.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85ecsm1142091566b.70.2026.11.30.01.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:57:24 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: linux-mtd@lists.infradead.org
Cc: David Oberhollenzer <david.oberhollenzer@sigma-star.at>,
	Zhihao Cheng <chengzhihao1@huawei.com>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH mtd-utils] ubifs-utils: only link with -rdynamic if the linker supports it
Date: Mon, 30 Nov 2026 10:57:24 +0100
Message-Id: <20261130095724.2076609-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015727_330760_C0578FDC 
X-CRM114-Status: GOOD (  12.10  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

configure unconditionally sets DUMP_STACK_LD to -rdynamic when building
the UBIFS utils. Not all toolchains support it, e.g. the ones for noMMU
targets producing FLAT binaries, so the build of mkfs.ubifs and
fsck.ubifs fails there:

  arm-linux-gcc: error: unrecognized command-line option '-rdynamic'

It also overrides a DUMP_STACK_LD value passed by the user, although it
is declared as a precious variable.

Keep a DUMP_STACK_LD value set by the user, and otherwise only use
-rdynamic if a test program links with it. Without it, dump_stack()
still prints the addresses, just without symbol names.

Fixes: 24f4d8abd9fc ("ubifs-utils: Add implementations for linux kernel printing functions")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 configure.ac | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 09f2191..ca70b8c 100644
--- a/configure.ac
+++ b/configure.ac
@@ -140,7 +140,17 @@ AC_ARG_VAR([DUMP_STACK_LD], [linker flags for rdynamic])
 AS_IF([test "x$with_ubifs" = "xyes"], [
 	need_uuid="yes"
 	need_getrandom="yes"
-	DUMP_STACK_LD="-rdynamic"
+	AS_IF([test "x${DUMP_STACK_LD+set}" != "xset"], [
+		AC_MSG_CHECKING([whether the linker accepts -rdynamic])
+		save_LDFLAGS="$LDFLAGS"
+		LDFLAGS="$LDFLAGS -rdynamic"
+		AC_LINK_IFELSE([AC_LANG_PROGRAM([], [])],
+			[DUMP_STACK_LD="-rdynamic"
+			 AC_MSG_RESULT([yes])],
+			[DUMP_STACK_LD=""
+			 AC_MSG_RESULT([no])])
+		LDFLAGS="$save_LDFLAGS"
+	])
 ])
 
 AS_IF([test "x$with_zlib" != "xno"], [
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
