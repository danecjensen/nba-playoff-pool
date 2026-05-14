module ApplicationHelper
  def stage_lock_text(lock_time)
    return "No matches scheduled yet" if lock_time.blank?
    if lock_time <= Time.current
      "Locked since #{lock_time.in_time_zone("America/New_York").strftime("%-d %b %Y, %-l:%M %p %Z")}"
    else
      "Locks at #{lock_time.in_time_zone("America/New_York").strftime("%-d %b %Y, %-l:%M %p %Z")}"
    end
  end

  def stage_badge(stage_name)
    content_tag(:span, Match::STAGE_NAMES[stage_name], class: "badge bg-secondary")
  end
end
