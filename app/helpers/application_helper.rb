module ApplicationHelper
  def brand_mark_svg(classes: "h-8 w-8 md:h-[38px] md:w-[38px] drop-shadow-md shrink-0")
    tag.svg(class: "brand-mark #{classes}", viewBox: "0 0 64 64", "aria-hidden": true) do
      safe_join([
        tag.rect(width: 64, height: 64, rx: 15, fill: "#3730A3"),
        tag.g(stroke: "#FBBF24", "stroke-width": 2.5, "stroke-linecap": "round") do
          tag.path(d: "M8 11l-3.5-3M35 11l3.5-3M21.5 6V2")
        end,
        tag.rect(x: 18, y: 15, width: 7, height: 38, rx: 3.5, fill: "#fff"),
        tag.rect(x: 11, y: 10, width: 21, height: 9, rx: 2.5, fill: "#FBBF24"),
        tag.circle(cx: 35, cy: 41, r: 10.5, fill: "none", stroke: "#fff", "stroke-width": 7)
      ])
    end
  end

  def verified_shield_badge_svg(classes: "w-4 h-4 text-sky-500")
    tag.svg(class: classes, viewBox: "0 0 24 24", "aria-label": "Verified", role: "img") do
      safe_join([
        tag.path(fill: "currentColor", d: "M12 1.8l2.5 1.9 3.1-.2.9 3 2.6 1.7-1 3 1 3-2.6 1.7-.9 3-3.1-.2L12 22.2l-2.5-1.9-3.1.2-.9-3-2.6-1.7 1-3-1-3 2.6-1.7.9-3 3.1.2L12 1.8z"),
        tag.path(d: "M8.3 12.2l2.5 2.5 4.9-5", fill: "none", stroke: "#fff", "stroke-width": 2.2, "stroke-linecap": "round", "stroke-linejoin": "round")
      ])
    end
  end

  def service_illustration_svg(key, classes: "h-[64px] w-auto self-start -ml-1")
    content = case key.to_s
              when "painter"
                <<~SVG
                  <svg class="#{classes}" viewBox="0 0 110 74" fill="none" aria-hidden="true">
                    <rect x="6" y="10" width="96" height="56" rx="14" fill="#F5F3FF"/>
                    <rect x="24" y="18" width="44" height="16" rx="5" fill="#7C3AED"/>
                    <rect x="28" y="21" width="36" height="10" rx="3" fill="#DDD6FE"/>
                    <path d="M68 26h10a4 4 0 014 4v8a4 4 0 01-4 4H50v8" stroke="#4C1D95" stroke-width="3.5" stroke-linecap="round"/>
                    <rect x="44" y="50" width="12" height="16" rx="4" fill="#F59E0B"/>
                    <circle cx="88" cy="52" r="8" fill="#C4B5FD"/>
                    <circle cx="20" cy="52" r="5" fill="#FDE68A"/>
                  </svg>
                SVG
              when "carpenter"
                <<~SVG
                  <svg class="#{classes}" viewBox="0 0 110 74" fill="none" aria-hidden="true">
                    <rect x="6" y="10" width="96" height="56" rx="14" fill="#FFF7ED"/>
                    <path d="M22 50L66 22l12 12-44 28-12-12z" fill="#F97316"/>
                    <path d="M64 20l14-4 6 6-4 14-16-16z" fill="#9A3412"/>
                    <rect x="26" y="46" width="54" height="10" rx="3" fill="#FDBA74"/>
                    <path d="M36 46v10M50 46v10M64 46v10" stroke="#EA580C" stroke-width="2"/>
                  </svg>
                SVG
              when "electrician"
                <<~SVG
                  <svg class="#{classes}" viewBox="0 0 110 74" fill="none" aria-hidden="true">
                    <rect x="6" y="10" width="96" height="56" rx="14" fill="#EFF6FF"/>
                    <circle cx="54" cy="38" r="21" fill="#DBEAFE"/>
                    <path d="M58 18L40 40h13l-4 18 20-24H55l3-16z" fill="#2563EB" stroke="#1D4ED8" stroke-width="1.5" stroke-linejoin="round"/>
                    <circle cx="26" cy="26" r="4" fill="#FBBF24"/>
                    <circle cx="84" cy="50" r="4" fill="#93C5FD"/>
                  </svg>
                SVG
              when "mason"
                <<~SVG
                  <svg class="#{classes}" viewBox="0 0 110 74" fill="none" aria-hidden="true">
                    <rect x="6" y="10" width="96" height="56" rx="14" fill="#FFF1F2"/>
                    <rect x="22" y="42" width="28" height="12" rx="3" fill="#F43F5E"/>
                    <rect x="54" y="42" width="28" height="12" rx="3" fill="#FB7185"/>
                    <rect x="38" y="28" width="28" height="12" rx="3" fill="#E11D48"/>
                    <path d="M70 20l16 8-12 10-12-8 8-10z" fill="#475569"/>
                    <path d="M78 28l10 10" stroke="#F59E0B" stroke-width="4" stroke-linecap="round"/>
                  </svg>
                SVG
              else
                <<~SVG
                  <svg class="#{classes}" viewBox="0 0 110 74" fill="none" aria-hidden="true">
                    <rect x="6" y="10" width="96" height="56" rx="14" fill="#F0FDFA"/>
                    <path d="M26 42h44a8 8 0 008-8V24" stroke="#0F766E" stroke-width="8" stroke-linecap="round"/>
                    <rect x="22" y="34" width="12" height="16" rx="3" fill="#14B8A6"/>
                    <path d="M78 19v9M72 23h12" stroke="#F59E0B" stroke-width="4" stroke-linecap="round"/>
                    <path d="M52 50c0 4.5-3.5 8-6 8s-6-3.5-6-8c0-3.5 6-10 6-10s6 6.5 6 10z" fill="#38BDF8"/>
                  </svg>
                SVG
              end
    content.html_safe
  end

  def mistri_avatar_html(user, size: "h-[66px] w-[66px]", text_size: "text-xl")
    if user.avatar_key.present? && %w[young_man man_mustache worker_white_helmet worker_cap].include?(user.avatar_key)
      bg, shirt, hat = case user.avatar_key
                       when "young_man" then %w[#EDE9FE #4F46E5 #F59E0B]
                       when "man_mustache" then %w[#FFEDD5 #EA580C #7C2D12]
                       when "worker_white_helmet" then %w[#DBEAFE #2563EB #FFFFFF]
                       else %w[#D1FAE5 #059669 #1E293B]
                       end
      svg = <<~SVG
        <svg class="#{size} rounded-full ring-[3px] ring-white shadow-md shrink-0" viewBox="0 0 80 80" fill="none" aria-hidden="true">
          <rect width="80" height="80" rx="40" fill="#{bg}"/>
          <path d="M16 78c2-15 11-22 24-22s22 7 24 22" fill="#{shirt}"/>
          <circle cx="40" cy="36" r="14" fill="#FDBA74"/>
          <path d="M26 32c2-10 26-10 28 0" fill="#{hat}"/>
          <rect x="24" y="29" width="32" height="5" rx="2.5" fill="#{hat}"/>
          <circle cx="35" cy="36" r="1.8" fill="#1E293B"/>
          <circle cx="45" cy="36" r="1.8" fill="#1E293B"/>
          <path d="M35 42c2.5 2 7.5 2 10 0" stroke="#7C2D12" stroke-width="2" stroke-linecap="round"/>
        </svg>
      SVG
      svg.html_safe
    else
      tag.span(
        user.initials,
        class: "flex #{size} shrink-0 items-center justify-center rounded-full bg-gradient-to-br from-indigo-100 to-indigo-200 #{text_size} font-extrabold text-indigo-700 ring-[3px] ring-white shadow-md"
      )
    end
  end

  def booking_status_badge(status)
    styles = {
      "open" => "bg-indigo-50 text-indigo-700 border-indigo-200",
      "quoted" => "bg-amber-50 text-amber-800 border-amber-200",
      "hired" => "bg-sky-50 text-sky-700 border-sky-200",
      "in_progress" => "bg-purple-50 text-purple-700 border-purple-200",
      "completed" => "bg-emerald-50 text-emerald-700 border-emerald-200",
      "cancelled" => "bg-rose-50 text-rose-700 border-rose-200"
    }
    label = status.to_s.humanize
    tag.span(label, class: "inline-flex items-center rounded-full border px-2.5 py-0.5 text-xs font-bold #{styles[status.to_s] || 'bg-slate-100 text-slate-700 border-slate-200'}")
  end

  def star_rating_display(rating, count = nil)
    return tag.span("No reviews yet", class: "text-ink-muted") if rating.blank?

    safe_join([
      tag.span("★", class: "text-amber-500 text-sm"),
      tag.span(format("%.1f", rating), class: "font-bold text-ink"),
      count ? tag.span("(#{count} #{count == 1 ? 'review' : 'reviews'})", class: "text-ink-muted") : nil
    ].compact, " ")
  end
end
