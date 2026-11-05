.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_4F3F30
public loc_4f3f43
.text segment byte public use32 'CODE'
_sub_4F3F30:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_4f3f43
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f3f43:
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
