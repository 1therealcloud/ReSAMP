.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _MD5Init
public loc_401045
.text segment byte public use32 'CODE'
_MD5Init:
push ebp
mov ebp, esp
push ebx
push esi
push edi
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 4], 0
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 8], 067452301h
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 0Ch], 0EFCDAB89h
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 010h], 098BADCFEh
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 014h], 010325476h
jmp short loc_401045
loc_401045:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
