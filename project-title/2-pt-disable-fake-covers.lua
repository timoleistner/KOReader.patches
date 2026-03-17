--[[
    This user patch is for use with the Project: Title plugin.
    It requires v3.7 or higher.

    This patch disables fake covers from stack-view of folders with less than
    4 book covers. Only the covers which are available in this folder are shown.
    Solves: https://github.com/joshuacant/ProjectTitle/issues/115

    Author: Timo Leistner
    License: GNU AGPL v3
--]]

local userpatch = require("userpatch")

local function patchCoverBrowser(plugin)
    local ptutil = require("ptutil")
    local Blitbuffer = require("ffi/blitbuffer")
    local CenterContainer = require("ui/widget/container/centercontainer")
    local FrameContainer = require("ui/widget/container/framecontainer")
    local Geom = require("ui/geometry")
    local HorizontalSpan = require("ui/widget/horizontalspan")
    local Size = require("ui/size")

    local orig_create_blank_cover = ptutil.create_blank_cover

    ptutil.create_blank_cover = function(width, height, background_idx)
        local max_img_w = width - (Size.border.thin * 2)
        local max_img_h = height - (Size.border.thin * 2)
        return FrameContainer:new {
            width = width,
            height = height,
            radius = Size.radius.default,
            margin = 0,
            padding = 0,
            bordersize = Size.border.thin,
            color = Blitbuffer.COLOR_WHITE,
            CenterContainer:new {
                dimen = Geom:new { w = max_img_w, h = max_img_h },
                HorizontalSpan:new { width = max_img_w, height = max_img_h },
            }
        }
    end

end

userpatch.registerPatchPluginFunc("coverbrowser", patchCoverBrowser)
