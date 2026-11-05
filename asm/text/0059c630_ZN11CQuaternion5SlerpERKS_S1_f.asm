.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CQuaternion5SlerpERKS_S1_fff:near
extern sub_4d00e0:near
public _ZN11CQuaternion5SlerpERKS_S1_f
.text segment byte public use32 'CODE'
_ZN11CQuaternion5SlerpERKS_S1_f:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [esp + 014h]
push eax
mov esi, ecx
lea ecx, [esp + 014h]
push ecx
push edi
push ebx
call near ptr sub_4d00e0
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
add esp, 010h
push edx
push eax
push ecx
push edi
push ebx
mov ecx, esi
call near ptr _ZN11CQuaternion5SlerpERKS_S1_fff
pop edi
pop esi
pop ebx
ret 0Ch
db 090h
.text ends
end
