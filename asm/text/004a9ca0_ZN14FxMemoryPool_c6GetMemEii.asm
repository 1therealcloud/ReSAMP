.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14FxMemoryPool_c6GetMemEii
public loc_4a9cba
.text segment byte public use32 'CODE'
_ZN14FxMemoryPool_c6GetMemEii:
push esi
mov esi, dword ptr [ecx + 8]
push edi
mov edi, dword ptr [esp + 010h]
xor edx, edx
mov eax, esi
div edi
test edx, edx
jle short loc_4a9cba
sub esi, edx
add esi, edi
mov dword ptr [ecx + 8], esi
loc_4a9cba:
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
mov esi, dword ptr [esp + 0Ch]
add eax, edx
add edx, esi
pop edi
mov dword ptr [ecx + 8], edx
pop esi
ret 8
db 090h
.text ends
end
