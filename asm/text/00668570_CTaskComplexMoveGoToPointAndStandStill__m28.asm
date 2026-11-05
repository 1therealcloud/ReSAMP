.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_668250:near
public CTaskComplexMoveGoToPointAndStandStill__m28
public loc_66859d
public loc_6685b9
public loc_6685c3
public loc_6685d4
.text segment byte public use32 'CODE'
CTaskComplexMoveGoToPointAndStandStill__m28:
push esi
mov esi, ecx
mov al, byte ptr [esi + 024h]
mov ecx, dword ptr [esi + 8]
test al, 4
mov eax, dword ptr [ecx]
push edi
je short loc_66859d
mov edi, dword ptr [esp + 0Ch]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_6685d4
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
pop edi
pop esi
ret 4
loc_66859d:
call dword ptr [eax + 010h]
cmp eax, 0384h
jne short loc_6685d4
mov eax, dword ptr [esi + 0Ch]
cmp eax, 6
mov ecx, dword ptr [esi + 8]
jne short loc_6685b9
push 04CBEBC20h
jmp short loc_6685c3
loc_6685b9:
cmp eax, 7
jne short loc_6685d4
push 041200000h
loc_6685c3:
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [esp + 010h]
push edx
push eax
push ecx
mov ecx, esi
call near ptr sub_668250
loc_6685d4:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
