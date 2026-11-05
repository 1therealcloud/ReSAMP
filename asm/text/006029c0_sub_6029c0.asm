.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_b6f081:byte
extern unk_b6f338:byte
public sub_6029c0
public loc_6029f3
public loc_602a05
public loc_602a08
public loc_602a3b
public loc_602a53
.text segment byte public use32 'CODE'
sub_6029c0:
sub esp, 0Ch
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
add eax, offset unk_b6f338
push ebp
mov ebp, ecx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push esi
push edi
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
xor edi, edi
lea esi, [ebp + 8]
loc_6029f3:
mov eax, dword ptr [esi]
test eax, eax
je short loc_602a53
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_602a05
lea eax, [ecx + 030h]
jmp short loc_602a08
loc_602a05:
add eax, 4
loc_602a08:
push 0
push 1
push 0
push 0
push 0
push 0
push 1
push eax
lea ecx, [esp + 02Ch]
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_602a53
mov ecx, dword ptr [esi]
test ecx, ecx
mov dword ptr [esi - 4], 0
je short loc_602a3b
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_602a3b:
mov dword ptr [esi], 0
movsx edx, byte ptr [ebp + 0154h]
cmp edx, edi
jne short loc_602a53
mov byte ptr [ebp + 0154h], 0FFh
loc_602a53:
inc edi
add esi, 0Ch
cmp edi, 8
jl short loc_6029f3
pop edi
pop esi
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
