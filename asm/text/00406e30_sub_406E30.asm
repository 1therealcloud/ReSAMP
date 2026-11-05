.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _sub_406E30
.text segment byte public use32 'CODE'
_sub_406E30:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov dword ptr [esi + 4], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
