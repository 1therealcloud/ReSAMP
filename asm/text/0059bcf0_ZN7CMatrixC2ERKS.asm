.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrixC2ERKS_
.text segment byte public use32 'CODE'
_ZN7CMatrixC2ERKS_:
mov eax, ecx
push esi
mov esi, dword ptr [esp + 8]
xor ecx, ecx
push edi
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 044h], ecx
mov ecx, 010h
mov edi, eax
rep movsd
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
