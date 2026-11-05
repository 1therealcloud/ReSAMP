.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3e80:near
public _sub_4F4000
.text segment byte public use32 'CODE'
_sub_4F4000:
push esi
xor eax, eax
mov esi, ecx
push -1
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], 0Fh
push eax
mov byte ptr [esi + 4], al
mov eax, dword ptr [esp + 010h]
push eax
call near ptr sub_4f3e80
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
