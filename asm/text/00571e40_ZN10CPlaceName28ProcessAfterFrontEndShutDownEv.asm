.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud15m_pLastZoneNameE:byte
public _ZN10CPlaceName28ProcessAfterFrontEndShutDownEv
.text segment byte public use32 'CODE'
_ZN10CPlaceName28ProcessAfterFrontEndShutDownEv:
xor eax, eax
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], eax
mov dword ptr ds:[_ZN4CHud15m_pLastZoneNameE], eax
mov word ptr [ecx + 4], 0FAh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
