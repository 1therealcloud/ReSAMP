.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7858b1
public loc_7858d1
public loc_7858d6
public loc_7858dd
public loc_7858e5
.text segment byte public use32 'CODE'
sub_7858b1:
mov eax, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + 018h]
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 02Ch]
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + 02Ch]
cmp ecx, eax
jge short loc_7858d6
loc_7858d1:
or eax, 0FFFFFFFFh
jmp short loc_7858e5
loc_7858d6:
jle short loc_7858dd
xor eax, eax
inc eax
jmp short loc_7858e5
loc_7858dd:
cmp esi, edx
ja short loc_7858d1
sbb eax, eax
neg eax
loc_7858e5:
pop esi
ret 0Ch
.text ends
end
