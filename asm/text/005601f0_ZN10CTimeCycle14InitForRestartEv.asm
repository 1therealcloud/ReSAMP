.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN10CTimeCycle18m_ExtraColourInterE:byte
public _ZN10CTimeCycle14InitForRestartEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle14InitForRestartEv:
mov dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], 0
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
