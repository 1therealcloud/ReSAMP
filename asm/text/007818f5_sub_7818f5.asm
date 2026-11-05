.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7818f5
.text segment byte public use32 'CODE'
sub_7818f5:
push ecx
push ebx
push esi
push edi
xor eax, eax
pushad
mov eax, 1
cpuid
test edx, 0800000h
popad
setne al
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esp + 0Ch]
pop edi
pop esi
pop ebx
pop ecx
ret
.text ends
end
