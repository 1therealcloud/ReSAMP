.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79de8b
public loc_79deaf
public loc_79dec1
public loc_79decd
public loc_79ded4
public loc_79dee1
public loc_79dee7
public loc_79deec
public loc_79deee
.text segment byte public use32 'CODE'
sub_79de8b:
mov eax, dword ptr [esp + 4]
xor edx, edx
cmp dword ptr [eax], edx
push esi
jne short loc_79deaf
cmp dword ptr [eax + 4], 1
jne short loc_79deaf
cmp dword ptr [eax + 8], 2
jne short loc_79deaf
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, -1
je short loc_79dee7
cmp ecx, 3
je short loc_79dee7
loc_79deaf:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 0FFFFh
cmp ecx, 0104h
jne short loc_79deec
loc_79dec1:
cmp dword ptr [eax + edx*4], -1
jne short loc_79decd
inc edx
cmp edx, 4
jb short loc_79dec1
loc_79decd:
cmp edx, 4
mov esi, edx
jae short loc_79dee7
loc_79ded4:
mov ecx, dword ptr [eax + esi*4]
cmp ecx, -1
je short loc_79dee1
cmp dword ptr [eax + edx*4], ecx
ja short loc_79deec
loc_79dee1:
inc esi
cmp esi, 4
jb short loc_79ded4
loc_79dee7:
xor eax, eax
inc eax
jmp short loc_79deee
loc_79deec:
xor eax, eax
loc_79deee:
pop esi
ret 8
.text ends
end
