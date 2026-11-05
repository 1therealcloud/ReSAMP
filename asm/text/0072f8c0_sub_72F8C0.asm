.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72F870:near
public _sub_72F8C0
.text segment byte public use32 'CODE'
_sub_72F8C0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
add eax, esi
push eax
call near ptr _sub_72F870
mov ecx, eax
lea eax, [ecx + esi*1]
add esp, 4
dec esi
not esi
and eax, esi
mov dword ptr [eax - 4], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
