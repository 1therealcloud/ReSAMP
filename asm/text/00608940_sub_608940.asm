.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPedStats13ms_apPedStatsE:byte
public _sub_608940
public loc_608950
public loc_60895f
.text segment byte public use32 'CODE'
_sub_608940:
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov edx, dword ptr [esp + 4]
xor eax, eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_608950:
cmp edx, ecx
je short loc_60895f
inc eax
add ecx, 034h
cmp eax, 02Bh
jl short loc_608950
xor eax, eax
loc_60895f:
ret
.text ends
end
