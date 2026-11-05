.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK6CEvent17TakesPriorityOverERKS_:near
extern sub_4abca0:near
public _ZNK12CEventDamage17TakesPriorityOverERK6CEvent
public loc_4adb22
public loc_4adb29
public loc_4adb43
public loc_4adb5d
public loc_4adba8
public loc_4adbce
.text segment byte public use32 'CODE'
_ZNK12CEventDamage17TakesPriorityOverERK6CEvent:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi]
mov esi, ecx
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 042h
jne short loc_4adb29
mov al, byte ptr [esi + 040h]
test al, al
je short loc_4adb29
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_4adb29
loc_4adb22:
pop edi
mov al, 1
pop esi
ret 4
loc_4adb29:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 03Ah
jne short loc_4adb43
mov al, byte ptr [esi + 040h]
test al, al
je short loc_4adb43
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_4adb22
loc_4adb43:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 8
jne short loc_4adb5d
mov al, byte ptr [esi + 040h]
test al, al
je short loc_4adb5d
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_4adb22
loc_4adb5d:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_4adba8
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_4adba8
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4adba8
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_4adba8
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 028h]
cmp eax, dword ptr [esi + 014h]
jne short loc_4adb22
mov ecx, esi
call near ptr sub_4abca0
test al, al
jne short loc_4adb22
push edi
mov ecx, esi
call near ptr _ZNK6CEvent17TakesPriorityOverERKS_
pop edi
pop esi
ret 4
loc_4adba8:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_4adbce
mov edx, dword ptr [edi]
push ebx
mov ecx, edi
call dword ptr [edx + 028h]
mov ebx, eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
cmp eax, ebx
pop ebx
jne near ptr loc_4adb22
loc_4adbce:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 8]
mov edi, eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
xor ecx, ecx
cmp eax, edi
setge cl
pop edi
mov al, cl
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
