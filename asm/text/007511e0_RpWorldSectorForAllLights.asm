.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpWorldSectorGetWorld:near
public _RpWorldSectorForAllLights
public loc_751206
public loc_751235
public loc_75124e
public loc_751265
public loc_751290
public loc_7512b7
public loc_7512cc
public loc_7512d6
.text segment byte public use32 'CODE'
_RpWorldSectorForAllLights:
sub esp, 018h
push ebx
push ebp
mov ebp, dword ptr [esp + 024h]
mov ebx, dword ptr [esp + 028h]
push esi
xor eax, eax
lea esi, [ebp + 040h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 020h], eax
push edi
mov eax, dword ptr [esi]
mov edi, dword ptr [esp + 034h]
cmp eax, esi
je short loc_75124e
loc_751206:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax]
lea ecx, [esp + 010h]
mov dword ptr [edx + 4], ecx
lea edx, [esp + 010h]
mov dword ptr [eax], edx
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_751235
push edi
push eax
call ebx
add esp, 8
test eax, eax
je near ptr loc_7512b7
loc_751235:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
cmp eax, esi
mov dword ptr [ecx], eax
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
jne short loc_751206
loc_75124e:
push ebp
call near ptr _RpWorldSectorGetWorld
add esp, 4
test eax, eax
je short loc_7512cc
lea esi, [eax + 03Ch]
mov eax, dword ptr [eax + 03Ch]
cmp eax, esi
je short loc_7512cc
loc_751265:
mov edx, dword ptr [eax]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax]
lea ebp, [esp + 010h]
lea ecx, [eax - 034h]
mov dword ptr [edx + 4], ebp
lea edx, [esp + 010h]
test ecx, ecx
mov dword ptr [eax], edx
je short loc_751290
push edi
push ecx
call ebx
add esp, 8
test eax, eax
je short loc_7512d6
loc_751290:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
cmp eax, esi
mov dword ptr [ecx], eax
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
jne short loc_751265
mov ebp, dword ptr [esp + 02Ch]
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7512b7:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ecx
loc_7512cc:
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_7512d6:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 024h]
pop ebp
mov dword ptr [edx + 4], ecx
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
