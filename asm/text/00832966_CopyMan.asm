.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __CopyMan
public loc_832974
.text segment byte public use32 'CODE'
__CopyMan:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push 3
pop edx
sub ecx, eax
push esi
loc_832974:
mov esi, dword ptr [eax]
mov dword ptr [ecx + eax*1], esi
add eax, 4
dec edx
jne short loc_832974
pop esi
ret
.text ends
end
