.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ad2de
public loc_7ad2e9
public loc_7ad2f6
public loc_7ad304
public loc_7ad30a
public loc_7ad30c
public loc_7ad311
.text segment byte public use32 'CODE'
sub_7ad2de:
push ebp
mov ebp, esp
xor edx, edx
cmp dword ptr [ebp + 0Ch], edx
push esi
jbe short loc_7ad30a
loc_7ad2e9:
xor ecx, ecx
cmp dword ptr [ebp + 014h], ecx
jbe short loc_7ad304
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + edx*4]
loc_7ad2f6:
mov esi, dword ptr [ebp + 010h]
cmp eax, dword ptr [esi + ecx*4]
je short loc_7ad311
inc ecx
cmp ecx, dword ptr [ebp + 014h]
jb short loc_7ad2f6
loc_7ad304:
inc edx
cmp edx, dword ptr [ebp + 0Ch]
jb short loc_7ad2e9
loc_7ad30a:
xor eax, eax
loc_7ad30c:
pop esi
pop ebp
ret 010h
loc_7ad311:
xor eax, eax
inc eax
jmp short loc_7ad30c
.text ends
end
