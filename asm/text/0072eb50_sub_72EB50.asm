.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72EB50
.text segment byte public use32 'CODE'
_sub_72EB50:
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, ecx
push edi
mov edi, dword ptr [esp + 0Ch]
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
pop edi
pop esi
ret
db 090h
.text ends
end
