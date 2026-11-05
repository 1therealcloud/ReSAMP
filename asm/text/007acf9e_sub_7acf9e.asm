.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7acf9e
public loc_7acfbe
public loc_7acfc3
public loc_7acfca
public loc_7acfd0
.text segment byte public use32 'CODE'
sub_7acf9e:
mov eax, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 8]
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + 8]
cmp ecx, eax
jae short loc_7acfc3
loc_7acfbe:
xor eax, eax
inc eax
jmp short loc_7acfd0
loc_7acfc3:
jbe short loc_7acfca
or eax, 0FFFFFFFFh
jmp short loc_7acfd0
loc_7acfca:
cmp edx, esi
ja short loc_7acfbe
sbb eax, eax
loc_7acfd0:
pop esi
ret 0Ch
.text ends
end
