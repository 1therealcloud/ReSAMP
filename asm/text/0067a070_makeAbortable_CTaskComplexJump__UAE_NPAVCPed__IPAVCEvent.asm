.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?makeAbortable@CTaskComplexJump@@UAE_NPAVCPed@@IPAVCEvent@@@Z
public loc_67a0a6
public loc_67a0c4
public loc_67a0d0
public loc_67a0ed
.text segment byte public use32 'CODE'
?makeAbortable@CTaskComplexJump@@UAE_NPAVCPed@@IPAVCEvent@@@Z:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 1
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, ecx
jne short loc_67a0d0
test esi, esi
je short loc_67a0d0
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_67a0c4
cmp dword ptr [esi + 01Ch], 036h
jne short loc_67a0d0
mov al, byte ptr [esi + 040h]
test al, al
je short loc_67a0d0
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_67a0d0
loc_67a0a6:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 046Ch]
pop edi
and ecx, 0FFFFF9FFh
pop esi
mov dword ptr [eax + 046Ch], ecx
mov al, 1
pop ebx
ret 0Ch
loc_67a0c4:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 0Ah
je short loc_67a0a6
loc_67a0d0:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 014h]
push ebx
push esi
call dword ptr [eax + 018h]
cmp al, 1
jne short loc_67a0ed
and dword ptr [esi + 046Ch], 0FFFFF9FFh
loc_67a0ed:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
