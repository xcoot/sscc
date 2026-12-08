package com.xcoot.sscc.video;

import com.xcoot.sscc.control.PositionMapper;

public interface VirtualDisplayListener {
    void onNewVirtualDisplay(int displayId, PositionMapper positionMapper);
}
