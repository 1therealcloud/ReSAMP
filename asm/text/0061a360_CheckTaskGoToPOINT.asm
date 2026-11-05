.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CheckTaskGoToPOINT
public loc_61a385
.text segment byte public use32 'CODE'
CheckTaskGoToPOINT:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0384h
je short loc_61a385
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 039Eh
je short loc_61a385
xor al, al
pop esi
ret
loc_61a385:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
