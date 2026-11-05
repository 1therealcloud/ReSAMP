.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _sub_732D60
.text segment byte public use32 'CODE'
_sub_732D60:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 050h]
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 050h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
