.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public sub_5ec340
public loc_5ec353
.text segment byte public use32 'CODE'
sub_5ec340:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5ec353
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ec353:
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
