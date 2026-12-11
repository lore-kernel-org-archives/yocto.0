Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2348.1796950103166903120
 for <yocto@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 16:48:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=V7TfK+b8;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild11.wrs.com, ip: 205.220.166.238, mailfrom: prvs=6805dd4f32=pbabu@oak-lpgbuild11.wrs.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGHUPT843860
	for <yocto@lists.yoctoproject.org>; Thu, 10 Dec 2026 16:48:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=5huZPhQQ3
	tohMvDVsAtLFwAqnaKYjh7memV/bfWGd3U=; b=V7TfK+b8PBMhq0Y+cg2BUPwQL
	jgHCBqPZM1yioCm0Coa4wipJ4AJ2d0wiTN6/R6sdvlkPTYgHXT7n7U2Z5sYwcPy2
	IBlxxqv2yspZh2UDY34oK2U1EL/6qA2FXCLRKJlMyUy7hkO2/od3TCBTgALGB+0h
	du2XRsyEaECmH2T7bbDP5t62NpHwysmnWBZBdmMYlcL5l43gUBwxRgVych+/Bgyr
	0hxoWx/ajhMIH+3FogEaTIvY19D5KlJGwQFhvZoIAm9ZMpd+pXF5M93GCH1Hngpf
	vYrh3oKHaZnngjlX+TOPHwXKiOOhBdx2J3x7z5E2dMJB0K3rp8xIZlqS9PLJw==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jfyf98vq9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <yocto@lists.yoctoproject.org>; Thu, 10 Dec 2026 16:48:21 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Thu, 10 Dec 2026 16:48:21 -0800
Received: from oak-lpgbuild11.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Thu, 10 Dec 2026 16:48:21 -0800
Received: by oak-lpgbuild11.wrs.com (Postfix, from userid 1762445332)
	id 4D20E40404A7; Fri, 11 Dec 2026 00:48:21 +0000 (UTC)
From: Priyadarshini Babu <priyadarshini.babu@windriver.com>
To: <yocto@lists.yoctoproject.org>
CC: Priyadarshini Babu <priyadarshini.babu@windriver.com>
Subject: [PATCH] dnf: drop bbappend and verify package revert patch
Date: Fri, 11 Dec 2026 00:48:08 +0000
Message-ID: <20261211004808.1650337-1-priyadarshini.babu@windriver.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMiBTYWx0ZWRfXxaFiuwbesDaT
 1IaKMlTnbuy7uXjrBr23fK7llCKasVjQM9/70nvOqcN/+h91igIgTPWZ8n0KxvDO4lOFiuwdlI7
 Qj21ljrZhb9c2IOo33/cjGlEOhR6JhYljabJzGiDO9zToRDZIdy4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMiBTYWx0ZWRfX3dDRqSWnS7ck
 +mpgpcFRtWDJvUe8244JpwxgtCrHBbcRCKndvbTpSjYHuU2fxxSB4cVrraZKm6JJEi42otIVHPg
 z79zr+AQ+xjdkAUNzEHD7/LUdcAHDMMJJdleDVklvUmcmYHsiHAr1ngL7Tzc+F3il1hs/RallQu
 lQ2soSkjU+Z8eL1a+8VcEauejupEOTdtsKBUI3tZkEzVtgbTINIVCcv4l0tIvWvmhTXYIk4toSv
 4Mc2XXTpzMIxkbIXFRaT9QAxMChmx6Tuib8OltZ9vVi15WzDUpWEs7LH0M4yWBZR4T921AGX9dB
 P6LiXgG4oTtMwAasFTpcGhf+BhqtrwMiE1uH1bYOEGOIyHPStT9CXvd3QxllwTiZ4jVvVEyT/Gy
 mm2zVoFg1mMLAj/UL2kT4Mo1K6JhlYXKtUJmrv8qMUFJ5g8pJjpwXZf7eXs88uuR+1F0zv3ppo8
 G1lhYF+LPQNxncn9I5g==
X-Proofpoint-GUID: 5Yjgaoq4zTqmyBD-hzZYBnZhSLrXkJrP
X-Proofpoint-ORIG-GUID: 5Yjgaoq4zTqmyBD-hzZYBnZhSLrXkJrP
X-Authority-Analysis: v=2.4 cv=APpTTis9 c=1 sm=1 tr=0 ts=6b1b4855 cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8 a=Ky5C-firKnRCLHH6jwoA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 lowpriorityscore=0 spamscore=0
 impostorscore=0 suspectscore=0 clxscore=1011 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110002
List-Id: <yocto.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <yocto@lists.yoctoproject.org>; Fri, 11 Dec 2026 00:48:36 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/yocto/message/66840
Content-Type: text/plain; charset="utf-8"

oe-core now ships dnf5, which has no dnf/base.py, so the dnf4
revert patch fails in do_patch and breaks all anaconda builds.
The revert targets dnf4's Base._verify_transaction and has no dnf5
equivalent, so remove the bbappend and the patch.

Upstream-Status: Inappropriate [oe specific]

Signed-off-by: Priyadarshini Babu <priyadarshini.babu@windriver.com>
---
 ...t-print-Verify-package-RhBug-1908253.patch | 29 -------------------
 recipes-devtools/dnf/dnf_%.bbappend           |  3 --
 2 files changed, 32 deletions(-)
 delete mode 100644 recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-Verify-package-RhBug-1908253.patch
 delete mode 100644 recipes-devtools/dnf/dnf_%.bbappend

diff --git a/recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-Verify-package-RhBug-1908253.patch b/recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-Verify-package-RhBug-1908253.patch
deleted file mode 100644
index 7e6093c..0000000
--- a/recipes-devtools/dnf/dnf/0001-Revert-Does-not-print-Verify-package-RhBug-1908253.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-Revert "Does not print Verify: package (RhBug:1908253)"
-
-This reverts commit b2acddd4f6fda369a7f2f1656a7cd646c3423f60.
-
-Invoke verify function is still required by anaconda, so add it back.
-
-Upstream-Status: Inappropriate [oe specific]
-
-Signed-off-by: Kai Kang <kai.kang@windriver.com>
----
- dnf/base.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/dnf/base.py b/dnf/base.py
-index a6b35746..7ab81240 100644
---- a/dnf/base.py
-+++ b/dnf/base.py
-@@ -1179,7 +1179,7 @@ class Base(object):
- 
-         # sync up what just happened versus what is in the rpmdb
-         if not self._ts.isTsFlagSet(rpm.RPMTRANS_FLAG_TEST):
--            self._verify_transaction()
-+            self._verify_transaction(cb.verify_tsi_package)
- 
-         return tid
- 
--- 
-2.34.1
-
diff --git a/recipes-devtools/dnf/dnf_%.bbappend b/recipes-devtools/dnf/dnf_%.bbappend
deleted file mode 100644
index 42e817d..0000000
--- a/recipes-devtools/dnf/dnf_%.bbappend
+++ /dev/null
@@ -1,3 +0,0 @@
-FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
-
-SRC_URI:append:anaconda = " file://0001-Revert-Does-not-print-Verify-package-RhBug-1908253.patch"
-- 
2.53.0

