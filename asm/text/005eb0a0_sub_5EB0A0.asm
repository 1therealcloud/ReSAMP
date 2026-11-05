.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eab80:near
public _sub_5EB0A0
.text segment byte public use32 'CODE'
_sub_5EB0A0:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
push eax
push ecx
mov ecx, dword ptr [esp + 01Ch]
mov eax, esp
mov dword ptr [eax], ecx
push ecx
mov eax, esp
push ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax], edx
mov eax, esp
push esi
mov dword ptr [eax], ecx
call near ptr sub_5eab80
add esp, 014h
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
