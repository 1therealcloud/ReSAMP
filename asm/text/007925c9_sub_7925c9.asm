.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7925c9
public loc_7925e2
.text segment byte public use32 'CODE'
sub_7925c9:
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_7925e2
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 010h], edx
and dword ptr [eax + 0Ch], 0
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
loc_7925e2:
xor eax, eax
ret
.text ends
end
