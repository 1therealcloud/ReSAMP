.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __store_str
public loc_82f065
public loc_82f079
public loc_82f07a
.text segment byte public use32 'CODE'
__store_str:
cmp dword ptr [eax], 0
push esi
mov esi, edx
je short loc_82f07a
push edi
loc_82f065:
mov dl, byte ptr [esi]
test dl, dl
je short loc_82f079
mov edi, dword ptr [ecx]
mov byte ptr [edi], dl
inc dword ptr [ecx]
inc esi
dec dword ptr [eax]
cmp dword ptr [eax], 0
jne short loc_82f065
loc_82f079:
pop edi
loc_82f07a:
pop esi
ret
.text ends
end
