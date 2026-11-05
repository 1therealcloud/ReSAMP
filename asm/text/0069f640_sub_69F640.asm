.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _sub_69F640
public loc_69f658
.text segment byte public use32 'CODE'
_sub_69F640:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_69f658
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi], 0
loc_69f658:
mov dword ptr [esi + 4], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
