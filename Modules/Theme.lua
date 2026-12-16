local _, addon = ...

local Theme = {
    colors = {
        window = { 0.04, 0.04, 0.05, 0.98 },
        titleBar = { 0.05, 0.05, 0.07, 0.98 },
        sidebar = { 0.055, 0.055, 0.06, 0.96 },
        workspace = { 0.05, 0.05, 0.055, 0.96 },
        card = { 0.085, 0.085, 0.095, 0.94 },
        cardSoft = { 0.075, 0.075, 0.085, 0.9 },
        cardInset = { 0.06, 0.06, 0.07, 0.95 },
        -- Opaque surface for Filters / Blacklist / Changelog popovers.
        popover = { 0.07, 0.07, 0.08, 1 },
        input = { 0.045, 0.045, 0.05, 0.98 },
        border = { 0.16, 0.16, 0.22, 0.92 },
        borderSoft = { 0.13, 0.13, 0.18, 0.85 },
        borderMuted = { 0.11, 0.11, 0.14, 0.8 },
        accent = { 0.38, 0.82, 0.88, 1 },
        -- Brand partner for GetAddonName / GetOpenAddonLabel only; chrome uses accent.
        accentAlt = { 0.78, 0.62, 0.95, 1 },
        accentSoft = { 0.22, 0.48, 0.55, 0.95 },
        accentDim = { 0.12, 0.28, 0.34, 0.92 },
        success = { 0.26, 0.72, 0.44, 1 },
        warning = { 0.9, 0.68, 0.26, 1 },
        danger = { 0.78, 0.29, 0.27, 1 },
        text = { 0.92, 0.93, 0.96, 1 },
        textMuted = { 0.68, 0.70, 0.74, 1 },
        textDim = { 0.5, 0.5, 0.52, 1 },
        disabledButton = { 0.22, 0.22, 0.24, 0.96 },
        disabledButtonBorder = { 0.38, 0.38, 0.4, 0.95 },
        disabledButtonText = { 0.62, 0.62, 0.64, 1 },
        scrim = { 0, 0, 0, 0.55 },
        scrollTrack = { 0.12, 0.12, 0.14, 0.55 },
    },
}

addon.Theme = Theme

function Theme.UnpackColor(color)
    return color[1], color[2], color[3], color[4] or 1
end

function Theme.ApplyGradient(texture, orientation, fromColor, toColor)
    texture:SetColorTexture(1, 1, 1, 1)
    texture:SetGradient(
        orientation,
        CreateColor(Theme.UnpackColor(fromColor)),
        CreateColor(Theme.UnpackColor(toColor))
    )
end

function Theme.GradientText(text, fromColor, toColor)
    text = text or ""
    fromColor = fromColor or Theme.colors.accent
    toColor = toColor or Theme.colors.accentAlt
    local len = #text
    if len == 0 then
        return text
    end

    local fromR, fromG, fromB = Theme.UnpackColor(fromColor)
    local toR, toG, toB = Theme.UnpackColor(toColor)
    local parts = {}
    for i = 1, len do
        local t = (len == 1) and 0 or ((i - 1) / (len - 1))
        parts[i] = string.format(
            "|cff%02x%02x%02x%s|r",
            math.floor((fromR + (toR - fromR) * t) * 255 + 0.5),
            math.floor((fromG + (toG - fromG) * t) * 255 + 0.5),
            math.floor((fromB + (toB - fromB) * t) * 255 + 0.5),
            text:sub(i, i)
        )
    end
    return table.concat(parts)
end

local addonNameGradient

function Theme.GetAddonName()
    if not addonNameGradient then
        local name = addon.L and addon.L["ADDON_NAME"] or "Disenchantum"
        addonNameGradient = Theme.GradientText(name)
    end
    return addonNameGradient
end

local function wrapColor(text, r, g, b)
    if not text or text == "" then
        return ""
    end
    return string.format(
        "|cff%02x%02x%02x%s|r",
        math.floor(r * 255 + 0.5),
        math.floor(g * 255 + 0.5),
        math.floor(b * 255 + 0.5),
        text
    )
end

local openAddonLabel

function Theme.GetOpenAddonLabel()
    if not openAddonLabel then
        local open = addon.L and addon.L["BUTTON_OPEN_DISENCHANTER"] or "Open Disenchantum"
        local name = addon.L and addon.L["ADDON_NAME"] or "Disenchantum"
        local goldR, goldG, goldB = NORMAL_FONT_COLOR:GetRGB()
        local startPos, endPos = string.find(open, name, 1, true)
        if startPos then
            openAddonLabel = wrapColor(string.sub(open, 1, startPos - 1), goldR, goldG, goldB)
                .. Theme.GetAddonName()
                .. wrapColor(string.sub(open, endPos + 1), goldR, goldG, goldB)
        else
            openAddonLabel = Theme.GradientText(open)
        end
    end
    return openAddonLabel
end

function Theme.ApplySurface(frame, background, border)
    frame:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Buttons\\WHITE8X8",
        tile = true,
        tileSize = 8,
        edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 },
    })
    frame:SetBackdropColor(Theme.UnpackColor(background or Theme.colors.card))
    frame:SetBackdropBorderColor(Theme.UnpackColor(border or Theme.colors.border))
end

function Theme.CreatePanel(parent, background, border)
    local panel = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    Theme.ApplySurface(panel, background, border)
    return panel
end

function Theme.SetFontColor(fontString, color)
    fontString:SetTextColor(Theme.UnpackColor(color))
end

function Theme.CreateText(parent, text, variant)
    local fontObject = "GameFontHighlight"
    if variant == "heading" then
        fontObject = "GameFontNormalLarge"
    elseif variant == "label" then
        fontObject = "GameFontHighlightSmall"
    elseif variant == "muted" then
        fontObject = "GameFontDisable"
    end

    local label = parent:CreateFontString(nil, "ARTWORK", fontObject)
    label:SetJustifyH("LEFT")
    label:SetJustifyV("MIDDLE")
    label:SetText(text or "")

    if variant == "heading" then
        Theme.SetFontColor(label, Theme.colors.accent)
    elseif variant == "label" or variant == "muted" then
        Theme.SetFontColor(label, Theme.colors.textMuted)
    else
        Theme.SetFontColor(label, Theme.colors.text)
    end

    return label
end

function Theme.UpdateButtonColors(button)
    local colors = Theme.colors
    local variant = button.variant or "secondary"
    local palette = {
        primary = {
            normal = { bg = colors.accentDim, border = colors.accent, text = colors.text },
            hover = { bg = colors.accentSoft, border = colors.accent, text = colors.text },
            active = { bg = colors.accentSoft, border = colors.accent, text = colors.text },
            disabled = { bg = colors.disabledButton, border = colors.disabledButtonBorder, text = colors.disabledButtonText },
        },
        secondary = {
            normal = { bg = colors.cardInset, border = colors.borderSoft, text = colors.text },
            hover = { bg = colors.cardSoft, border = colors.accent, text = colors.text },
            active = { bg = colors.cardSoft, border = colors.accent, text = colors.text },
            disabled = { bg = colors.cardInset, border = colors.borderMuted, text = colors.textDim },
        },
        danger = {
            normal = { bg = { 0.22, 0.08, 0.08, 0.95 }, border = { 0.42, 0.14, 0.14, 0.95 }, text = colors.text },
            hover = { bg = { 0.32, 0.1, 0.1, 0.95 }, border = colors.danger, text = colors.text },
            active = { bg = { 0.32, 0.1, 0.1, 0.95 }, border = colors.danger, text = colors.text },
            disabled = { bg = colors.cardInset, border = colors.borderMuted, text = colors.textDim },
        },
        subtle = {
            normal = { bg = colors.card, border = colors.borderMuted, text = colors.textMuted },
            hover = { bg = colors.cardSoft, border = colors.borderSoft, text = colors.text },
            active = { bg = colors.cardSoft, border = colors.accent, text = colors.text },
            disabled = { bg = colors.cardInset, border = colors.borderMuted, text = colors.textDim },
        },
    }

    local state = palette[variant] or palette.secondary
    local style
    if button.visualEnabled == false or (button.IsEnabled and not button:IsEnabled()) then
        style = state.disabled
    elseif button.isSelected then
        style = state.active
    elseif button.isHovered or button.holdHover then
        style = state.hover
    else
        style = state.normal
    end

    Theme.ApplySurface(button, style.bg, style.border)
    if button.Label then
        Theme.SetFontColor(button.Label, button.labelColor or style.text)
    end
    if button.Title then
        Theme.SetFontColor(button.Title, Theme.colors.text)
    end
    if button.Meta then
        Theme.SetFontColor(button.Meta, button.isSelected and Theme.colors.textMuted or Theme.colors.textDim)
    end
end

function Theme.CreateButton(parent, width, height, text, variant, frameName, extraTemplates)
    local templates = extraTemplates and (extraTemplates .. ", BackdropTemplate") or "BackdropTemplate"
    local button = CreateFrame("Button", frameName, parent, templates)
    button:SetSize(width, height)
    button.variant = variant or "secondary"
    button.isSelected = false
    button.isHovered = false
    button.visualEnabled = true

    button.Label = Theme.CreateText(button, text or "", "body")
    button.Label:SetPoint("CENTER")
    button.Label:SetJustifyH("CENTER")

    button:SetScript("OnEnter", function(self)
        self.isHovered = true
        Theme.UpdateButtonColors(self)
    end)
    button:SetScript("OnLeave", function(self)
        self.isHovered = false
        Theme.UpdateButtonColors(self)
    end)
    local function placeLabel(self, extraY)
        if self.skipPlaceLabel or not self.Label then
            return
        end
        self.Label:ClearAllPoints()
        self.Label:SetPoint("CENTER", self.labelOffsetX or 0, (self.labelOffsetY or 0) + extraY)
    end

    button:SetScript("OnMouseDown", function(self)
        -- Disabled buttons still receive OnMouseDown; skip the press nudge.
        if self.visualEnabled == false or (self.IsEnabled and not self:IsEnabled()) then
            return
        end
        placeLabel(self, -1)
    end)
    button:SetScript("OnMouseUp", function(self)
        placeLabel(self, 0)
    end)

    function button:SetText(value)
        self.Label:SetText(value or "")
    end

    function button:SetSelected(selected)
        self.isSelected = selected == true
        Theme.UpdateButtonColors(self)
    end

    function button:SetVisualEnabled(enabled)
        enabled = enabled == true
        self.visualEnabled = enabled
        if not InCombatLockdown() then
            self:SetEnabled(enabled)
        end
        self:SetAlpha(1)
        Theme.UpdateButtonColors(self)
    end

    Theme.UpdateButtonColors(button)
    return button
end

function Theme.CreateCheckbox(parent, width, text)
    local checkbox = CreateFrame("Button", nil, parent, "BackdropTemplate")
    checkbox:SetSize(width or 120, 24)
    checkbox.value = false
    checkbox.isHovered = false

    checkbox.box = Theme.CreatePanel(checkbox, Theme.colors.input, Theme.colors.borderSoft)
    checkbox.box:SetSize(16, 16)
    checkbox.box:SetPoint("LEFT", checkbox, "LEFT", 0, 0)

    checkbox.indicator = checkbox.box:CreateTexture(nil, "ARTWORK")
    checkbox.indicator:SetColorTexture(Theme.UnpackColor(Theme.colors.accent))
    checkbox.indicator:SetPoint("TOPLEFT", checkbox.box, "TOPLEFT", 3, -3)
    checkbox.indicator:SetPoint("BOTTOMRIGHT", checkbox.box, "BOTTOMRIGHT", -3, 3)
    checkbox.indicator:Hide()

    checkbox.label = Theme.CreateText(checkbox, text or "", "body")
    checkbox.label:SetPoint("LEFT", checkbox.box, "RIGHT", 8, 0)
    checkbox.label:SetJustifyH("LEFT")

    checkbox.count = Theme.CreateText(checkbox, "", "label")
    checkbox.count:SetPoint("RIGHT", checkbox, "RIGHT", 0, 0)
    checkbox.count:SetWidth(1)
    checkbox.count:SetJustifyH("RIGHT")
    checkbox.label:SetPoint("RIGHT", checkbox.count, "LEFT", -8, 0)
    checkbox.visualEnabled = true

    function checkbox:RefreshVisual()
        local borderColor = Theme.colors.borderSoft
        if self.value or self.isHovered then
            borderColor = Theme.colors.accent
        end

        Theme.ApplySurface(self.box, Theme.colors.input, borderColor)
        self.indicator:SetShown(self.value)
        -- Enabled labels stay light whether checked or not; dim only when disabled.
        local labelColor = Theme.colors.text
        if self.visualEnabled == false then
            labelColor = Theme.colors.textDim
        end
        Theme.SetFontColor(self.label, labelColor)
        Theme.SetFontColor(self.count, Theme.colors.textMuted)
    end

    function checkbox:SetCheckedState(value)
        self.value = value == true
        self:RefreshVisual()
    end

    function checkbox:GetCheckedState()
        return self.value == true
    end

    function checkbox:SetCount(value)
        if value == nil or value == "" then
            self.count:SetText("")
            self.count:SetWidth(1)
            return
        end
        self.count:SetWidth(36)
        self.count:SetText(tostring(value))
    end

    function checkbox:SetVisualEnabled(enabled)
        self.visualEnabled = enabled ~= false
        if enabled == false then
            self:Disable()
            self:SetAlpha(0.5)
        else
            self:Enable()
            self:SetAlpha(1)
        end
        self:RefreshVisual()
    end

    checkbox:SetScript("OnEnter", function(self)
        self.isHovered = true
        self:RefreshVisual()
    end)
    checkbox:SetScript("OnLeave", function(self)
        self.isHovered = false
        self:RefreshVisual()
    end)

    checkbox:RefreshVisual()
    return checkbox
end

function Theme.CreateSearchBox(parent, width, height, placeholderText)
    height = height or 32
    local wrap = Theme.CreatePanel(parent, Theme.colors.input, Theme.colors.borderSoft)
    wrap:SetSize(width or 200, height)
    wrap:EnableMouse(true)

    local editBox = CreateFrame("EditBox", nil, wrap)
    editBox:SetAutoFocus(false)
    editBox:SetFontObject(GameFontHighlight)
    editBox:SetTextColor(Theme.UnpackColor(Theme.colors.text))
    editBox:SetTextInsets(0, 0, 0, 0)
    editBox:SetMaxLetters(80)
    editBox:SetPoint("TOPLEFT", wrap, "TOPLEFT", 12, 0)
    editBox:SetPoint("BOTTOMRIGHT", wrap, "BOTTOMRIGHT", -36, 0)

    local placeholder = Theme.CreateText(wrap, placeholderText or SEARCH or "Search", "label")
    placeholder:SetPoint("LEFT", wrap, "LEFT", 12, 0)
    placeholder:SetPoint("RIGHT", wrap, "RIGHT", -36, 0)
    placeholder:SetWordWrap(false)
    if placeholder.SetMaxLines then
        placeholder:SetMaxLines(1)
    end

    local clear = Theme.CreateButton(wrap, 28, 28, "X", "secondary")
    clear:SetPoint("RIGHT", wrap, "RIGHT", -2, 0)
    clear.labelOffsetX = 1
    clear.labelOffsetY = 1
    clear.Label:ClearAllPoints()
    clear.Label:SetPoint("CENTER", 1, 1)
    clear:SetHitRectInsets(-2, -2, -2, -2)
    clear:Hide()

    local function refreshChrome()
        local focused = editBox:HasFocus()
        local text = editBox:GetText() or ""
        local hasText = text ~= ""
        local border = focused and Theme.colors.accent or Theme.colors.borderSoft
        Theme.ApplySurface(wrap, Theme.colors.input, border)
        placeholder:SetShown(not hasText and not focused)
        clear:SetShown(hasText)
    end

    wrap.EditBox = editBox

    function wrap:GetText()
        return self.EditBox:GetText() or ""
    end

    function wrap:SetText(value)
        self.EditBox:SetText(value or "")
        refreshChrome()
    end

    function wrap:SetOnTextChanged(callback)
        self.onTextChanged = callback
    end

    function wrap:SetOnFocusGained(callback)
        self.onFocusGained = callback
    end

    wrap:SetScript("OnMouseDown", function()
        editBox:SetFocus()
    end)

    editBox:SetScript("OnEditFocusGained", function()
        refreshChrome()
        if wrap.onFocusGained then
            wrap.onFocusGained()
        end
    end)
    editBox:SetScript("OnEditFocusLost", refreshChrome)
    editBox:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
    end)
    editBox:SetScript("OnEnterPressed", function(self)
        self:ClearFocus()
    end)
    editBox:SetScript("OnTextChanged", function()
        refreshChrome()
        if wrap.onTextChanged then
            wrap.onTextChanged(wrap:GetText())
        end
    end)

    clear:SetScript("OnClick", function()
        editBox:SetText("")
        editBox:ClearFocus()
    end)

    refreshChrome()
    return wrap
end

function Theme.CreateItemIcon(parent, size)
    size = size or 40
    local wrap = Theme.CreatePanel(parent, { 0.02, 0.02, 0.02, 1 }, Theme.colors.border)
    wrap:SetSize(size + 2, size + 2)

    local icon = wrap:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("TOPLEFT", wrap, "TOPLEFT", 1, -1)
    icon:SetPoint("BOTTOMRIGHT", wrap, "BOTTOMRIGHT", -1, 1)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    wrap.Texture = icon

    wrap.QualityOverlay = wrap:CreateTexture(nil, "OVERLAY")
    wrap.QualityOverlay:SetPoint("TOPLEFT", wrap, "TOPLEFT", -3, 2)
    wrap.QualityOverlay:SetDrawLayer("OVERLAY", 7)
    wrap.QualityOverlay:Hide()

    function wrap:SetIcon(fileID)
        self.Texture:SetTexture(fileID)
    end

    function wrap:SetQuality(quality)
        if quality and C_Item.GetItemQualityColor then
            local r, g, b = C_Item.GetItemQualityColor(quality)
            self:SetBackdropBorderColor(r, g, b, 1)
        else
            self:SetBackdropBorderColor(Theme.UnpackColor(Theme.colors.border))
        end
    end

    function wrap:SetCraftingQuality(atlas)
        if atlas then
            if TextureKitConstants and TextureKitConstants.UseAtlasSize then
                self.QualityOverlay:SetAtlas(atlas, TextureKitConstants.UseAtlasSize)
            else
                self.QualityOverlay:SetAtlas(atlas)
            end
            self.QualityOverlay:Show()
        else
            self.QualityOverlay:Hide()
        end
    end

    function wrap:SetUseGlow(shown)
        shown = shown == true
        if self.useGlowShown == shown then
            return
        end
        self.useGlowShown = shown
        local LCG = LibStub("LibCustomGlow-1.0", true)
        if not LCG then
            return
        end
        -- Glow on the chip, not this BackdropTemplate wrap: the quality
        -- edge paints above child frames of the wrap.
        local target = self:GetParent() or self
        if shown then
            LCG.PixelGlow_Start(target, nil, 6, 0.25, 6, 2, 0, 0, false, "use")
        else
            LCG.PixelGlow_Stop(target, "use")
        end
    end

    return wrap
end

function Theme.CreateCard(parent, width, height)
    local card = Theme.CreatePanel(parent, Theme.colors.card, Theme.colors.borderSoft)
    if width then
        card:SetWidth(width)
    end
    if height then
        card:SetHeight(height)
    end
    return card
end

function Theme.CreatePopover(parent, width, height)
    local panel = Theme.CreatePanel(parent, Theme.colors.popover, Theme.colors.borderSoft)
    if width then
        panel:SetWidth(width)
    end
    if height then
        panel:SetHeight(height)
    end
    return panel
end

-- Short ease-out fade for overlays. SetToFinalAlpha(true) keeps alpha at 1
-- after finish instead of reverting to 0.
function Theme.PlayFadeIn(frame, duration)
    if not frame then
        return
    end
    duration = duration or 0.12
    if frame.fadeIn then
        frame.fadeIn:Stop()
    else
        local group = frame:CreateAnimationGroup()
        group:SetToFinalAlpha(true)
        local alpha = group:CreateAnimation("Alpha")
        alpha:SetFromAlpha(0)
        alpha:SetToAlpha(1)
        alpha:SetDuration(duration)
        alpha:SetSmoothing("OUT")
        group:SetScript("OnFinished", function()
            frame:SetAlpha(1)
        end)
        group:SetScript("OnStop", function()
            frame:SetAlpha(1)
        end)
        frame.fadeIn = group
    end
    frame:SetAlpha(0)
    frame.fadeIn:Play()
end

function Theme.SetCardTone(card, tone)
    local border = Theme.colors.borderSoft
    if tone == "accent" then
        border = Theme.colors.accent
    elseif tone == "success" then
        border = Theme.colors.success
    elseif tone == "warning" then
        border = Theme.colors.warning
    elseif tone == "danger" then
        border = Theme.colors.danger
    elseif tone == "muted" then
        border = Theme.colors.borderMuted
    end

    Theme.ApplySurface(card, Theme.colors.card, border)
end

function Theme.CreateStyledScrollArea(parent, contentWidth)
    local scrollFrame = CreateFrame("ScrollFrame", nil, parent)
    scrollFrame:EnableMouseWheel(true)

    local content = CreateFrame("Frame", nil, scrollFrame)
    content:SetSize(contentWidth, 1)
    scrollFrame:SetScrollChild(content)

    local scrollBar = CreateFrame("Frame", nil, parent)
    scrollBar:SetWidth(10)
    scrollBar:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -10, -8)
    scrollBar:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -10, 8)
    scrollBar:EnableMouse(true)
    scrollBar:Hide()

    local track = scrollBar:CreateTexture(nil, "BACKGROUND")
    track:SetColorTexture(Theme.UnpackColor(Theme.colors.scrollTrack))
    track:SetPoint("TOP", scrollBar, "TOP", 0, 0)
    track:SetPoint("BOTTOM", scrollBar, "BOTTOM", 0, 0)
    track:SetWidth(3)

    local thumb = CreateFrame("Button", nil, scrollBar, "BackdropTemplate")
    Theme.ApplySurface(thumb, Theme.colors.accentDim, Theme.colors.accent)
    thumb:SetWidth(8)
    thumb:SetPoint("TOP", scrollBar, "TOP", 0, 0)
    thumb:RegisterForClicks("LeftButtonDown", "LeftButtonUp")
    scrollBar.thumb = thumb

    local function getScrollMetrics()
        local visibleHeight = scrollFrame:GetHeight() or 0
        local contentHeight = content:GetHeight() or 0
        local range = math.max(0, contentHeight - visibleHeight)
        local thumbHeight = 0
        if contentHeight > 0 and visibleHeight > 0 then
            thumbHeight = math.max(28, math.floor((visibleHeight / contentHeight) * visibleHeight))
            thumbHeight = math.min(visibleHeight, thumbHeight)
        end

        local travel = math.max(0, (scrollBar:GetHeight() or 0) - thumbHeight)
        return visibleHeight, contentHeight, range, thumbHeight, travel
    end

    local function positionThumb(scrollValue)
        local _, _, range, thumbHeight, travel = getScrollMetrics()
        thumb:SetHeight(thumbHeight)

        if range <= 0 or travel <= 0 then
            thumb:ClearAllPoints()
            thumb:SetPoint("TOP", scrollBar, "TOP", 0, 0)
            return
        end

        local offset = (scrollValue / range) * travel
        thumb:ClearAllPoints()
        thumb:SetPoint("TOP", scrollBar, "TOP", 0, -offset)
    end

    local function setScrollValue(scrollValue)
        local _, _, range = getScrollMetrics()
        if scrollValue < 0 then
            scrollValue = 0
        elseif scrollValue > range then
            scrollValue = range
        end

        scrollFrame:SetVerticalScroll(scrollValue)
        positionThumb(scrollValue)
    end

    local function scrollFromCursor()
        local _, _, range, thumbHeight, travel = getScrollMetrics()
        if range <= 0 or travel <= 0 then
            setScrollValue(0)
            return
        end

        local scale = scrollBar:GetEffectiveScale() or 1
        local cursorY = select(2, GetCursorPosition()) / scale
        local top = scrollBar:GetTop() or 0
        local offset = top - cursorY - (thumbHeight * 0.5)

        if offset < 0 then
            offset = 0
        elseif offset > travel then
            offset = travel
        end

        setScrollValue((offset / travel) * range)
    end

    local function updateScrollBar()
        setScrollValue(scrollFrame:GetVerticalScroll() or 0)

        local _, _, range = getScrollMetrics()
        if range <= 1 then
            scrollBar:Hide()
            return
        end

        scrollBar:Show()
    end

    scrollFrame:SetScript("OnMouseWheel", function(_, delta)
        if not scrollBar:IsShown() then
            return
        end

        local step = math.max(28, math.floor((scrollFrame:GetHeight() or 0) * 0.18))
        setScrollValue((scrollFrame:GetVerticalScroll() or 0) - (delta * step))
    end)

    thumb:SetScript("OnMouseDown", function(self)
        self.isDragging = true
        Theme.ApplySurface(self, Theme.colors.accentSoft, Theme.colors.accent)
        self:SetScript("OnUpdate", scrollFromCursor)
        scrollFromCursor()
    end)
    thumb:SetScript("OnMouseUp", function(self)
        self.isDragging = false
        self:SetScript("OnUpdate", nil)
        Theme.ApplySurface(self, Theme.colors.accentDim, Theme.colors.accent)
    end)
    thumb:SetScript("OnHide", function(self)
        self.isDragging = false
        self:SetScript("OnUpdate", nil)
    end)
    thumb:SetScript("OnEnter", function(self)
        Theme.ApplySurface(self, Theme.colors.accentSoft, Theme.colors.accent)
    end)
    thumb:SetScript("OnLeave", function(self)
        if self.isDragging then
            Theme.ApplySurface(self, Theme.colors.accentSoft, Theme.colors.accent)
        else
            Theme.ApplySurface(self, Theme.colors.accentDim, Theme.colors.accent)
        end
    end)

    scrollBar:SetScript("OnMouseDown", function()
        scrollFromCursor()
    end)

    scrollFrame:SetScript("OnShow", updateScrollBar)
    scrollFrame:SetScript("OnSizeChanged", updateScrollBar)
    content:SetScript("OnSizeChanged", updateScrollBar)
    scrollBar:SetScript("OnSizeChanged", updateScrollBar)

    scrollFrame.UpdateScrollBar = updateScrollBar
    scrollFrame.ScrollBar = scrollBar
    scrollFrame.ScrollChild = content

    return scrollFrame, content, scrollBar
end
