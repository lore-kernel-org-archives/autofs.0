Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712400;
	b=mr7knu/IbvWaj3kAC143QT4NkV9XHxx9MvrPs0OaH1LjxXUCjl9qgUGUAHfEFwD48qkf
	 05yxeBM5dhsro/ttla9fzjluMGe9+X/DoiJlI0+LGKr7zfbDFW+e87kjTkLCqdFJW+bMH
	 uP9QsrAMylCv1FXuXT3862Z9E6XsaQv4qOhyHdrMeD1lGnZwqSAchvpR5bRJbU0eYig7g
	 59hE70ZUr/FzGy4cuwpQRpq+IaCV4MgpH6sgZ67S+1rChJwZIACAtBp3gzu6SaSeVj+mR
	 O7zBfv8KJLpNk5dXzrhjs6FDC9rMmIBX2pIiS3bydvfilVWFsDWXXnvw4XiSw+5U+Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712400;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Autocrypt:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=VR1WQS4b/7j2yFjgsCdwcUr7JNl16wBeKn84/0i58xM=;
	b=Y2FilXYZzFlXa0PoSIGwSiM+ivuGoD+gPmpGw2QDMgyJpw+UG8RwoM4fUSCJcvIiFNUV
	 wirtbr3JqlZJc+YtXdtwQ/8yFUGlvGcOVUTUbvbq2MCd/aY8zYvyeWhi5lCKlCxo/cFz4
	 wr+aIrmLe6SXBiXdKI+u1LsXd1pzQtQGuz6glU4hZpsXlpz/s75tEZ4exEBjs1ErXr6X9
	 0KAktrEeipn3A8XvQxGIVBmbnEgaNGK0ZAxFy84M8MeszIXsPXNZm3AZhAUI97szUo4fB
	 ToI6Cu+73DyNfHwQvVpc+Z1HDM22v0s49OEby2NYo63pLTl6FcO3Ji1TDQgXIl/6MvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=themaw.net;
	spf=pass smtp.mailfrom=themaw.net;
	dkim=pass header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=G9iMXYHM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="q/8qhqop";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6FC606A32D
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 06:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6FC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=themaw.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=themaw.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=themaw.net header.i=@themaw.net header.a=rsa-sha256 header.s=fm3 header.b=G9iMXYHM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q/8qhqop
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id C4A6BEC02DC
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 01:46:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 01:46:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=themaw.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796712398;
	 x=1796798798; bh=VR1WQS4b/7j2yFjgsCdwcUr7JNl16wBeKn84/0i58xM=; b=
	G9iMXYHMfqKFPnIe+BMOeeDxYiWZHMTkJZN0mbbyywOs3TyXXI5YOGb9soY3U+TM
	gHN1xBBHxggNQliqHVcXykKjgasSL7cEAjBOY3Zp3Cs/7M9fei2gG9uHbq1sx9It
	GOQZ7X+oDHcTtTWyalP7OPDN6WmZTbx0yUnigxfqqeUPCaxA6tQi37DqL/NO1On1
	qSApCuCIdWF+b1Wfo8DlIyNzHfNwZ906vQy6uIpJohkw5hcP4UI7l3JFjjQGL7t0
	EbsBubkNVbLcMG8UII7lmgxtvB2RK6HMmbthSVl4ypsLJZ31RWtgPH9SQgkIoIGZ
	ikd97E7b5UYB1dTcGd4/vg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796712398; x=
	1796798798; bh=VR1WQS4b/7j2yFjgsCdwcUr7JNl16wBeKn84/0i58xM=; b=q
	/8qhqopcVdmMatgBDE+V45PRrBuAYAu2qCHr/kirJ2JSJ9/iVDn57KXP3CPRPCys
	V3uVpCNlQbf8xBX/7ymWuvefCr6EbNPO6o6XKoY160jH4iuCjw7zdtzzLBy0WNzC
	2+ImjbvBd+lpnPDW+9uc5p+dd0f0oJmjThLLqN706JS/x9y7EZBTXuAabzzXTSwJ
	t5+I9ToEGOCyQN+td4B4AAsfWpUb1ZvYdnrZ8U5+Hwz1iEb3aWwwcAP7yLNe0AiY
	D4K0mq3ojjMBEjIu5Zj4wriQW9ip9hAeoVJyfLdJdt0hkcEpOiLmegEvatM5JVRj
	N0ju9eZs24hP8TCHk/LiA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=themaw.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796712398; d=themaw.net;
	mf=PHJhdmVuQHRoZW1hdy5uZXQ+;
	rt=PGF1dG9mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EnVu7sTh1B1GxiN8ioHUR1ARDr6CE6qtwZZ9Y1JW7KyXjVs
	BkjOj2aWR3KgynPQWbqCDK6Gr1ezlqPjZTZ0D/e6woc3FvIY116S2uwbTu2eRQDw
	jR3jCSB5oQOFqC4vN1lbkCtoIXJzgdMEs/3utkT35+0YkSg2oBGOm9cDyCKFZ4w3
	fk5p2QZQ7rf8y9/r3MjiGJv+gAqkQ4VBgmr13Yl/EPvjLD2Auq0OY1T0LiW0Wl4t
	U8HMSqBBzGQ6HnWsIPr5S8zUKM6WkZhJVWACtzv4QUkZHvZPf2Yf4ytfPrPXn4KU
	0PaSOaUCfqYvlKBvQXR2VESjk6eSQidI6h2MN9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=autocrypt,cc,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:BrDE9DDcjxrlumPhJZ3d1CzPR2p2HN5870I65DtTY7I=:VR1WQS4b/7j2yFjgsCdwcUr7JNl16wBeKn84/0i58xM=;
X-ME-Sender: <xms:zqcXa5jcnVMUwIS7Vg0VOb5XoT3IggfdtlmsW9cZfHozwjcNYyFzwg>
    <xme:zqcXa1d0WUy4kpxVbBRp_0DDbcmN3fvMP6L2ec6uuuYQADQ7T234Ra6I90nLD_qL5
    -8g41i3cApcQwYu1Eo4M1urW2_Bm6fZOAXKydI2jNIjhWq-Mw>
X-ME-Received: <xmr:zqcXa2e7Tsd4Wjw6BftIAFG4VSz65fvi0-YhHcn1lccupPr_ReFy20rKg903X9KaMPYMc3UjI5a3aBAWZ-iFsqpl-z7WhRekWMX6A9PG2SAMgiEZ2if3C9kheg>
X-ME-Proxy-Cause: dmFkZTEWrEgq65ThpraW1F49v7kWnzuJ7cmZJUERaUJgQaDF4c7ZwQNTIW9TtY1426bEkH
    YK6aZJOWYZZscVshCJjaIzMdDaQukvZV6zl8td86lqz3rxU4ybOiEZ2cKbs1Uqxei1uGQB
    uoIM4BQaVmZS53ilmA1m6dMsybZESgl5ZmIrl6upAIy8E2PGA2iwwdglh9/2yWvAfMTdOj
    l+6T4+q4gmFQoSttDd0Bcy5vbGIYkq6S5k8rk8RgiGqcavcc94wp9MEEYFIKw5Vjv7zIqt
    i++lK2WtEhNckr5q12oeoF2MRt05S+SSxAS3dZ7wvU07DZBeUV4NB4iLW4VLIkEAT4siGq
    wbG8M+qMsq2qLNPERMycWqDr4c1s3vDAiHmV8X49Vfh6v/SB2q5e1I60OnJQu5aA+GaJhd
    kbfrsgbr2AnAtOaUaQDMIsYrACO8M9GmWSwDqWiIaXZA2puL9BDbx2kJcLybv7/J1NJAov
    U1ZgSB1syeiZCoNL+n/uli5m7/fCQC4Z8+aYbdgPv2dvozvxxU+Xiuh4xylVzcr5QyWt3f
    sIckakkryPfaE5liJTU7aO5EgqUiLfZ6B2tOQzxzoUD3nX4SnY7XshrzwGZo3l4eXx4c79
    6Zyc2ua+P8EbZIQMyF+OrHJ9u53E7dg2D4ulG1f5P9FK7QE88J/Z0nC6n4Rw
X-ME-Proxy: <xmx:zqcXa3_Yopa3hx6R640rHHy856Z8sbLJJAX99y_9Q0Jm6-OR-lsjGQ>
    <xmx:zqcXa6nDTZNfzxb1EzuTnIU_o57dp3Rrv9FFDUOBPnVQN_d6MWy62g>
    <xmx:zqcXax-mQ44HIJjYbl4REgq7OiCki9TBOLWmuWHlpjmw6kwoSDb8Hg>
    <xmx:zqcXawmfdM5BkJeZnFZG4_jWTRFDyy82U2gpXT-Xr8rpxKBuNRPd3A>
    <xmx:zqcXa1dRjAgkl33AhMRv3CnYvXjDRd6hOlvhCINzMsoLnpp2T8wWyh3a>
Feedback-ID: i31e841b0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 01:46:36 -0500 (EST)
Message-ID: <32310399d247d46ba7e431989af5517135a602ef.camel@themaw.net>
Subject: Re: [PATCH] autofs: use a generation counter for expiry waiters
From: Ian Kent <raven@themaw.net>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Andrew Morton
 <akpm@linux-foundation.org>
Cc: autofs@vger.kernel.org
Date: Tue, 08 Dec 2026 14:46:32 +0800
In-Reply-To: <179614474316.1073622.11322846050700317549@skku.edu>
References: <179614474316.1073622.11322846050700317549@skku.edu>
Autocrypt: addr=raven@themaw.net; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45app1) 
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 01:43 +0900, Kyuwon Cho wrote:
> Every expiry calls init_completion() on the per-dentry completion.=C2=A0 =
A
> waiter woken by the previous expiry can still be linked to its
> waitqueue
> when the next expiry resets the waitqueue head.=C2=A0 A waiter can also
> return
> from autofs_wait() after complete_all() but reach
> wait_for_completion()
> after the next init_completion(), losing the completion and blocking
> indefinitely:

I'll need some time to understand what your describing.

At first glace it sounds wrong but it's also possible a bad actor may
be able to instrument this or I don't quite get the problem, not sure
yet.

Ian
>=20
> =C2=A0 INFO: task test:117 blocked for more than 2 seconds.
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 __schedule (kernel/sched/core.c:7437)
> =C2=A0=C2=A0 schedule (kernel/sched/core.c:7529)
> =C2=A0=C2=A0 schedule_timeout (kernel/time/sleep_timeout.c:75)
> =C2=A0=C2=A0 wait_for_completion (kernel/sched/completion.c:153)
> =C2=A0=C2=A0 autofs_expire_wait (fs/autofs/expire.c:521)
> =C2=A0=C2=A0 do_expire_wait (fs/autofs/root.c:275)
> =C2=A0=C2=A0 autofs_d_manage (fs/autofs/root.c:445)
>=20
> The detached waiter-list manifestation was also observed as:
>=20
> =C2=A0 BUG: spinlock already unlocked on CPU#1, test/135
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 do_raw_spin_unlock.cold (kernel/locking/spinlock_debug.c:141=
)
> =C2=A0=C2=A0 _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
> =C2=A0=C2=A0 wait_for_completion (kernel/sched/completion.c:153)
> =C2=A0=C2=A0 autofs_expire_wait (fs/autofs/expire.c:521)
>=20
> Initialize a waitqueue once with the autofs inode info and track
> completed
> expiries with a sequence number.=C2=A0 Waiters snapshot the sequence whil=
e
> the
> expiry flag is protected by fs_lock and wait for it to change.=C2=A0
> Starting
> another expiry no longer resets shared waiter state.
>=20
> Fixes: 6e60a9ab5f5d ("autofs4: fix direct mount pending expire race")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.=C2=A0 The reproducer mounts an
> indirect
> autofs instance and schedules two expiry generations around a path
> walker.=C2=A0 Without the patch the walker can miss the first generation
> and
> remain in wait_for_completion(); with the patch it observes the
> sequence
> change and returns.
>=20
> Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with lockdep);
> the
> patch is against mainline 19cc08c1a6a6.
>=20
> =C2=A0fs/autofs/autofs_i.h |=C2=A0 4 ++--
> =C2=A0fs/autofs/expire.c=C2=A0=C2=A0 | 13 ++++++++-----
> =C2=A0fs/autofs/inode.c=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A03 files changed, 11 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
> index 4fd555528c5d..7729a876545d 100644
> --- a/fs/autofs/autofs_i.h
> +++ b/fs/autofs/autofs_i.h
> @@ -23,7 +23,6 @@
> =C2=A0#include <linux/mutex.h>
> =C2=A0#include <linux/spinlock.h>
> =C2=A0#include <linux/list.h>
> -#include <linux/completion.h>
> =C2=A0#include <linux/file.h>
> =C2=A0#include <linux/magic.h>
> =C2=A0#include <linux/fs_context.h>
> @@ -59,7 +58,8 @@ struct autofs_info {
> =C2=A0=09struct dentry=09*dentry;
> =C2=A0=09int=09=09flags;
> =C2=A0
> -=09struct completion expire_complete;
> +=09wait_queue_head_t expire_wait;
> +=09unsigned long expire_seq;
> =C2=A0
> =C2=A0=09struct list_head active;
> =C2=A0
> diff --git a/fs/autofs/expire.c b/fs/autofs/expire.c
> index 5c2d459e1e48..de7d3dc7c137 100644
> --- a/fs/autofs/expire.c
> +++ b/fs/autofs/expire.c
> @@ -296,7 +296,6 @@ static struct dentry *autofs_expire_direct(struct
> super_block *sb,
> =C2=A0=09=09if (!autofs_direct_busy(mnt, root, timeout, how)) {
> =C2=A0=09=09=09spin_lock(&sbi->fs_lock);
> =C2=A0=09=09=09ino->flags |=3D AUTOFS_INF_EXPIRING;
> -=09=09=09init_completion(&ino->expire_complete);
> =C2=A0=09=09=09spin_unlock(&sbi->fs_lock);
> =C2=A0=09=09=09return root;
> =C2=A0=09=09}
> @@ -481,7 +480,6 @@ static struct dentry
> *autofs_expire_indirect(struct super_block *sb,
> =C2=A0found:
> =C2=A0=09pr_debug("returning %p %pd\n", expired, expired);
> =C2=A0=09ino->flags |=3D AUTOFS_INF_EXPIRING;
> -=09init_completion(&ino->expire_complete);
> =C2=A0=09spin_unlock(&sbi->fs_lock);
> =C2=A0=09return expired;
> =C2=A0}
> @@ -491,6 +489,7 @@ int autofs_expire_wait(const struct path *path,
> int rcu_walk)
> =C2=A0=09struct dentry *dentry =3D path->dentry;
> =C2=A0=09struct autofs_sb_info *sbi =3D autofs_sbi(dentry->d_sb);
> =C2=A0=09struct autofs_info *ino =3D autofs_dentry_ino(dentry);
> +=09unsigned long expire_seq;
> =C2=A0=09int status;
> =C2=A0=09int state;
> =C2=A0
> @@ -513,12 +512,14 @@ int autofs_expire_wait(const struct path *path,
> int rcu_walk)
> =C2=A0=09=09goto retry;
> =C2=A0=09}
> =C2=A0=09if (state & AUTOFS_INF_EXPIRING) {
> +=09=09expire_seq =3D ino->expire_seq;
> =C2=A0=09=09spin_unlock(&sbi->fs_lock);
> =C2=A0
> =C2=A0=09=09pr_debug("waiting for expire %p name=3D%pd\n", dentry,
> dentry);
> =C2=A0
> =C2=A0=09=09status =3D autofs_wait(sbi, path, NFY_NONE);
> -=09=09wait_for_completion(&ino->expire_complete);
> +=09=09wait_event(ino->expire_wait,
> +=09=09=09=C2=A0=C2=A0 READ_ONCE(ino->expire_seq) !=3D
> expire_seq);
> =C2=A0
> =C2=A0=09=09pr_debug("expire done status=3D%d\n", status);
> =C2=A0
> @@ -564,7 +565,8 @@ int autofs_expire_run(struct super_block *sb,
> =C2=A0=09/* avoid rapid-fire expire attempts if expiry fails */
> =C2=A0=09ino->last_used =3D jiffies;
> =C2=A0=09ino->flags &=3D ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
> -=09complete_all(&ino->expire_complete);
> +=09ino->expire_seq++;
> +=09wake_up_all(&ino->expire_wait);
> =C2=A0=09spin_unlock(&sbi->fs_lock);
> =C2=A0
> =C2=A0=09dput(dentry);
> @@ -596,7 +598,8 @@ int autofs_do_expire_multi(struct super_block
> *sb, struct vfsmount *mnt,
> =C2=A0=09=09/* avoid rapid-fire expire attempts if expiry fails
> */
> =C2=A0=09=09ino->last_used =3D jiffies;
> =C2=A0=09=09ino->flags &=3D
> ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
> -=09=09complete_all(&ino->expire_complete);
> +=09=09ino->expire_seq++;
> +=09=09wake_up_all(&ino->expire_wait);
> =C2=A0=09=09spin_unlock(&sbi->fs_lock);
> =C2=A0=09=09dput(dentry);
> =C2=A0=09}
> diff --git a/fs/autofs/inode.c b/fs/autofs/inode.c
> index 066c16f2ea56..c7b574153aaf 100644
> --- a/fs/autofs/inode.c
> +++ b/fs/autofs/inode.c
> @@ -17,6 +17,7 @@ struct autofs_info *autofs_new_ino(struct
> autofs_sb_info *sbi)
> =C2=A0=09if (ino) {
> =C2=A0=09=09INIT_LIST_HEAD(&ino->active);
> =C2=A0=09=09INIT_LIST_HEAD(&ino->expiring);
> +=09=09init_waitqueue_head(&ino->expire_wait);
> =C2=A0=09=09ino->last_used =3D jiffies;
> =C2=A0=09=09ino->sbi =3D sbi;
> =C2=A0=09=09ino->exp_timeout =3D -1;
