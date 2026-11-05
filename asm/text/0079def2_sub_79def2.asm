.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_79def2
public loc_79df13
public loc_79df25
public loc_79df31
public loc_79df38
public loc_79df45
public loc_79df4b
public loc_79df50
public loc_79df52
.text segment byte public use32 'CODE'
sub_79def2:
mov eax, dword ptr [esp + 4]
xor edx, edx
cmp dword ptr [eax], edx
push esi
jne short loc_79df13
cmp dword ptr [eax + 4], edx
jne short loc_79df13
cmp dword ptr [eax + 8], edx
jne short loc_79df13
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, -1
je short loc_79df4b
cmp ecx, edx
je short loc_79df4b
loc_79df13:
mov ecx, dword ptr [esp + 0Ch]
and ecx, 0FFFFh
cmp ecx, 0104h
jne short loc_79df50
loc_79df25:
cmp dword ptr [eax + edx*4], -1
jne short loc_79df31
inc edx
cmp edx, 4
jb short loc_79df25
loc_79df31:
cmp edx, 4
mov esi, edx
jae short loc_79df4b
loc_79df38:
mov ecx, dword ptr [eax + esi*4]
cmp ecx, -1
je short loc_79df45
cmp dword ptr [eax + edx*4], ecx
ja short loc_79df50
loc_79df45:
inc esi
cmp esi, 4
jb short loc_79df38
loc_79df4b:
xor eax, eax
inc eax
jmp short loc_79df52
loc_79df50:
xor eax, eax
loc_79df52:
pop esi
ret 8
.text ends
end
