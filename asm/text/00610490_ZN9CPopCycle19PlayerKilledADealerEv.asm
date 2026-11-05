.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
public _ZN9CPopCycle19PlayerKilledADealerEv
public loc_6104a6
.text segment byte public use32 'CODE'
_ZN9CPopCycle19PlayerKilledADealerEv:
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test ecx, ecx
je short loc_6104a6
mov al, byte ptr [ecx + 0Ah]
test al, al
jbe short loc_6104a6
dec al
mov byte ptr [ecx + 0Ah], al
loc_6104a6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
