.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN20CObjectSaveStructure9ConstructEP7CObject:near
extern _ZN6CPools12GetObjectRefEP7CObject:near
extern _ZN6CPools14ms_pObjectPoolE:byte
public _ZN6CPools14SaveObjectPoolEv
public loc_5d4960
public loc_5d497c
public loc_5d4987
public loc_5d49a5
public loc_5d4a1c
public loc_5d4a2b
.text segment byte public use32 'CODE'
_ZN6CPools14SaveObjectPoolEv:
sub esp, 040h
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push ebx
xor ebx, ebx
push ebp
mov dword ptr [esp + 8], ebx
mov ebp, dword ptr [edx + 8]
push esi
xor eax, eax
cmp ebp, ebx
push edi
jbe short loc_5d4987
xor esi, esi
mov edi, edi
loc_5d4960:
mov ecx, dword ptr [edx + 4]
test byte ptr [eax + ecx*1], 080h
jne short loc_5d497c
mov ecx, dword ptr [edx]
add ecx, esi
je short loc_5d497c
cmp byte ptr [ecx + 013Ch], 2
jne short loc_5d497c
inc dword ptr [esp + 010h]
loc_5d497c:
inc eax
add esi, 019Ch
cmp eax, ebp
jb short loc_5d4960
loc_5d4987:
lea edx, [esp + 010h]
push 4
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
xor edi, edi
cmp ebp, ebx
jbe near ptr loc_5d4a2b
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
loc_5d49a5:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_5d4a1c
mov esi, dword ptr [eax]
add esi, ebx
je short loc_5d4a1c
cmp byte ptr [esi + 013Ch], 2
jne short loc_5d4a1c
push esi
call near ptr _ZN6CPools12GetObjectRefEP7CObject
mov dword ptr [esp + 018h], eax
movsx edx, word ptr [esi + 022h]
lea eax, [esp + 018h]
push 4
push eax
mov dword ptr [esp + 024h], edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esp + 024h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 014h
push esi
lea ecx, [esp + 024h]
mov dword ptr [esp + 020h], 030h
call near ptr _ZN20CObjectSaveStructure9ConstructEP7CObject
lea edx, [esp + 01Ch]
push 4
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea eax, [esp + 028h]
push 030h
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
add esp, 010h
loc_5d4a1c:
inc edi
add ebx, 019Ch
cmp edi, ebp
jb near ptr loc_5d49a5
loc_5d4a2b:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
