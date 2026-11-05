.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_562f60:near
public _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed
public loc_562fc2
.text segment byte public use32 'CODE'
_ZNK7CWanted17CanCopJoinPursuitEP7CCopPed:
mov al, byte ptr [ecx + 01Eh]
sub esp, 030h
test al, 7
je short loc_562fc2
xor al, al
add esp, 030h
ret 4
loc_562fc2:
mov eax, dword ptr [ecx + 01F4h]
mov edx, dword ptr [ecx + 01F8h]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [ecx + 01FCh]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [ecx + 0200h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 0204h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 0208h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ecx + 020Ch]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [ecx + 0210h]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ecx + 0214h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [ecx + 0218h]
mov dword ptr [esp + 028h], eax
mov al, byte ptr [ecx + 018h]
mov cl, byte ptr [ecx + 019h]
mov dword ptr [esp + 02Ch], edx
lea edx, [esp + 3]
push edx
mov edx, dword ptr [esp + 038h]
mov byte ptr [esp + 7], al
mov byte ptr [esp + 8], cl
mov ecx, dword ptr [esp + 8]
lea eax, [esp + 0Ch]
push eax
push ecx
push edx
call near ptr sub_562f60
add esp, 010h
add esp, 030h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
