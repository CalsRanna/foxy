(() => {
  'use strict';

  /**
   * Optional real desktop screenshot override.
   * Drop a real screenshot into ./assets/screenshot.png and set this path
   * (e.g. './assets/screenshot.png') to swap out the hero data-relation diagram.
   */
  const HERO_SCREENSHOT = '';

  const REPO = 'CalsRanna/foxy';

  let latestStable = {
    version: 'v1.5.2',
    date: '2026-12-24',
    size: '25.4 MB',
    downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/v1.5.2/foxy-1.5.2.zip',
    releaseUrl: 'https://github.com/CalsRanna/foxy/releases/latest'
  };

  let latestNightly = {
    title: 'Nightly · 20261226-ee74405',
    date: '2026-12-26',
    size: '25.4 MB',
    downloadUrl: 'https://github.com/CalsRanna/foxy/releases/download/nightly/foxy-nightly-20261226-ee74405.zip'
  };

  let recentReleases = [
    {
      tag: 'v1.5.2',
      date: '2026-12-24',
      url: 'https://github.com/CalsRanna/foxy/releases/tag/v1.5.2',
      notes: [
        '新增生物实例与游戏对象实例列表，支持移动覆盖、生物编队、路径点与实例级 SmartAI。',
        'Windows 版支持在设置内切换稳定版与 Nightly 渠道，双渠道元库完全隔离。'
      ]
    },
    {
      tag: 'v1.5.1',
      date: '2026-12-21',
      url: 'https://github.com/CalsRanna/foxy/releases/tag/v1.5.1',
      notes: [
        '新增只读「数据体检」，扫描断链引用、掉落分组超 100%、DBC 未同步与循环引用。',
        '快速跳转（⌘K / Ctrl+K）支持跨模块按编号与中英文名称检索物品、生物、任务与法术。'
      ]
    },
    {
      tag: 'v1.5.0',
      date: '2026-12-14',
      url: 'https://github.com/CalsRanna/foxy/releases/tag/v1.5.0',
      notes: [
        '新增「引用查询」（Where Used）反向引用面板，支持按表分组定位并直达详情页。',
        '详情页与「博学者」双向打通：支持 ⌘L 挂载上下文提问及回复内 foxy:// 链接跳转。'
      ]
    }
  ];

  function esc(str) {
    return String(str).replace(/[&<>"']/g, s => ({
      '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'
    }[s]));
  }

  function formatInlineMd(text) {
    return esc(text)
      .replace(/`([^`]+)`/g, '<code>$1</code>')
      .replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>');
  }

  function formatBytes(bytes) {
    if (!bytes || bytes <= 0) return '—';
    return (bytes / 1048576).toFixed(1) + ' MB';
  }

  function formatDate(iso) {
    return iso ? String(iso).slice(0, 10) : '';
  }

  function extractHighlights(body, limit) {
    if (!body) return [];
    const bullets = [];
    for (const raw of body.replace(/\r\n/g, '\n').split('\n')) {
      const m = raw.trim().match(/^[-*]\s+(.+)/);
      if (m) {
        const text = m[1].trim();
        const summary = text.split(/[。：]/)[0].trim() || text;
        bullets.push(summary);
        if (bullets.length >= limit) break;
      }
    }
    return bullets;
  }

  function render() {
    document.getElementById('navVer').textContent = latestStable.version;
    document.getElementById('navDlBtn').href = latestStable.downloadUrl;
    document.getElementById('heroDlBtn').href = latestStable.downloadUrl;
    document.getElementById('heroMeta').textContent =
      `${latestStable.version} · ${latestStable.size} · ${latestStable.date} · MIT`;

    document.getElementById('stableTitle').textContent = `稳定版 ${latestStable.version}`;
    document.getElementById('stableMeta').textContent =
      `${latestStable.date} · ${latestStable.size} · 元库 foxy`;
    document.getElementById('stableDlBtn').href = latestStable.downloadUrl;
    document.getElementById('stableRelBtn').href = latestStable.releaseUrl;

    document.getElementById('nightlyTitle').textContent = latestNightly.title;
    document.getElementById('nightlyMeta').textContent =
      `${latestNightly.date} · ${latestNightly.size} · 元库 foxy_nightly`;
    document.getElementById('nightlyDlBtn').href = latestNightly.downloadUrl;

    const feed = document.getElementById('releaseFeed');
    feed.innerHTML = recentReleases.map(r => `
      <article class="rel-entry">
        <div class="rel-top">
          <a class="rel-ver mono" href="${esc(r.url)}" target="_blank" rel="noopener">${esc(r.tag)}</a>
          <span class="rel-date mono">${esc(r.date)}</span>
        </div>
        <ul class="rel-notes">
          ${r.notes.map(n => `<li>${formatInlineMd(n)}</li>`).join('')}
        </ul>
      </article>
    `).join('');
  }

  function initThemeControls() {
    const toggleBtn = document.getElementById('themeToggle');
    toggleBtn.addEventListener('click', () => {
      const cur = document.documentElement.getAttribute('data-theme') || 'dark';
      const next = cur === 'dark' ? 'light' : 'dark';
      document.documentElement.setAttribute('data-theme', next);
      const meta = document.getElementById('metaThemeColor');
      if (meta) meta.setAttribute('content', next === 'light' ? '#FAF9F7' : '#11100F');
      try { localStorage.setItem('foxy-site-theme', next); } catch {}
    });

    const currentAccent = document.documentElement.getAttribute('data-accent') || 'foxy';
    const swatches = document.querySelectorAll('[data-accent-pick]');
    const syncActive = accent => {
      swatches.forEach(btn => {
        btn.classList.toggle('active', btn.getAttribute('data-accent-pick') === accent);
      });
    };
    syncActive(currentAccent);

    swatches.forEach(btn => {
      btn.addEventListener('click', () => {
        const next = btn.getAttribute('data-accent-pick');
        document.documentElement.setAttribute('data-accent', next);
        syncActive(next);
        try { localStorage.setItem('foxy-site-accent', next); } catch {}
      });
    });
  }

  function initHeroVisual() {
    if (!HERO_SCREENSHOT) return;
    const stage = document.getElementById('heroStage');
    const img = document.getElementById('heroVisual');
    const diagram = document.getElementById('heroDiagram');
    if (stage && img) {
      img.src = HERO_SCREENSHOT;
      stage.hidden = false;
      if (diagram) diagram.hidden = true;
    }
  }

  async function hydrateFromGitHub() {
    try {
      const res = await fetch(`https://api.github.com/repos/${REPO}/releases?per_page=8`, {
        headers: { Accept: 'application/vnd.github+json' }
      });
      if (!res.ok) return;
      const data = await res.json();
      if (!Array.isArray(data) || !data.length) return;

      const valid = data.filter(r => !r.draft);
      const stables = valid.filter(r => !r.prerelease);
      const nightly = valid.find(r => r.tag_name === 'nightly');

      if (stables[0]) {
        const zip = (stables[0].assets || []).find(a => a.name.endsWith('.zip'));
        if (zip) {
          latestStable = {
            version: stables[0].tag_name,
            date: formatDate(stables[0].published_at),
            size: formatBytes(zip.size),
            downloadUrl: zip.browser_download_url,
            releaseUrl: stables[0].html_url
          };
        }
      }

      if (nightly) {
        const zips = (nightly.assets || [])
          .filter(a => a.name.endsWith('.zip'))
          .sort((a, b) => b.name.localeCompare(a.name));
        if (zips[0]) {
          const m = zips[0].name.match(/foxy-nightly-(\d{8})-([0-9a-f]+)/i);
          latestNightly = {
            title: m ? `Nightly · ${m[1]}-${m[2]}` : (nightly.name || 'Foxy Nightly'),
            date: m ? `${m[1].slice(0, 4)}-${m[1].slice(4, 6)}-${m[1].slice(6, 8)}` : formatDate(nightly.published_at),
            size: formatBytes(zips[0].size),
            downloadUrl: zips[0].browser_download_url
          };
        }
      }

      const liveFeed = stables.slice(0, 3).map(r => ({
        tag: r.tag_name,
        date: formatDate(r.published_at),
        url: r.html_url,
        notes: extractHighlights(r.body, 2)
      })).filter(r => r.notes.length > 0);

      if (liveFeed.length > 0) {
        recentReleases = liveFeed;
      }

      render();
    } catch {
      /* Silently keep bundled snapshot when offline or rate-limited */
    }
  }

  initThemeControls();
  initHeroVisual();
  render();
  hydrateFromGitHub();
})();
