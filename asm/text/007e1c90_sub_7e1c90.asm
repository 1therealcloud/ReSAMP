.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aErrorDecodingC:byte
extern aIncompleteComp:byte
extern aUnknownZtxtCom:byte
extern sub_7d3510:near
extern sub_7debd0:near
extern sub_7dec70:near
extern sub_7e11e0:near
extern sub_7e1410:near
public sub_7e1c90
public loc_7e1ce4
public loc_7e1d03
public loc_7e1d16
public loc_7e1d6b
public loc_7e1de1
public loc_7e1e14
public loc_7e1e24
public loc_7e1e31
public loc_7e1e36
public loc_7e1e83
public loc_7e1ea0
public loc_7e1ec6
public loc_7e1ecb
public loc_7e1f0c
public loc_7e1f10
public loc_7e1f3c
.text segment byte public use32 'CODE'
sub_7e1c90:
push ecx
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jne near ptr loc_7e1f3c
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov ecx, dword ptr [ebp + 0ACh]
mov edx, dword ptr [ebp + 0B0h]
add eax, edi
mov dword ptr [ebp + 074h], eax
mov eax, dword ptr [esp + 024h]
mov ebx, 0
sub eax, edi
mov esi, ebx
mov dword ptr [ebp + 078h], eax
mov dword ptr [ebp + 080h], ecx
mov dword ptr [ebp + 084h], edx
mov dword ptr [esp + 018h], esi
je near ptr loc_7e1ecb
loc_7e1ce4:
lea eax, [ebp + 074h]
push 1
push eax
call near ptr sub_7e1410
add esp, 8
mov dword ptr [esp + 01Ch], eax
test eax, eax
je short loc_7e1d03
cmp eax, 1
jne near ptr loc_7e1e24
loc_7e1d03:
mov ecx, dword ptr [ebp + 084h]
test ecx, ecx
je short loc_7e1d16
cmp eax, 1
jne near ptr loc_7e1e14
loc_7e1d16:
test esi, esi
jne short loc_7e1d6b
mov eax, dword ptr [ebp + 0B0h]
mov ebx, edi
sub ebx, ecx
add ebx, eax
lea eax, [ebx + 1]
push eax
push ebp
call near ptr sub_7debd0
mov esi, dword ptr [ebp + 0ACh]
mov ecx, ebx
sub ecx, edi
add edi, eax
mov edx, ecx
add esp, 8
shr ecx, 2
rep movsd
mov ecx, edx
mov dword ptr [esp + 018h], eax
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 028h]
mov esi, dword ptr [esp + 020h]
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
jmp short loc_7e1de1
loc_7e1d6b:
mov eax, ebx
mov dword ptr [esp + 010h], esi
sub eax, ecx
mov ecx, dword ptr [ebp + 0B0h]
lea edx, [eax + ecx*1 + 1]
push edx
push ebp
call near ptr sub_7debd0
mov ecx, ebx
mov dword ptr [esp + 020h], eax
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 018h]
push ecx
push ebp
call near ptr sub_7dec70
mov ecx, dword ptr [ebp + 0B0h]
mov esi, dword ptr [ebp + 084h]
mov eax, dword ptr [esp + 028h]
sub ecx, esi
mov esi, dword ptr [ebp + 0ACh]
mov edx, ecx
lea edi, [ebx + eax*1]
add esp, 010h
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp + 0B0h]
mov esi, dword ptr [ebp + 084h]
sub ecx, esi
add ebx, ecx
loc_7e1de1:
mov esi, dword ptr [esp + 018h]
mov byte ptr [ebx + eax*1], 0
cmp dword ptr [esp + 01Ch], 1
je near ptr loc_7e1f10
mov eax, dword ptr [ebp + 0B0h]
mov edx, dword ptr [ebp + 0ACh]
mov edi, dword ptr [esp + 028h]
mov dword ptr [ebp + 084h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebp + 080h], edx
loc_7e1e14:
mov ecx, dword ptr [ebp + 078h]
test ecx, ecx
jne near ptr loc_7e1ce4
jmp near ptr loc_7e1ec6
loc_7e1e24:
mov eax, dword ptr [ebp + 08Ch]
test eax, eax
je short loc_7e1e31
push eax
jmp short loc_7e1e36
loc_7e1e31:
push offset aErrorDecodingC
loc_7e1e36:
push ebp
call near ptr sub_7d3510
add esp, 8
lea eax, [ebp + 074h]
push eax
call near ptr sub_7e11e0
add esp, 4
mov dword ptr [ebp + 078h], 0
test esi, esi
jne short loc_7e1e83
lea ebx, [edi + 020h]
push ebx
push ebp
call near ptr sub_7debd0
mov esi, dword ptr [esp + 028h]
mov ecx, edi
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
add esp, 8
and ecx, 3
mov dword ptr [esp + 018h], eax
rep movsb
mov edi, dword ptr [esp + 028h]
mov esi, eax
loc_7e1e83:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
sub eax, esi
mov byte ptr [ebx + esi*1 - 1], 0
lea ebx, [eax + ecx*1 - 1]
cmp ebx, 01Fh
jb short loc_7e1ea0
mov ebx, 01Fh
loc_7e1ea0:
mov edx, dword ptr [esp + 018h]
lea ecx, [ebx + 1]
mov eax, ecx
mov esi, offset aErrorDecodingC
add edi, edx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 01Ch]
and ecx, 3
rep movsb
mov edi, dword ptr [esp + 028h]
mov esi, edx
loc_7e1ec6:
cmp eax, 1
je short loc_7e1f10
loc_7e1ecb:
push offset aIncompleteComp
push ebp
call near ptr sub_7d3510
add esp, 8
mov ebx, edi
test esi, esi
jne short loc_7e1f0c
lea ecx, [edi + 1]
push ecx
push ebp
call near ptr sub_7debd0
mov esi, dword ptr [esp + 028h]
mov ecx, edi
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
add esp, 8
and ecx, 3
mov dword ptr [esp + 018h], eax
rep movsb
mov edi, dword ptr [esp + 028h]
mov esi, eax
loc_7e1f0c:
mov byte ptr [esi + edi*1], 0
loc_7e1f10:
lea eax, [ebp + 074h]
push eax
call near ptr sub_7e11e0
mov eax, dword ptr [esp + 024h]
mov dword ptr [ebp + 078h], 0
push eax
push ebp
call near ptr sub_7dec70
mov ecx, dword ptr [esp + 038h]
add esp, 0Ch
mov eax, esi
pop edi
pop esi
mov dword ptr [ecx], ebx
pop ebp
pop ebx
pop ecx
ret
loc_7e1f3c:
mov edx, dword ptr [esp + 8]
push offset aUnknownZtxtCom
push edx
call near ptr sub_7d3510
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
add esp, 8
mov byte ptr [eax + ecx*1], 0
mov dword ptr [edx], ecx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
