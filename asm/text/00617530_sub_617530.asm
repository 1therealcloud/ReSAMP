.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d26d0:byte
extern unk_8d2bd0:byte
public sub_617530
public loc_617550
public loc_617565
public loc_617593
public loc_6175ad
public loc_6175c7
.text segment byte public use32 'CODE'
sub_617530:
mov al, byte ptr ds:[unk_8d2bd0]
sub esp, 028h
test al, al
push ebx
mov ebx, ecx
jne near ptr loc_6175c7
mov edx, dword ptr [ebx + 8]
push esi
xor ecx, ecx
mov eax, offset unk_8d26d0
push edi
nop
loc_617550:
movsx esi, word ptr [eax]
cmp edx, esi
je short loc_617565
add eax, 028h
inc ecx
cmp eax, offset unk_8d2bd0
jl short loc_617550
or ecx, 0FFFFFFFFh
loc_617565:
mov al, byte ptr [esp + 038h]
test al, al
lea esi, [ecx + ecx*4]
lea esi, [esi*8 + unk_8d26d0]
mov ecx, 0Ah
lea edi, [esp + 0Ch]
rep movsd
pop edi
pop esi
je short loc_617593
mov eax, dword ptr [esp + 8]
mov ecx, eax
mov dword ptr [ebx + 088h], eax
mov dword ptr [ebx + 07Ch], ecx
loc_617593:
mov al, byte ptr [esp + 034h]
test al, al
je short loc_6175ad
mov edx, dword ptr [esp + 0Ch]
mov eax, edx
mov dword ptr [ebx + 08Ch], edx
mov dword ptr [ebx + 080h], eax
loc_6175ad:
mov al, byte ptr [esp + 038h]
test al, al
je short loc_6175c7
mov ecx, dword ptr [esp + 010h]
mov edx, ecx
mov dword ptr [ebx + 090h], ecx
mov dword ptr [ebx + 084h], edx
loc_6175c7:
pop ebx
add esp, 028h
ret 0Ch
db 090h,090h
.text ends
end
