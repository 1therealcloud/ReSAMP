.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_tagDescE:byte
public _ZN11CTagManager9GetTagPosEi
public loc_49ceb6
.text segment byte public use32 'CODE'
_ZN11CTagManager9GetTagPosEi:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*8 + _ZN11CTagManager10ms_tagDescE]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_49ceb6
lea eax, [ecx + 030h]
ret
loc_49ceb6:
add eax, 4
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
