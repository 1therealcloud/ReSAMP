.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN10CTimeCycle18m_ExtraColourInterE:byte
public _ZN10CTimeCycle15StopExtraColourEb
public loc_55ff3c
.text segment byte public use32 'CODE'
_ZN10CTimeCycle15StopExtraColourEb:
mov al, byte ptr [esp + 4]
test al, al
mov dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], 0
jne short loc_55ff3c
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], 0
loc_55ff3c:
ret
db 090h,090h,090h
.text ends
end
