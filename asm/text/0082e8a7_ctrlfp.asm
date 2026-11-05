.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __ctrlfp
.text segment byte public use32 'CODE'
__ctrlfp:
push ebp
mov ebp, esp
push ecx
wait
fnstcw word ptr [ebp - 4]
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
and ecx, dword ptr [ebp + 0Ch]
not eax
and eax, dword ptr [ebp - 4]
or eax, ecx
mov dword ptr [ebp + 0Ch], eax
fldcw word ptr [ebp + 0Ch]
movsx eax, word ptr [ebp - 4]
leave
ret
.text ends
end
