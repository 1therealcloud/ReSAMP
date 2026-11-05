.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle13m_ExtraColourE:byte
extern _ZN10CTimeCycle16m_bExtraColourOnE:byte
extern _ZN10CTimeCycle18m_ExtraColourInterE:byte
extern _ZN10CTimeCycle24m_ExtraColourWeatherTypeE:byte
public _ZN10CTimeCycle16StartExtraColourEib
public loc_55fed3
public loc_55ff10
.text segment byte public use32 'CODE'
_ZN10CTimeCycle16StartExtraColourEib:
mov eax, dword ptr [esp + 4]
mov ecx, eax
and ecx, 080000007h
jns short loc_55fed3
dec ecx
or ecx, 0FFFFFFF8h
inc ecx
loc_55fed3:
cdq
and edx, 7
add eax, edx
sar eax, 3
add eax, 015h
mov dword ptr ds:[_ZN10CTimeCycle24m_ExtraColourWeatherTypeE], eax
mov al, byte ptr [esp + 8]
test al, al
mov dword ptr ds:[_ZN10CTimeCycle13m_ExtraColourE], ecx
mov dword ptr ds:[_ZN10CTimeCycle16m_bExtraColourOnE], 1
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], 0
jne short loc_55ff10
mov dword ptr ds:[_ZN10CTimeCycle18m_ExtraColourInterE], 03F800000h
loc_55ff10:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
