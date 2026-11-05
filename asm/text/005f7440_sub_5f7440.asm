.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f7440
public loc_5f7461
.text segment byte public use32 'CODE'
sub_5f7440:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0294h]
test ecx, ecx
je short loc_5f7461
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 0294h], ecx
pop esi
ret 4
loc_5f7461:
mov edx, dword ptr [esp + 8]
mov dword ptr [esi + 0294h], edx
pop esi
ret 4
db 090h
.text ends
end
