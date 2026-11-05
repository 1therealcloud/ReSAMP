.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _printf:near
extern aTooManyObjects:byte
public _ZN10CDirectory7AddItemERKNS_13DirectoryInfoE
public loc_53233c
.text segment byte public use32 'CODE'
_ZN10CDirectory7AddItemERKNS_13DirectoryInfoE:
mov eax, ecx
mov ecx, dword ptr [eax + 4]
push edi
mov edi, dword ptr [eax + 8]
cmp edi, ecx
jge short loc_53233c
mov edx, dword ptr [eax]
shl edi, 5
push esi
mov esi, dword ptr [esp + 0Ch]
add edi, edx
mov ecx, 8
rep movsd
mov ecx, dword ptr [eax + 8]
inc ecx
pop esi
mov dword ptr [eax + 8], ecx
pop edi
ret 4
loc_53233c:
push offset aTooManyObjects
call near ptr _printf
add esp, 4
pop edi
ret 4
db 090h,090h,090h
.text ends
end
