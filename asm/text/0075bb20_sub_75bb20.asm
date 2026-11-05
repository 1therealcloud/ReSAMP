.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_75bb20
public loc_75bb2d
public loc_75bb48
.text segment byte public use32 'CODE'
sub_75bb20:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
cmp dword ptr [esi], 0
jbe short loc_75bb48
push edi
loc_75bb2d:
mov ecx, dword ptr [esi + 8]
xor edx, edx
mov ecx, dword ptr [ecx + eax*4]
mov edi, dword ptr [ecx + 01Ch]
test edi, edi
sete dl
mov dword ptr [ecx + 01Ch], edx
mov ecx, dword ptr [esi]
inc eax
cmp eax, ecx
jb short loc_75bb2d
pop edi
loc_75bb48:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
