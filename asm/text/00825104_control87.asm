.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __abstract_cw:near
extern __hw_cw:near
public __control87
.text segment byte public use32 'CODE'
__control87:
push ebp
mov ebp, esp
push ecx
push ebx
wait
fnstcw word ptr [ebp - 4]
mov ebx, dword ptr [ebp - 4]
call near ptr __abstract_cw
mov ebx, eax
mov eax, dword ptr [ebp + 0Ch]
not eax
and ebx, eax
mov eax, dword ptr [ebp + 8]
and eax, dword ptr [ebp + 0Ch]
or ebx, eax
call near ptr __hw_cw
mov dword ptr [ebp + 0Ch], eax
fldcw word ptr [ebp + 0Ch]
mov eax, ebx
pop ebx
leave
ret
.text ends
end
