.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIncompleteDyna:byte
extern aOversubscribed:byte
extern sub_7eaab0:near
public sub_7eaa00
public loc_7eaa2c
public loc_7eaa79
public loc_7eaa84
public loc_7eaa90
.text segment byte public use32 'CODE'
sub_7eaa00:
push ecx
push ebx
push edi
mov edi, dword ptr [esp + 020h]
push 4
push 013h
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [edi + 028h]
push eax
call dword ptr [edi + 020h]
mov ebx, eax
add esp, 0Ch
test ebx, ebx
jne short loc_7eaa2c
pop edi
mov eax, 0FFFFFFFCh
pop ebx
pop ecx
ret
loc_7eaa2c:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
lea ecx, [esp + 010h]
push ebx
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push ebp
push eax
push 0
push 0
push 013h
push 013h
push ecx
call near ptr sub_7eaab0
mov esi, eax
add esp, 028h
cmp esi, -3
jne short loc_7eaa79
mov edx, dword ptr [edi + 028h]
push ebx
push edx
mov dword ptr [edi + 018h], offset aOversubscribed
call dword ptr [edi + 024h]
add esp, 8
mov eax, esi
pop esi
pop ebp
pop edi
pop ebx
pop ecx
ret
loc_7eaa79:
cmp esi, -5
je short loc_7eaa84
cmp dword ptr [ebp], 0
jne short loc_7eaa90
loc_7eaa84:
mov dword ptr [edi + 018h], offset aIncompleteDyna
mov esi, 0FFFFFFFDh
loc_7eaa90:
mov edx, dword ptr [edi + 028h]
push ebx
push edx
call dword ptr [edi + 024h]
add esp, 8
mov eax, esi
pop esi
pop ebp
pop edi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
