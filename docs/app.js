(() => {
  'use strict';

  const DATA = window.ISLAMIC_ICONS_DATA;
  if (!DATA || !Array.isArray(DATA.icons)) {
    console.error('ISLAMIC_ICONS_DATA is missing.');
    return;
  }

  // ---------------------------------------------------------------------------
  // Utilities
  // ---------------------------------------------------------------------------

  const TURKISH_MAP = {
    'ğ': 'g', 'Ğ': 'g',
    'ü': 'u', 'Ü': 'u',
    'ş': 's', 'Ş': 's',
    'ı': 'i', 'İ': 'i', 'I': 'i',
    'ö': 'o', 'Ö': 'o',
    'ç': 'c', 'Ç': 'c',
    'â': 'a', 'Â': 'a',
    'î': 'i', 'Î': 'i',
    'û': 'u', 'Û': 'u',
  };

  function normalizeText(value) {
    if (!value) return '';
    return String(value)
      .replace(/[ğĞüÜşŞıİIöÖçÇâÂîÎûÛ]/g, (ch) => TURKISH_MAP[ch] || ch)
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase()
      .replace(/['’`\-_]/g, ' ')
      .replace(/\s+/g, ' ')
      .trim();
  }

  function hexToChar(hexStr) {
    return String.fromCodePoint(parseInt(hexStr, 16));
  }

  function escapeHtml(str) {
    return String(str)
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;');
  }

  // Build lookup maps & pre-normalized search indices for instantaneous search
  const categoryMap = new Map();
  const categoryCounts = new Map();
  for (const cat of DATA.categories) {
    categoryMap.set(cat.id, cat);
    categoryCounts.set(cat.id, 0);
  }

  const icons = DATA.icons.map((item) => {
    categoryCounts.set(item.category, (categoryCounts.get(item.category) || 0) + 1);
    const cat = categoryMap.get(item.category);
    const regChar = hexToChar(item.codePoint);
    const solChar = hexToChar(item.solidCodePoint);

    // Split camelCase for intuitive searching (e.g., "masjidNabawi" -> "masjid nabawi")
    const camelSplit = item.dartName.replace(/([a-z])([A-Z])/g, '$1 $2');
    const solidSplit = item.solidDartName.replace(/([a-z])([A-Z])/g, '$1 $2');

    const normLabel = normalizeText(item.label);
    const normDart = normalizeText(item.dartName);
    const normSolidDart = normalizeText(item.solidDartName);
    const normId = normalizeText(item.id);
    const normKeywords = (item.keywords || []).map(normalizeText);
    const normDesc = normalizeText(item.description);
    const normCat = normalizeText(cat ? `${cat.name} ${cat.shortName}` : item.category);
    const cpSearch = `${item.codePoint} ${item.solidCodePoint} ${item.codePoint.replace(/^0x/, '')} ${item.solidCodePoint.replace(/^0x/, '')}`.toLowerCase();

    const fullHaystack = [
      normId,
      normLabel,
      normDart,
      normSolidDart,
      normalizeText(camelSplit),
      normalizeText(solidSplit),
      normKeywords.join(' '),
      normDesc,
      normCat,
      cpSearch,
    ].join(' ');

    return {
      ...item,
      regChar,
      solChar,
      catName: cat ? cat.name : item.category,
      catShortName: cat ? cat.shortName : item.category,
      _s: {
        id: normId,
        label: normLabel,
        dart: normDart,
        solidDart: normSolidDart,
        keywords: normKeywords,
        cp: cpSearch,
        all: fullHaystack,
      },
    };
  });

  // ---------------------------------------------------------------------------
  // State
  // ---------------------------------------------------------------------------

  const state = {
    query: '',
    category: 'all',
    style: 'paired', // 'paired' | 'regular' | 'solid'
    size: 32,
    color: 'default',
    filtered: icons.slice(),
    activeIconId: null,
    activeSnippet: 'toggle', // 'toggle' | 'icon' | 'catalog'
  };

  // ---------------------------------------------------------------------------
  // DOM References
  // ---------------------------------------------------------------------------

  const el = {
    brandHome: document.getElementById('brandHome'),
    versionBadge: document.getElementById('versionBadge'),
    heroStats: document.getElementById('heroStats'),
    copyInstallBtn: document.getElementById('copyInstallBtn'),
    themeToggleBtn: document.getElementById('themeToggleBtn'),
    controlsSticky: document.getElementById('controlsSticky'),
    searchInput: document.getElementById('searchInput'),
    searchClearBtn: document.getElementById('searchClearBtn'),
    searchKbd: document.getElementById('searchKbd'),
    segButtons: Array.from(document.querySelectorAll('.seg-btn')),
    sizeSlider: document.getElementById('sizeSlider'),
    sizeLabel: document.getElementById('sizeLabel'),
    swatches: Array.from(document.querySelectorAll('.swatch[data-color]')),
    customColorInput: document.getElementById('customColorInput'),
    customSwatchLabel: document.querySelector('.swatch-custom'),
    categoryPills: document.getElementById('categoryPills'),
    resultsCount: document.getElementById('resultsCount'),
    resetFiltersBtn: document.getElementById('resetFiltersBtn'),
    iconGrid: document.getElementById('iconGrid'),
    emptyState: document.getElementById('emptyState'),
    emptyTitle: document.getElementById('emptyTitle'),
    emptyResetBtn: document.getElementById('emptyResetBtn'),
    emptySuggestions: document.getElementById('emptySuggestions'),
    modal: document.getElementById('inspectorModal'),
    modalTitle: document.getElementById('modalTitle'),
    modalCategoryBtn: document.getElementById('modalCategoryBtn'),
    modalDesc: document.getElementById('modalDesc'),
    modalPrevBtn: document.getElementById('modalPrevBtn'),
    modalNextBtn: document.getElementById('modalNextBtn'),
    modalCloseBtn: document.getElementById('modalCloseBtn'),
    modalRegularCp: document.getElementById('modalRegularCp'),
    modalSolidCp: document.getElementById('modalSolidCp'),
    modalRegularGlyph: document.getElementById('modalRegularGlyph'),
    modalSolidGlyph: document.getElementById('modalSolidGlyph'),
    modalRegularName: document.getElementById('modalRegularName'),
    modalSolidName: document.getElementById('modalSolidName'),
    copyRegularWidgetBtn: document.getElementById('copyRegularWidgetBtn'),
    copyRegularNameBtn: document.getElementById('copyRegularNameBtn'),
    downloadRegularSvgBtn: document.getElementById('downloadRegularSvgBtn'),
    copySolidWidgetBtn: document.getElementById('copySolidWidgetBtn'),
    copySolidNameBtn: document.getElementById('copySolidNameBtn'),
    downloadSolidSvgBtn: document.getElementById('downloadSolidSvgBtn'),
    snippetTabs: Array.from(document.querySelectorAll('.snippet-tab')),
    snippetCode: document.getElementById('snippetCode'),
    copySnippetBtn: document.getElementById('copySnippetBtn'),
    modalKeywords: document.getElementById('modalKeywords'),
    modalGithubLink: document.getElementById('modalGithubLink'),
    toast: document.getElementById('toast'),
    toastText: document.getElementById('toastText'),
  };

  // ---------------------------------------------------------------------------
  // Clipboard & Toast
  // ---------------------------------------------------------------------------

  let toastTimer = null;

  function showToast(message) {
    el.toastText.textContent = message;
    el.toast.hidden = false;
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => {
      el.toast.hidden = true;
    }, 2200);
  }

  async function copyText(text, toastMessage) {
    try {
      if (navigator.clipboard && window.isSecureContext) {
        await navigator.clipboard.writeText(text);
      } else {
        const ta = document.createElement('textarea');
        ta.value = text;
        ta.style.position = 'fixed';
        ta.style.opacity = '0';
        document.body.appendChild(ta);
        ta.select();
        document.execCommand('copy');
        ta.remove();
      }
      showToast(toastMessage || `Copied: ${text}`);
      return true;
    } catch (err) {
      console.error('Copy failed:', err);
      showToast('Unable to copy to clipboard');
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // URL Sync
  // ---------------------------------------------------------------------------

  function readUrlParams() {
    const params = new URLSearchParams(window.location.search);
    const q = params.get('q');
    const cat = params.get('cat');
    const style = params.get('style');
    const icon = params.get('icon');

    if (q) state.query = q;
    if (cat && (cat === 'all' || categoryMap.has(cat))) state.category = cat;
    if (style && ['paired', 'regular', 'solid'].includes(style)) state.style = style;
    return icon;
  }

  function syncUrlParams() {
    if (window.location.protocol === 'file:') return;
    const params = new URLSearchParams();
    if (state.query.trim()) params.set('q', state.query.trim());
    if (state.category !== 'all') params.set('cat', state.category);
    if (state.style !== 'paired') params.set('style', state.style);
    if (state.activeIconId) params.set('icon', state.activeIconId);
    const qs = params.toString();
    const newUrl = qs ? `${window.location.pathname}?${qs}` : window.location.pathname;
    window.history.replaceState(null, '', newUrl);
  }

  // ---------------------------------------------------------------------------
  // Filtering & Ranking
  // ---------------------------------------------------------------------------

  function scoreMatch(item, rawQuery, tokens) {
    const s = item._s;
    for (const token of tokens) {
      if (!s.all.includes(token)) return -1;
    }
    if (s.dart === rawQuery || s.solidDart === rawQuery || s.id === rawQuery || s.label === rawQuery) {
      return 100;
    }
    if (s.dart.startsWith(rawQuery) || s.label.startsWith(rawQuery) || s.id.startsWith(rawQuery)) {
      return 80;
    }
    if (s.keywords.some((k) => k === rawQuery)) {
      return 70;
    }
    if (s.keywords.some((k) => k.startsWith(rawQuery))) {
      return 55;
    }
    if (s.cp.includes(rawQuery)) {
      return 50;
    }
    if (s.label.includes(rawQuery) || s.dart.includes(rawQuery) || s.solidDart.includes(rawQuery)) {
      return 40;
    }
    return 10;
  }

  function computeFilteredIcons() {
    const rawNorm = normalizeText(state.query);
    const tokens = rawNorm ? rawNorm.split(' ').filter(Boolean) : [];

    let list = state.category === 'all'
      ? icons
      : icons.filter((item) => item.category === state.category);

    if (tokens.length > 0) {
      const scored = [];
      for (let i = 0; i < list.length; i++) {
        const sc = scoreMatch(list[i], rawNorm, tokens);
        if (sc > 0) scored.push({ item: list[i], score: sc, idx: i });
      }
      scored.sort((a, b) => b.score - a.score || a.idx - b.idx);
      list = scored.map((x) => x.item);
    }

    state.filtered = list;
  }

  // ---------------------------------------------------------------------------
  // Rendering
  // ---------------------------------------------------------------------------

  function renderCategories() {
    const frag = document.createDocumentFragment();

    const makePill = (id, label, count, glyphHex) => {
      const btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'cat-pill' + (state.category === id ? ' is-active' : '');
      btn.dataset.category = id;
      btn.setAttribute('aria-pressed', String(state.category === id));
      btn.innerHTML =
        (glyphHex ? `<span class="fi-glyph cat-pill-icon" aria-hidden="true">${hexToChar(glyphHex)}</span>` : '') +
        `<span>${escapeHtml(label)}</span>` +
        `<span class="cat-pill-count">${count}</span>`;
      return btn;
    };

    frag.appendChild(makePill('all', 'All Icons', icons.length, '0xe8f8'));
    for (const cat of DATA.categories) {
      frag.appendChild(makePill(cat.id, cat.shortName, categoryCounts.get(cat.id) || 0, cat.icon));
    }

    el.categoryPills.innerHTML = '';
    el.categoryPills.appendChild(frag);
  }

  function updateActiveCategoryPill() {
    const pills = el.categoryPills.querySelectorAll('.cat-pill');
    pills.forEach((pill) => {
      const active = pill.dataset.category === state.category;
      pill.classList.toggle('is-active', active);
      pill.setAttribute('aria-pressed', String(active));
    });
  }

  const COPY_SVG =
    '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect width="14" height="14" x="8" y="8" rx="2"/><path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2"/></svg>';
  const CHECK_SVG =
    '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 6 9 17l-5-5"/></svg>';

  function renderGrid() {
    computeFilteredIcons();
    const list = state.filtered;
    const mode = state.style;

    // Update results summary
    const isFiltered = state.query.trim().length > 0 || state.category !== 'all';
    el.resetFiltersBtn.hidden = !isFiltered;

    if (mode === 'paired') {
      el.resultsCount.textContent = `Showing ${list.length} ${list.length === 1 ? 'pair' : 'pairs'} (${list.length * 2} icons)`;
    } else {
      const styleLabel = mode === 'regular' ? 'Regular' : 'Solid';
      el.resultsCount.textContent = `Showing ${list.length} ${styleLabel} ${list.length === 1 ? 'icon' : 'icons'}`;
    }

    el.iconGrid.className = `icon-grid mode-${mode}`;

    if (list.length === 0) {
      el.iconGrid.innerHTML = '';
      el.emptyTitle.textContent = state.query.trim()
        ? `No icons found for "${state.query.trim()}"`
        : 'No icons in this category';
      el.emptyState.hidden = false;
      syncUrlParams();
      return;
    }

    el.emptyState.hidden = true;
    const frag = document.createDocumentFragment();

    for (const item of list) {
      const card = document.createElement('article');
      card.className = 'icon-card';
      card.tabIndex = 0;
      card.dataset.id = item.id;
      card.setAttribute('role', 'button');
      card.setAttribute('aria-label', `${item.label} (${item.dartName})`);

      const primaryGetter = mode === 'solid' ? item.solidDartName : item.dartName;

      let stageHtml;
      if (mode === 'paired') {
        stageHtml =
          `<span class="fi-glyph icon-glyph-regular" title="Regular: ${item.dartName}">${item.regChar}</span>` +
          `<span class="pair-dot" aria-hidden="true"></span>` +
          `<span class="fi-glyph icon-glyph-solid" title="Solid: ${item.solidDartName}">${item.solChar}</span>`;
      } else if (mode === 'regular') {
        stageHtml = `<span class="fi-glyph icon-glyph-regular">${item.regChar}</span>`;
      } else {
        stageHtml = `<span class="fi-glyph icon-glyph-solid">${item.solChar}</span>`;
      }

      card.innerHTML =
        `<button type="button" class="card-copy-btn" data-copy-getter="${primaryGetter}" title="Copy Icon(FlutterIslamicIcons.${primaryGetter})" aria-label="Copy Flutter code for ${primaryGetter}">${COPY_SVG}</button>` +
        `<div class="icon-card-stage">${stageHtml}</div>` +
        `<div class="icon-card-meta">` +
        `  <span class="icon-card-name">${escapeHtml(primaryGetter)}</span>` +
        `  <span class="icon-card-label">${escapeHtml(item.label)}</span>` +
        `</div>`;

      frag.appendChild(card);
    }

    el.iconGrid.innerHTML = '';
    el.iconGrid.appendChild(frag);
    syncUrlParams();
  }

  // ---------------------------------------------------------------------------
  // Inspector Modal
  // ---------------------------------------------------------------------------

  function getActiveIcon() {
    if (!state.activeIconId) return null;
    return icons.find((i) => i.id === state.activeIconId) || null;
  }

  function buildSnippet(item, type) {
    if (type === 'toggle') {
      const raw =
        `IslamicIcon.toggle(\n` +
        `  regular: FlutterIslamicIcons.${item.dartName},\n` +
        `  solid: FlutterIslamicIcons.${item.solidDartName},\n` +
        `  isSolid: isSelected,\n` +
        `  size: ${state.size},\n` +
        `)`;
      const html =
        `<span class="tok-cls">IslamicIcon</span>.toggle(\n` +
        `  <span class="tok-prop">regular</span>: <span class="tok-cls">FlutterIslamicIcons</span>.${escapeHtml(item.dartName)},\n` +
        `  <span class="tok-prop">solid</span>: <span class="tok-cls">FlutterIslamicIcons</span>.${escapeHtml(item.solidDartName)},\n` +
        `  <span class="tok-prop">isSolid</span>: isSelected,\n` +
        `  <span class="tok-prop">size</span>: <span class="tok-num">${state.size}</span>,\n` +
        `)`;
      return { raw, html };
    }

    if (type === 'icon') {
      const raw =
        `// Regular outline\n` +
        `const Icon(FlutterIslamicIcons.${item.dartName}, size: ${state.size})\n\n` +
        `// Solid filled\n` +
        `const Icon(FlutterIslamicIcons.${item.solidDartName}, size: ${state.size})`;
      const html =
        `<span class="tok-cmt">// Regular outline</span>\n` +
        `<span class="tok-kw">const</span> <span class="tok-cls">Icon</span>(<span class="tok-cls">FlutterIslamicIcons</span>.${escapeHtml(item.dartName)}, <span class="tok-prop">size</span>: <span class="tok-num">${state.size}</span>)\n\n` +
        `<span class="tok-cmt">// Solid filled</span>\n` +
        `<span class="tok-kw">const</span> <span class="tok-cls">Icon</span>(<span class="tok-cls">FlutterIslamicIcons</span>.${escapeHtml(item.solidDartName)}, <span class="tok-prop">size</span>: <span class="tok-num">${state.size}</span>)`;
      return { raw, html };
    }

    const raw =
      `import 'package:flutter_islamic_icons/catalog.dart';\n\n` +
      `final solid = FlutterIslamicIcons.${item.dartName}.asSolid;\n` +
      `final regular = FlutterIslamicIcons.${item.solidDartName}.asRegular;`;
    const html =
      `<span class="tok-kw">import</span> <span class="tok-str">'package:flutter_islamic_icons/catalog.dart'</span>;\n\n` +
      `<span class="tok-kw">final</span> solid = <span class="tok-cls">FlutterIslamicIcons</span>.${escapeHtml(item.dartName)}.asSolid;\n` +
      `<span class="tok-kw">final</span> regular = <span class="tok-cls">FlutterIslamicIcons</span>.${escapeHtml(item.solidDartName)}.asRegular;`;
    return { raw, html };
  }

  function renderModalSnippet(item) {
    const { html } = buildSnippet(item, state.activeSnippet);
    el.snippetCode.innerHTML = html;
    el.snippetTabs.forEach((tab) => {
      const active = tab.dataset.snippet === state.activeSnippet;
      tab.classList.toggle('is-active', active);
      tab.setAttribute('aria-selected', String(active));
    });
  }

  function openInspector(iconId) {
    const item = icons.find((i) => i.id === iconId);
    if (!item) return;

    state.activeIconId = item.id;
    el.modalTitle.textContent = item.label;
    el.modalCategoryBtn.textContent = item.catName;
    el.modalCategoryBtn.dataset.category = item.category;
    el.modalDesc.textContent = item.description;

    el.modalRegularCp.textContent = item.codePoint;
    el.modalSolidCp.textContent = item.solidCodePoint;
    el.modalRegularGlyph.textContent = item.regChar;
    el.modalSolidGlyph.textContent = item.solChar;
    el.modalRegularName.textContent = item.dartName;
    el.modalSolidName.textContent = item.solidDartName;

    renderModalSnippet(item);

    // Keywords
    const kwFrag = document.createDocumentFragment();
    for (const kw of item.keywords || []) {
      const btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'kw-chip';
      btn.textContent = `#${kw}`;
      btn.dataset.kw = kw;
      kwFrag.appendChild(btn);
    }
    el.modalKeywords.innerHTML = '';
    el.modalKeywords.appendChild(kwFrag);

    el.modalGithubLink.href = `${DATA.repository}/blob/main/assets/svg/regular/${item.id}.svg`;

    el.modal.hidden = false;
    document.body.style.overflow = 'hidden';
    syncUrlParams();
  }

  function closeInspector() {
    if (el.modal.hidden) return;
    el.modal.hidden = true;
    document.body.style.overflow = '';
    state.activeIconId = null;
    syncUrlParams();
  }

  function navigateInspector(delta) {
    if (!state.activeIconId || state.filtered.length < 2) return;
    const idx = state.filtered.findIndex((i) => i.id === state.activeIconId);
    if (idx === -1) return;
    const nextIdx = (idx + delta + state.filtered.length) % state.filtered.length;
    openInspector(state.filtered[nextIdx].id);
  }

  async function downloadSvg(item, variant) {
    const rawUrl = `https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/assets/svg/${variant}/${item.id}.svg`;
    const fileName = variant === 'solid' ? `${item.id}_solid.svg` : `${item.id}.svg`;
    try {
      const res = await fetch(rawUrl);
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
      const svgText = await res.text();
      const blob = new Blob([svgText], { type: 'image/svg+xml;charset=utf-8' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = fileName;
      document.body.appendChild(a);
      a.click();
      a.remove();
      setTimeout(() => URL.revokeObjectURL(url), 1000);
      showToast(`Downloaded ${fileName}`);
    } catch (err) {
      // Fallback: open directly on GitHub
      window.open(`${DATA.repository}/blob/main/assets/svg/${variant}/${item.id}.svg`, '_blank', 'noopener');
    }
  }

  // ---------------------------------------------------------------------------
  // Event Wiring
  // ---------------------------------------------------------------------------

  function setQuery(q) {
    state.query = q;
    el.searchInput.value = q;
    const hasText = q.length > 0;
    el.searchClearBtn.hidden = !hasText;
    el.searchKbd.hidden = hasText;
    renderGrid();
  }

  function setStyle(style) {
    state.style = style;
    el.segButtons.forEach((btn) => {
      const active = btn.dataset.style === style;
      btn.classList.toggle('is-active', active);
      btn.setAttribute('aria-selected', String(active));
    });
    renderGrid();
  }

  function setSize(size) {
    state.size = Number(size);
    el.sizeSlider.value = String(state.size);
    el.sizeLabel.textContent = `${state.size}px`;
    document.documentElement.style.setProperty('--icon-size', `${state.size}px`);
    const active = getActiveIcon();
    if (active) renderModalSnippet(active);
  }

  function setColor(color) {
    state.color = color;
    el.swatches.forEach((sw) => sw.classList.toggle('is-active', sw.dataset.color === color));
    const isCustom = color !== 'default' && !el.swatches.some((sw) => sw.dataset.color === color);
    el.customSwatchLabel.classList.toggle('is-active', isCustom);

    if (color === 'default') {
      document.documentElement.classList.remove('has-custom-color');
      document.documentElement.style.removeProperty('--user-icon-color');
    } else {
      document.documentElement.classList.add('has-custom-color');
      document.documentElement.style.setProperty('--user-icon-color', color);
    }
  }

  function resetAllFilters() {
    state.category = 'all';
    updateActiveCategoryPill();
    setQuery('');
  }

  // Brand click resets filters smoothly
  el.brandHome.addEventListener('click', (e) => {
    e.preventDefault();
    resetAllFilters();
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });

  // Theme toggle
  el.themeToggleBtn.addEventListener('click', () => {
    const current = document.documentElement.getAttribute('data-theme') || 'light';
    const next = current === 'dark' ? 'light' : 'dark';
    document.documentElement.setAttribute('data-theme', next);
    try { localStorage.setItem('fii_theme', next); } catch (e) {}
  });

  // Install command copy
  el.copyInstallBtn.addEventListener('click', () => {
    copyText('flutter pub add flutter_islamic_icons', 'Copied: flutter pub add flutter_islamic_icons');
  });

  // Search input
  el.searchInput.addEventListener('input', (e) => {
    const val = e.target.value;
    state.query = val;
    const hasText = val.length > 0;
    el.searchClearBtn.hidden = !hasText;
    el.searchKbd.hidden = hasText;
    renderGrid();
  });

  el.searchClearBtn.addEventListener('click', () => {
    setQuery('');
    el.searchInput.focus();
  });

  // Style switcher
  el.segButtons.forEach((btn) => {
    btn.addEventListener('click', () => setStyle(btn.dataset.style));
  });

  // Size slider
  el.sizeSlider.addEventListener('input', (e) => setSize(e.target.value));

  // Color swatches
  el.swatches.forEach((sw) => {
    sw.addEventListener('click', () => setColor(sw.dataset.color));
  });
  el.customColorInput.addEventListener('input', (e) => {
    setColor(e.target.value);
  });

  // Category clicks
  el.categoryPills.addEventListener('click', (e) => {
    const pill = e.target.closest('.cat-pill');
    if (!pill) return;
    state.category = pill.dataset.category;
    updateActiveCategoryPill();
    renderGrid();
  });

  // Reset buttons & empty state suggestions
  el.resetFiltersBtn.addEventListener('click', resetAllFilters);
  el.emptyResetBtn.addEventListener('click', resetAllFilters);
  el.emptySuggestions.addEventListener('click', (e) => {
    const pill = e.target.closest('.suggestion-pill');
    if (!pill) return;
    state.category = 'all';
    updateActiveCategoryPill();
    setQuery(pill.dataset.query);
  });

  // Grid delegation (quick copy + open inspector)
  el.iconGrid.addEventListener('click', async (e) => {
    const copyBtn = e.target.closest('.card-copy-btn');
    if (copyBtn) {
      e.stopPropagation();
      const getter = copyBtn.dataset.copyGetter;
      const snippet = `const Icon(FlutterIslamicIcons.${getter})`;
      const ok = await copyText(snippet, `Copied: ${snippet}`);
      if (ok) {
        copyBtn.classList.add('is-copied');
        copyBtn.innerHTML = CHECK_SVG;
        setTimeout(() => {
          copyBtn.classList.remove('is-copied');
          copyBtn.innerHTML = COPY_SVG;
        }, 1200);
      }
      return;
    }

    const card = e.target.closest('.icon-card');
    if (card) {
      openInspector(card.dataset.id);
    }
  });

  el.iconGrid.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' || e.key === ' ') {
      const card = e.target.closest('.icon-card');
      if (card && !e.target.closest('.card-copy-btn')) {
        e.preventDefault();
        openInspector(card.dataset.id);
      }
    }
  });

  // Modal controls
  el.modalCloseBtn.addEventListener('click', closeInspector);
  el.modalPrevBtn.addEventListener('click', () => navigateInspector(-1));
  el.modalNextBtn.addEventListener('click', () => navigateInspector(1));
  el.modal.addEventListener('click', (e) => {
    if (e.target === el.modal) closeInspector();
  });

  el.modalCategoryBtn.addEventListener('click', () => {
    const cat = el.modalCategoryBtn.dataset.category;
    closeInspector();
    if (cat && categoryMap.has(cat)) {
      state.category = cat;
      updateActiveCategoryPill();
      renderGrid();
    }
  });

  el.copyRegularWidgetBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (item) copyText(`const Icon(FlutterIslamicIcons.${item.dartName})`);
  });
  el.copyRegularNameBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (item) copyText(`FlutterIslamicIcons.${item.dartName}`);
  });
  el.downloadRegularSvgBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (item) downloadSvg(item, 'regular');
  });

  el.copySolidWidgetBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (item) copyText(`const Icon(FlutterIslamicIcons.${item.solidDartName})`);
  });
  el.copySolidNameBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (item) copyText(`FlutterIslamicIcons.${item.solidDartName}`);
  });
  el.downloadSolidSvgBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (item) downloadSvg(item, 'solid');
  });

  el.snippetTabs.forEach((tab) => {
    tab.addEventListener('click', () => {
      state.activeSnippet = tab.dataset.snippet;
      const item = getActiveIcon();
      if (item) renderModalSnippet(item);
    });
  });

  el.copySnippetBtn.addEventListener('click', () => {
    const item = getActiveIcon();
    if (!item) return;
    const { raw } = buildSnippet(item, state.activeSnippet);
    copyText(raw, 'Copied Flutter code snippet');
  });

  el.modalKeywords.addEventListener('click', (e) => {
    const chip = e.target.closest('.kw-chip');
    if (!chip) return;
    closeInspector();
    state.category = 'all';
    updateActiveCategoryPill();
    setQuery(chip.dataset.kw);
  });

  // Global keyboard shortcuts
  document.addEventListener('keydown', (e) => {
    if (!el.modal.hidden) {
      if (e.key === 'Escape') {
        e.preventDefault();
        closeInspector();
      } else if (e.key === 'ArrowLeft') {
        e.preventDefault();
        navigateInspector(-1);
      } else if (e.key === 'ArrowRight') {
        e.preventDefault();
        navigateInspector(1);
      }
      return;
    }

    const activeTag = document.activeElement && document.activeElement.tagName;
    const isTyping = activeTag === 'INPUT' || activeTag === 'TEXTAREA';

    if (e.key === '/' && !isTyping && !e.metaKey && !e.ctrlKey && !e.altKey) {
      e.preventDefault();
      el.searchInput.focus();
      el.searchInput.select();
    } else if (e.key === 'Escape' && document.activeElement === el.searchInput && state.query) {
      e.preventDefault();
      setQuery('');
    }
  });

  // Sticky bar elevation observer
  const stickyObserver = new IntersectionObserver(
    ([entry]) => {
      el.controlsSticky.classList.toggle('is-stuck', !entry.isIntersecting);
    },
    { threshold: 0 }
  );
  const heroEl = document.querySelector('.hero-header');
  if (heroEl) stickyObserver.observe(heroEl);

  // ---------------------------------------------------------------------------
  // Initialize
  // ---------------------------------------------------------------------------

  el.versionBadge.textContent = `v${DATA.version}`;
  el.heroStats.textContent = `${icons.length * 2} crisp icons · ${icons.length} Regular & Solid pairs · ${DATA.categories.length} categories · 100% tree-shakeable`;

  const initialIcon = readUrlParams();
  el.searchInput.value = state.query;
  el.searchClearBtn.hidden = !state.query;
  el.searchKbd.hidden = Boolean(state.query);
  el.segButtons.forEach((btn) => {
    const active = btn.dataset.style === state.style;
    btn.classList.toggle('is-active', active);
    btn.setAttribute('aria-selected', String(active));
  });

  renderCategories();
  renderGrid();

  if (initialIcon) {
    openInspector(initialIcon);
  }
})();
