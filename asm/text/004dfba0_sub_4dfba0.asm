.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4dfba0
public loc_4dfbb1
public loc_4dfbca
.text segment byte public use32 'CODE'
sub_4dfba0:
push esi
push edi
xor edi, edi
xor esi, esi
cmp word ptr [ecx + 0Ch], di
jle short loc_4dfbca
mov eax, dword ptr [ecx]
xor edx, edx
push ebx
loc_4dfbb1:
mov dword ptr [edx + eax*1], esi
mov eax, dword ptr [ecx]
add esi, dword ptr [edx + eax*1 + 4]
movsx ebx, word ptr [ecx + 0Ch]
inc edi
add edx, 012D4h
cmp edi, ebx
jl short loc_4dfbb1
pop ebx
loc_4dfbca:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
