.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _free:near
public _sub_72EC60
.text segment byte public use32 'CODE'
_sub_72EC60:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push eax
call near ptr _free
add esp, 4
mov dword ptr [esi], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
