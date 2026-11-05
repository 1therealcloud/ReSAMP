.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aPcal:byte
extern aUnrecognizedEq:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7dcab0:near
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7dd130
public loc_7dd152
public loc_7dd1b9
public loc_7dd1bd
public loc_7dd1ec
public loc_7dd266
public loc_7dd2f4
public loc_7dd318
public loc_7dd33c
public loc_7dd34a
.text segment byte public use32 'CODE'
sub_7dd130:
mov eax, dword ptr [esp + 014h]
sub esp, 018h
cmp eax, 4
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
push edi
jl short loc_7dd152
push offset aUnrecognizedEq
push esi
call near ptr sub_7d3510
add esp, 8
loc_7dd152:
mov ecx, dword ptr [esp + 030h]
lea eax, [esp + 010h]
push eax
push ecx
push esi
call near ptr sub_7dcab0
mov edi, dword ptr [esp + 050h]
mov edx, eax
or ecx, 0FFFFFFFFh
xor eax, eax
inc edx
mov ebx, dword ptr [esp + 04Ch]
repne scasb
not ecx
dec ecx
mov dword ptr [esp + 03Ch], edx
test ebx, ebx
mov edi, ecx
setne al
add edi, eax
mov dword ptr [esp + 024h], edi
lea ecx, [edi + edx*1 + 0Ah]
lea edx, [ebx*4]
push edx
push esi
mov dword ptr [esp + 040h], ecx
call near ptr sub_7debd0
add esp, 014h
xor ebp, ebp
test ebx, ebx
mov dword ptr [esp + 040h], eax
jle short loc_7dd1ec
mov ecx, dword ptr [esp + 048h]
mov edx, eax
sub ecx, eax
mov dword ptr [esp + 014h], ecx
jmp short loc_7dd1bd
loc_7dd1b9:
mov ecx, dword ptr [esp + 014h]
loc_7dd1bd:
mov edi, dword ptr [ecx + edx*1]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
lea edi, [ebx - 1]
dec ecx
cmp ebp, edi
setne al
add eax, ecx
mov ecx, dword ptr [esp + 02Ch]
add ecx, eax
mov dword ptr [edx], eax
inc ebp
add edx, 4
cmp ebp, ebx
mov dword ptr [esp + 02Ch], ecx
jl short loc_7dd1b9
mov edi, dword ptr [esp + 018h]
loc_7dd1ec:
mov eax, dword ptr [esp + 02Ch]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 030h], cl
mov byte ptr [esp + 031h], dl
mov ecx, eax
lea edx, [esp + 030h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 03Ah], cl
mov byte ptr [esp + 03Bh], al
call near ptr sub_7d2be0
push 4
push offset aPcal
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aPcal
push esi
call near ptr sub_7d2e30
mov ebp, dword ptr [esp + 038h]
add esp, 028h
test ebp, ebp
je short loc_7dd266
mov eax, dword ptr [esp + 030h]
test eax, eax
jbe short loc_7dd266
push eax
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 03Ch]
push eax
push ebp
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dd266:
mov eax, dword ptr [esp + 034h]
push 0Ah
mov ecx, eax
mov edx, eax
sar ecx, 018h
mov byte ptr [esp + 020h], cl
mov ecx, eax
sar edx, 010h
sar ecx, 8
mov byte ptr [esp + 023h], al
mov eax, dword ptr [esp + 03Ch]
mov byte ptr [esp + 021h], dl
mov byte ptr [esp + 022h], cl
mov edx, eax
mov ecx, eax
sar edx, 018h
sar ecx, 010h
mov byte ptr [esp + 024h], dl
mov byte ptr [esp + 025h], cl
mov edx, eax
lea ecx, [esp + 020h]
mov byte ptr [esp + 027h], al
mov al, byte ptr [esp + 040h]
sar edx, 8
push ecx
push esi
mov byte ptr [esp + 02Eh], dl
mov byte ptr [esp + 030h], al
mov byte ptr [esp + 031h], bl
call near ptr sub_7d2e30
lea edx, [esp + 028h]
push 0Ah
push edx
push esi
call near ptr sub_7d2be0
mov ebp, dword ptr [esp + 05Ch]
add esp, 018h
test ebp, ebp
je short loc_7dd2f4
test edi, edi
jbe short loc_7dd2f4
push edi
push ebp
push esi
call near ptr sub_7d2e30
push edi
push ebp
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dd2f4:
mov eax, dword ptr [esp + 010h]
push eax
push esi
call near ptr sub_7dec70
add esp, 8
test ebx, ebx
jle short loc_7dd34a
mov edi, dword ptr [esp + 048h]
mov eax, dword ptr [esp + 040h]
sub eax, edi
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 044h], eax
loc_7dd318:
mov ebp, dword ptr [edi]
mov ebx, dword ptr [eax + edi*1]
test ebp, ebp
je short loc_7dd33c
test ebx, ebx
jbe short loc_7dd33c
push ebx
push ebp
push esi
call near ptr sub_7d2e30
push ebx
push ebp
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esp + 05Ch]
add esp, 018h
loc_7dd33c:
mov ecx, dword ptr [esp + 03Ch]
add edi, 4
dec ecx
mov dword ptr [esp + 03Ch], ecx
jne short loc_7dd318
loc_7dd34a:
mov ecx, dword ptr [esp + 040h]
push ecx
push esi
call near ptr sub_7dec70
mov eax, dword ptr [esi + 0110h]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 048h], dl
mov edx, eax
mov byte ptr [esp + 04Bh], al
lea eax, [esp + 048h]
shr ecx, 010h
shr edx, 8
push eax
push esi
mov byte ptr [esp + 051h], cl
mov byte ptr [esp + 052h], dl
call near ptr sub_7d2be0
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
