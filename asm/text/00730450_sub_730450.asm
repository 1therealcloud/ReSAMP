.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_730450
public loc_73046a
.text segment byte public use32 'CODE'
_sub_730450:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_73046a
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 8], 0
loc_73046a:
mov dword ptr [esi + 4], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
