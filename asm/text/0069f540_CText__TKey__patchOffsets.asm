.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CText__TKey__patchOffsets
public loc_69f551
public loc_69f55f
.text segment byte public use32 'CODE'
_CText__TKey__patchOffsets:
mov eax, dword ptr [ecx]
push esi
mov esi, dword ptr [ecx + 4]
xor edx, edx
test esi, esi
jbe short loc_69f55f
mov esi, dword ptr [esp + 8]
push edi
loc_69f551:
add dword ptr [eax], esi
mov edi, dword ptr [ecx + 4]
inc edx
add eax, 8
cmp edx, edi
jb short loc_69f551
pop edi
loc_69f55f:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
