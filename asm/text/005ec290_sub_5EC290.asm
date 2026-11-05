.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eab80:near
public _sub_5EC290
.text segment byte public use32 'CODE'
_sub_5EC290:
mov edx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 010h]
push edx
mov esi, ecx
mov eax, dword ptr [esi + 8]
lea ecx, [edi + 014h]
push ecx
mov edx, esp
push ecx
mov dword ptr [edx], edi
mov edx, esp
mov dword ptr [edx], eax
push ecx
mov eax, esp
mov dword ptr [eax], ecx
lea eax, [esp + 020h]
push eax
call near ptr sub_5eab80
add dword ptr [esi + 8], -014h
mov eax, dword ptr [esp + 020h]
add esp, 014h
mov dword ptr [eax], edi
pop edi
pop esi
ret 8
db 090h,090h
.text ends
end
