Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BD1606A329
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 13:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s4S/upXT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hskqyTXM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LYMuMvxRwItKevra183DXJaarNX2+MYyFFKFYk7JarE=; b=s4S/upXTZdxWnU66u2Kpgn0GDl
	pDKqnVJLDkpaopFz9dtTlIkFKXdG49FvZX+Nf4UiGYwHlE8g/lN6u3ZiBKIufn89WASk078eQlaRo
	IYMr3+x1ZhyJ/CQmZR/mC2JD44lBjnKSUOUBhbNEZhVb8P0DFIwxbp/ije97tR1VBbiGQai4D15fG
	K4Acccuvti2GNoZF9ul2VVOLQmWAmBnmDas+NGO+vvgrfr1RX8ciTDahWPyFulTtKpKPx0vj014Td
	pChBLEBDksXrLaecexHFgKkBxmApalBGMjD8wCxvUk+QXEYrtxITjzXgLw09G3jGrdJFnlnepHe1Q
	isjs17mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoq8-0000000DpHj-2puX;
	Wed, 16 Dec 2026 13:14:40 +0000
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoq3-0000000DpGW-1MoC
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 13:14:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XbFntSI5+QmKYIESFQIZ9p5rKV/+QyUUNjmXwJztR25BHhUbBJeETqSOJVjaOC2K4pNlCBuC9mAqEOiD/89QSodPHryJSaDSrAkw5WeB47nR51sV895xtof7NfxH6QMwKVrwyNglfHz4qzIOsD60B+dQXT50k+VaLz55FKD/mfd4lRkmtF5w3jaxtKScYIlXAyk/lhwLWJB67ikIqcWlKMxRt9zVfTgUZfFufX3Qafno5VIWgE75BKSjyEMzu5KmRvTE6VTkwuF3pDl05085fcwB59Idj5FzhzbS7jYLD2/GdEWICxm66GGajW3YM1Y3XufxtMqcad0Tjb7rRDKagQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iaNkm2RQz54neuopfV8G/P/Dzo690Xer92ErC4gArl4=;
 b=Y8osgnLaJHWHbxY4HvNqWHECANy2xnOYeK56Eo2USPSBoZaPcXr2PmT850P9syeMYLDH60Hur7qKtCStDx7vX8D5ehfuj4L84Hq31fJgh7KL6fNvI31FCLuC9B4HbBpC4o7lRwo63F3s5hTrAl+GTDLHuPgi+Zt1Oi7qsTXHJV+fKiihZBCedZIZ9obJA5pfZ3zQaVxbxSaBI9opSt3z2fOnarNM1sv5gj+lvXKm9DwfmZ++CCurp26TaiBEtDbKrCYZkRDbtFM7CG3Ti5NpDva5okW0Q9ECGaf9/gzYUGHpJatC6oZrfArhbnmg3QC9of5uECccn8MwiwKBf0Oe5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iaNkm2RQz54neuopfV8G/P/Dzo690Xer92ErC4gArl4=;
 b=hskqyTXM3OoL6BnvKBIuoBhaq5AOPD4QS4HEHblZOtLxl2mRuC6y8xAOoq0e8DXNXY86yoBF3NhAcwslIBj7CDrPvB9osIMXGT5XHtT3Rk31vk5VOsILu2dGG0zS28rWbWmcf8dNYothZ5Qf4thUyXPq4/SXVx1aNQkvgb6XaWOzhhqmMyztqNdBMJD0MOa8CSP/HFUv5zW9vTZ/XnRzzAAzNZ/qWR8pfdk8ztOtJRECZVuy6p8BceOejf7sU9CGy2weRWNIL2vP582tUiqq99rMvk2wj5aDl1wurr6YVAhdD3Bn1gSRelqJi/TWSqE1/CceLB69UateVPfQ7FHX8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CY5PR12MB6623.namprd12.prod.outlook.com (2603:10b6:930:41::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 13:14:28 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:14:28 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	WeiXiong Liao <gmpy.liaowx@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: mtd: mtdpstore: dumps corrupted or lost when zones are reused
Date: Wed, 16 Dec 2026 14:14:25 +0100
Message-ID: <20261216131424.3587061-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CY5PR12MB6623:EE_
X-MS-Office365-Filtering-Correlation-Id: e6ffc27f-ec65-4159-db74-08df5b7683dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|261021135927099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|6133799003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: MvEVorHdK7hKheMEvRg3HsJzisXCzeBJ3aRMAgVC/mbYDqEl+Z44L0JUFVyHAVnsJKE96ueUDlZ9+aFxuQXQyU8d25iZRGprtPgE1S8Rl/1t6mwC7bPMC14NnXyKz/pzYIAd8XKPbJrjuUPYRZn4jDlZ19LgH6BXihS/vZaliEu17KnpLYwgee40/GM8dfQPFzXDECzOv1ah4RRQkAySm6kQYZM9cuII1Y9i2nbVsSPCjeY3qEzDbmJuwuIBn1nR47JwOmzyyqMU7pL2O7TnJA0G6OoLXIvb9nKr0VEi1/SYwxAEt/XALvccIM7TlfRSrgslvmRdASiVqqOcYRwUxhc8UATsWLd8+8ecNVu9AYLbqKqavGAwNJJo1e/k5BA2rChOMZV1v8MiLCJV/yVPV2EFPAGnGRXSM+5eY6H9nEjCUneu5vldWfAQGc2rVx8i9ZJs3rpWQ4qV+EhH2dCKwUWERONX+e5YwPhKvxV2Y6vJOUvymFk6WxzUlRXKUs0iGteyCkHir1XFRz0iVUwNequ2NAhy6y+3rX9Iv9v81XXgValUGfUGoF2MzmlQW37jntVZcT8GptbByogQCwHh/MuxzFSbpK1xhAK/15if0CKcsqq7MTc8TV5kZXIDbHUnT8j6IeD1uZh8Qr47PGVZ1tOMHy6ReGGBlWblYeLQmAw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(261021135927099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Rz/17EYAvwN10GdMBRmgPPTQqpSHsSTjEc6TeaUw2vAZDpPwJ33tikeufGf+?=
 =?us-ascii?Q?cotrgPiDMIZ9fhQRwiHtdu3AwR09+6/ZsXN0CMQr6zXdrgDePrpfIDbHJ0x2?=
 =?us-ascii?Q?Jdogxn/eKygAF+2/n6rWVesPiSTpSK1Vint/S3JwoT1AiBgkv+cPLaOgRN6V?=
 =?us-ascii?Q?nyyqyiyee4/uh/kPsQh7HETHROnKNwKzFrCx4cNLnM0lS/TqOOyB/62n40/R?=
 =?us-ascii?Q?vNyPRD03O7otCfr1gMPimlAN3Fm86vH/Z/2VfwhQIgQ9qVxUWvXqhXtf9Zrn?=
 =?us-ascii?Q?KhYg7pG2+T404L+qLehzM+w3vhlLHY92oCR91VdXTZo57+KgMjnHhChWf+WU?=
 =?us-ascii?Q?tmb5zzneqgHBHab3/6jPIhN3ocRLz3b6ygg8N4VHZEDrHUPGOKGnWC3BknNu?=
 =?us-ascii?Q?1FbVcbDGjp+jeJtl8WnmumCB25ar3r49+z08N28P946NQvve540vW4mFPGq/?=
 =?us-ascii?Q?wzxrBudRrx1YoqEbe03j1D+MEuZnSe+8tn0g8TadHIeTJPDKXSgMEx6imSXw?=
 =?us-ascii?Q?XJTvyEJ2JEyJMpjD/oz2JFFLUL21EBfI0RQwBkym/BteZEtJhSp6szS3To2Z?=
 =?us-ascii?Q?8wjBr2QbhWKEb7o0do5YuqGt7yRJnQpFxwz3uW8L+CQbUeIbyFtvzMtuKDSO?=
 =?us-ascii?Q?6XPoIaT6fMtI7KY1uYSPiX79YD7d7yWCtbI199bq29kGCfAUJHbkchW1CEwp?=
 =?us-ascii?Q?3onerpwXUJUEcSfQo0FTYjRvXFhzXbv+0kfNpoobWnSdOvLu5rZaw7QjG/W8?=
 =?us-ascii?Q?jV1u9OMWeJ0ir33jKfaMg9Iy7ODSuZo06J0IXBwmvZAKgZsLQ1+85FU93lWA?=
 =?us-ascii?Q?u4FQ6Svk5tL4GEgxmxIUNp9hS9Kkqkhxwu3iUqw9ACsOTKfOkw5wEahec3pA?=
 =?us-ascii?Q?tbSnpQE4hnqRiifdOSmXU0girinOYQj37kkI7rErkQo01Jd/bZIaArzvAcsY?=
 =?us-ascii?Q?CGDu4h+fAruqN+E+sutdVCM46PN6TGDFHzi5xwQwXkATY2dyPHlPXjmmrn4x?=
 =?us-ascii?Q?V3QibWO6QnsQiLQ+GfPwx5XgsybgCH0lJc6Jl/uF6s1b+GV129iV2HcdL6cj?=
 =?us-ascii?Q?TV+9IglB7h+dV7PMLB6XuBNoI39kPlrfaIdCXhsJd6x2w8rNiw9hxQstAuSl?=
 =?us-ascii?Q?0bnIiVOw0rzRavIDMDL9z36g5vq1b2DSEooYGWY61Lme18GK8VTqa1LMYYzv?=
 =?us-ascii?Q?YRtVc/yVLKF39eKHi1c8rMdu/tQQ8ddGP6/0bzwFzNQL3Q1yW7V1NfDIlws8?=
 =?us-ascii?Q?d4oM6J3LkcE+TpLNd093nkItdhPCmhjLjWocJLp2cCFtECMPNkRVEG95aNoV?=
 =?us-ascii?Q?D0W8bn3PNsIlzuo4sp6I4Y/HkEkh7MKu0yZnAI/fLL9hfZkG8WCVxa/ByE1Z?=
 =?us-ascii?Q?EoFqT4J0qf+w5j6G3KKk8vvm7nJCGKqIB+tqVf+z+uDzuS1Z6iM6+YYqKIEz?=
 =?us-ascii?Q?f6bYo70lfjXF1Ihn7+lVl1NRNlLxOsXLEWSIMsE2qnQ23reHn4+Nf29Caw2K?=
 =?us-ascii?Q?o+bHE5VD9UgSb2SLJZ/xWCORy1XA5Oll4KpZ6COsvCPOM0PeIyBuG17NQMUC?=
 =?us-ascii?Q?OM71Sfgw/oHuNPttT7pgLUUqm3Fp40lESyrf6jv4tevKQ2+n/qWIjca6dHaB?=
 =?us-ascii?Q?8ppLS/tvfhI55B44i7QdtAie6rcCx8aazPy3oJcrHlTCLuDrm9iHmgfBBAun?=
 =?us-ascii?Q?IkU89TEaDPaKBgat+huX2vqqM2zgWlLYsjn6KZBPbCjOI00tHSJMJuy77XNv?=
 =?us-ascii?Q?prx5T87UfA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6ffc27f-ec65-4159-db74-08df5b7683dc
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:14:28.7837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BGf1a0tiNuQatngsiVlrxMoKT9Su7slBkqSQcHhEL3oOzz+7LV0Ot4cpGiGGdzkQrPzEl5Hpi9aWH8nqdyubnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6623
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_051435_457163_313B27EA 
X-CRM114-Status: GOOD (  15.03  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

mtdpstore reuses zones in three ways that corrupt or lose kmsg dumps,
all since commit 78c08247b9d3 ("mtd: Support kmsg dumper based on
pstore/blk") in v5.8. I found them working on [1] and didn't want to
leave them unreported. These steps reproduce each on v7.3:

  # each case in a fresh guest, as root, in a shell without set -e;
  # modules, installed with depmod: pstore, pstore_blk, mtd, mtdpstore,
  # mtdram, nandsim (software Hamming ECC), lkdtm; debugfs and kprobe
  # events; no other pstore backend or MTD; MTD_PARTITIONED_MASTER=n
  # (else mtd0 is the nandsim master); pstore mounted only once
  # mtdpstore logs "Attached to MTD device 0"
  echo 0 > /proc/sys/kernel/panic_on_oops
  modprobe pstore compress=none
  modprobe pstore_blk blkdev="mtdram test device" kmsg_size=64 \
  	max_reason=2
  modprobe mtdram total_size=256 erase_size=128
  modprobe mtdpstore
  mount -t pstore pstore /sys/fs/pstore
  mount -t debugfs none /sys/kernel/debug
  modprobe lkdtm
  rec() {  # one Oops record: a marker, then an lkdtm BUG in a child
  	# (the shell reports the child killed)
  	echo "MARK-$1" > /dev/kmsg
  	sh -c 'echo BUG > /sys/kernel/debug/provoke-crash/DIRECT'
  }
  show() {  # each record and the last marker in it
  	for f in /sys/fs/pstore/dmesg-*; do
  		[ -e "$f" ] || continue
  		echo "${f##*/} $(grep -ao 'MARK-[A-Z]' "$f" | tail -n 1)"
  	done
  }
  remount() {
  	umount /sys/fs/pstore
  	mount -t pstore pstore /sys/fs/pstore
  }
  reload() {
  	umount /sys/fs/pstore
  	rmmod mtdpstore
  	modprobe mtdpstore
  	mount -t pstore pstore /sys/fs/pstore
  }
  # optional: writes and erases (byte offsets in the partition); read
  # them with cat $T/trace after the case
  T=/sys/kernel/debug/tracing
  echo 'p:w mtd:mtd_write off=%si:u64 len=%dx:u64' >> $T/kprobe_events
  echo 'p:e mtd:mtd_erase off=+0(%si):u64' >> $T/kprobe_events
  mkdir $T/instances/m; T=$T/instances/m  # an Oops stops the top buffer
  echo 1 > $T/events/kprobes/enable
  # 64 KiB records on 128 KiB blocks: zones 2N and 2N+1 share block N

1. Removed zones are written over with no erase. Unlinking a record
whose block holds another only marks its zone removed, and
mtdpstore_write(), mtdpstore_panic_write() and mtdpstore_security()
ignore the mark. On nandsim, E is written to zone 0 over A with no
erase, and reading zone 0 back through /dev/mtd0 logs "uncorrectable
ECC error" (ecc_failures up by some 30 per read). After the reload,
both records end in A: E is lost, as are B (see 2) and C and D (E's
scan erased them). Any NAND partition with two or more records per
block (the default 64 KiB records on 128 KiB blocks) can lose its
newest dump this way.

  # in place of the pstore_blk and mtdram lines (256 KiB, zones 0-3)
  modprobe pstore_blk blkdev="NAND simulator partition 0" \
  	kmsg_size=64 max_reason=2
  modprobe nandsim id_bytes=0x20,0xa1,0x00,0x15 overridesize=1 parts=2
  cat /sys/class/mtd/mtd0/name  # NAND simulator partition 0

  rec A; rec B; remount; show; rm /sys/fs/pstore/dmesg-pstore_blk-0  # A
  rec C; rec D; cat /sys/class/mtd/mtd0/ecc_failures  # 0
  rec E
  dd if=/dev/mtd0 of=/dev/null bs=64k count=1
  cat /sys/class/mtd/mtd0/ecc_failures  # 27 to 40; 0 with the draft
  reload; show  # two records, both A (E, C and D with the draft)

2. The detach flush writes back the wrong data. At detach,
mtdpstore_flush_removed_do() erases each block that holds a removed
zone and writes back every zone still in use, always from the start of
its buffer. On v7.3 with mtdram, the record left in zone 1 holds A; B
is gone. With kmsg_size=48 and a third record C, zones 1 and 2 both
come back as A, and zone 2's write-back runs 16 KiB into block 1,
which was not erased. Any MTD with two or more records per block hits
this when a detach (module unload or device removal) erases a block
with a removed zone and writes back a record kept in any zone but its
first.

  rec A; rec B; remount; show; rm /sys/fs/pstore/dmesg-pstore_blk-0  # A
  reload; show  # zone 1: A (B with the draft)
  # from a fresh guest with kmsg_size=48, the two lines above with
  # "rec C" after "rec B": zones 1 and 2 both A (B and C with the draft)

3. Zones in bad blocks count as free. mtdpstore_security() takes any
zone without its used bit as free, and a zone in a bad block never
gets one. On nandsim (as in 1) with block 1 bad, C goes to zone 4;
after F fills zone 7 nothing is erased, and no zone takes G: G is lost
and pstore reports no error. So is every later dump, a panic dump too
(from the code), until a good block is erased; unlinking one record of
a full block leads to 1 instead. Any NAND partition with a bad block
at attach stops recording once its good zones are used.

  # as in 1, with: overridesize=2 parts=4 badblocks=1 (zones 0-7)
  cat /sys/class/mtd/mtd0/bad_blocks  # 1
  rec A; rec B; rec C; rec D; rec E; rec F; rec G
  reload; show  # A to F, no G (G and C to F with the draft)

4. The draft fix at the end (one diff against v7.4-rc6, whose
mtdpstore.c is v7.3's) refuses removed zones in both write paths, so
pstore/zone tries the next zone; marks a zone removed only if its used
bit is set, so an unlink cannot hold back a zone the scan already
erased; lets the scan count a zone as free only if a write would take
it (not used, removed or in a bad block); and writes back each
record-size slice that starts in a used zone, from the matching buffer
offset and capped at the block's end. With it, in 1 D's scan erases
block 0, B with it, and E, C, D come back without ECC errors; 2 keeps
B (and C); in 3 F's scan erases block 0 and G goes to zone 0.

5. The draft's cost: the bad-block test makes such a partition a ring,
as healthy NAND is today. With no zone free, the scan erases the next
good block by offset after the zone just written or read: the oldest
in sequential writing (A and B in 3). If all good zones are full when
recovery reads the headers (by offset, on the first read after attach),
the last good one's read erases the first good block it can before
pstore reads its records; after a wrap, they can be the newest. A
panic dump into the last free zone leaves a partition full, as does an
unpatched kernel (as in 3), so the first boot after an update can lose
records. A model of the callbacks shows both routes, and the same for
a panic dump on healthy NAND without the draft; no update boot was run.

6. With one good block (overridesize=1 parts=2 badblocks=1), every
reclaim takes all records. After rec A; rec B; rec C, B's own scan
erased A and B, though B's write returned its full length (a return
probe in an earlier run); the reload lists only C, where without the
draft A and B stay and C is refused. With both zones full at attach
(rec A, then zone 0 copied to zone 1 with mtdpstore unloaded, standing
in for a panic dump), recovery erases the block before pstore reads
it: nothing is listed, where both are without the draft. A choice for
the fix: should the next dump get room here, or the only copy stay?
Where a write replaces the bytes (MTD_NO_ERASE: mtdram, phram,
block2mtd), holding removed zones back only makes the scan erase
sooner; such devices could skip the removed test.

  # as in 3, with overridesize=1 parts=2 badblocks=1 (zones 0-3)
  rec A; rec B; rec C; reload; show  # C (A and B without the draft)
  # from a fresh guest, the same setup:
  rec A; umount /sys/fs/pstore; rmmod mtdpstore
  dd if=/dev/mtd0 of=/tmp/z bs=64k count=1
  dd if=/tmp/z of=/dev/mtd0 bs=64k seek=1 conv=notrunc
  modprobe mtdpstore; mount -t pstore pstore /sys/fs/pstore
  show  # nothing with the draft; A twice without

7. Draft limits (code and model), unseen in its runs:
- the flush erases after an uncorrectable ECC read (the base did in 1)
  or a short read, writing back the unread bytes;
- a failed mtd_block_isbad() makes a zone not free: on two blocks,
  block 1's failing query made B's scan erase A and B;
- on the Oops write path, the added mtd_block_isbad() calls, like
  mtd_write(), take raw NAND's mutexes under pstore's raw spinlock (not
  run with DEBUG_ATOMIC_SLEEP);
- an unlink racing a dump, or one whose erase fails, leaves a
  programmed zone writable;
- on mtdram or phram, recovered zones get no used bit (writesize/4
  is 0), so one unlinked after a newer write to its block keeps its
  record past detach;
- with zones across blocks (kmsg_size=48), unlinking zone 3 can erase
  zone 4's record, or at detach its header (callback model), also
  without the draft.

Full healthy NAND already erases at recovery. A second choice: should
the reclaim take the block after the newest header (as mtdoops does),
wait until pstore/zone has read every record, or until userspace has?

The steps ran as written, with the outcomes given, in 28 x86_64 QEMU
boots over four mtdpstore builds (v7.3 and [1], each without and with
the draft). Prepared with Claude Code, which helped find the bugs,
write the reproducers and draft the fix.

I know Documentation/process/coding-assistants.rst requires a
committed fix and hope you'll understand the exception. I don't like
leaving work half done, but my priorities won't let me finish this in
the foreseeable future, so here's the draft in case it helps. It went
through 8 AI design and code reviews and 67 boots, but leaves
items 5-7 open and may need polishing.

[1] https://lore.kernel.org/r/20261210233619.1830090-5-aambrozewicz@nvidia.com

Thanks,
Adrian

diff --git a/drivers/mtd/mtdpstore.c b/drivers/mtd/mtdpstore.c
index 9cf3872e3..80df07856 100644
--- a/drivers/mtd/mtdpstore.c
+++ b/drivers/mtd/mtdpstore.c
@@ -180,6 +180,15 @@ static int mtdpstore_block_is_removed(struct mtdpstore_context *cxt,
 	return false;
 }
 
+/* a removed zone keeps its old record until its block is erased */
+static inline int mtdpstore_is_removed(struct mtdpstore_context *cxt,
+		loff_t off)
+{
+	u64 zonenum = div_u64(off, cxt->info.kmsg_size);
+
+	return test_bit(zonenum, cxt->rmmap);
+}
+
 static int mtdpstore_erase_do(struct mtdpstore_context *cxt, loff_t off)
 {
 	struct mtd_info *mtd = cxt->mtd;
@@ -210,15 +219,19 @@ static int mtdpstore_erase_do(struct mtdpstore_context *cxt, loff_t off)
 static ssize_t mtdpstore_erase(size_t size, loff_t off)
 {
 	struct mtdpstore_context *cxt = &oops_cxt;
+	bool used;
 
 	if (mtdpstore_block_isbad(cxt, off))
 		return -EIO;
 
+	used = mtdpstore_is_used(cxt, off);
 	mtdpstore_mark_unused(cxt, off);
 
 	/* If the block still has valid data, mtdpstore do erase lazily */
 	if (likely(mtdpstore_block_is_used(cxt, off))) {
-		mtdpstore_mark_removed(cxt, off);
+		/* a zone not in use has no record to keep until the erase */
+		if (used)
+			mtdpstore_mark_removed(cxt, off);
 		return 0;
 	}
 
@@ -245,9 +258,12 @@ static int mtdpstore_security(struct mtdpstore_context *cxt, loff_t off)
 
 	for (i = 0; i < zonecnt; i++) {
 		u32 num = (zonenum + i) % zonecnt;
+		loff_t zoff = (loff_t)num * cxt->info.kmsg_size;
 
-		/* found empty zone */
-		if (!test_bit(num, cxt->usedmap))
+		/* found a writable zone */
+		if (!mtdpstore_is_used(cxt, zoff) &&
+		    !mtdpstore_is_removed(cxt, zoff) &&
+		    !mtdpstore_block_isbad(cxt, zoff))
 			return 0;
 	}
 
@@ -281,8 +297,8 @@ static ssize_t mtdpstore_write(const char *buf, size_t size, loff_t off)
 	if (mtdpstore_block_isbad(cxt, off))
 		return -ENOMSG;
 
-	/* zone is used, please try next one */
-	if (mtdpstore_is_used(cxt, off))
+	/* zone is used or not erased yet, please try next one */
+	if (mtdpstore_is_used(cxt, off) || mtdpstore_is_removed(cxt, off))
 		return -ENOMSG;
 
 	dev_dbg(&mtd->dev, "try to write off 0x%llx size %zu\n", off, size);
@@ -363,8 +379,8 @@ static ssize_t mtdpstore_panic_write(const char *buf, size_t size, loff_t off)
 	if (mtdpstore_panic_block_isbad(cxt, off))
 		return -ENOMSG;
 
-	/* zone is used, please try next one */
-	if (mtdpstore_is_used(cxt, off))
+	/* zone is used or not erased yet, please try next one */
+	if (mtdpstore_is_used(cxt, off) || mtdpstore_is_removed(cxt, off))
 		return -ENOMSG;
 
 	ret = mtd_panic_write(cxt->mtd, off, size, &retlen, (u_char *)buf);
@@ -448,7 +464,7 @@ static int mtdpstore_flush_removed_do(struct mtdpstore_context *cxt,
 		loff_t off, size_t size)
 {
 	struct mtd_info *mtd = cxt->mtd;
-	u_char *buf;
+	u_char *buf, *data;
 	int ret;
 	size_t retlen;
 	struct erase_info erase;
@@ -470,19 +486,21 @@ static int mtdpstore_flush_removed_do(struct mtdpstore_context *cxt,
 		goto free;
 
 	/* 3rd. write back */
+	data = buf;
 	while (size) {
-		unsigned int zonesize = cxt->info.kmsg_size;
+		unsigned int zonesize = min_t(unsigned int, cxt->info.kmsg_size, size);
 
 		/* there is valid data on block, write back */
 		if (mtdpstore_is_used(cxt, off)) {
-			ret = mtd_write(mtd, off, zonesize, &retlen, buf);
+			ret = mtd_write(mtd, off, zonesize, &retlen, data);
 			if (ret)
 				dev_err(&mtd->dev, "write failure at %lld (%zu of %u written), err %d\n",
 						off, retlen, zonesize, ret);
 		}
 
 		off += zonesize;
-		size -= min_t(unsigned int, zonesize, size);
+		data += zonesize;
+		size -= zonesize;
 	}
 
 free:

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
