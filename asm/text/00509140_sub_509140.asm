.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_509140
public loc_50915f
.text segment byte public use32 'CODE'
_sub_509140:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_50915f
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
loc_50915f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
