.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_PHONEBOOTH1:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern unk_977bb8:byte
extern unk_977bbc:byte
extern unk_977bc0:byte
extern unk_977bc4:byte
public _ZN10CPhoneInfo10InitialiseEv
public loc_454252
public loc_454293
public loc_454296
public loc_4542c1
public loc_4542c7
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo10InitialiseEv:
push ecx
xor eax, eax
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], eax
mov esi, dword ptr [edi + 8]
cmp esi, eax
mov byte ptr ds:[unk_977bc4], al
mov dword ptr ds:[unk_977bc0], eax
mov byte ptr ds:[unk_977bbc], al
mov dword ptr ds:[unk_977bb8], eax
je short loc_4542c7
mov edx, esi
push ebx
imul edx, edx, 038h
push ebp
loc_454252:
mov eax, dword ptr [edi + 4]
mov bl, byte ptr [esi + eax*1 - 1]
dec esi
sub edx, 038h
test bl, bl
mov dword ptr [esp + 010h], edx
js short loc_4542c1
mov eax, dword ptr [edi]
add eax, edx
je short loc_4542c1
movsx ebx, word ptr [eax + 022h]
movzx ebp, word ptr ds:[MI_PHONEBOOTH1]
cmp ebx, ebp
jne short loc_4542c1
mov edx, dword ptr [ecx]
inc edx
imul edx, edx, 034h
mov dword ptr [edx + ecx*1], 0
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_454293
add edx, 030h
jmp short loc_454296
loc_454293:
lea edx, [eax + 4]
loc_454296:
mov ebx, dword ptr [ecx]
mov ebp, dword ptr [edx]
imul ebx, ebx, 034h
lea ebx, [ebx + ecx*1 + 8]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
mov edx, dword ptr [ecx]
imul edx, edx, 034h
mov dword ptr [edx + ecx*1 + 030h], eax
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 010h]
inc eax
mov dword ptr [ecx], eax
loc_4542c1:
test esi, esi
jne short loc_454252
pop ebp
pop ebx
loc_4542c7:
pop edi
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
