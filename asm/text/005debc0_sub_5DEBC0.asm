.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPedStats13ms_apPedStatsE:byte
public _sub_5DEBC0
.text segment byte public use32 'CODE'
_sub_5DEBC0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
imul eax, eax, 034h
add eax, edx
mov dword ptr [ecx + 059Ch], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
