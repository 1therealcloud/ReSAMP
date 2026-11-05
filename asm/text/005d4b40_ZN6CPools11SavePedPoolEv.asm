.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools9GetPedRefEP4CPed:near
public _ZN6CPools11SavePedPoolEv
public loc_5d4b60
public loc_5d4b87
public loc_5d4b92
public loc_5d4bb0
public loc_5d4c23
public loc_5d4c2e
.text segment byte public use32 'CODE'
_ZN6CPools11SavePedPoolEv:
sub esp, 010h
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebx
push ebp
xor ebp, ebp
mov dword ptr [esp + 8], ebp
mov ebx, dword ptr [edx + 8]
push esi
xor ecx, ecx
cmp ebx, ebp
push edi
jbe short loc_5d4b92
xor esi, esi
mov edi, edi
loc_5d4b60:
mov eax, dword ptr [edx + 4]
test byte ptr [ecx + eax*1], 080h
jne short loc_5d4b87
mov eax, dword ptr [edx]
add eax, esi
je short loc_5d4b87
test dword ptr [eax + 046Ch], 0100h
jne short loc_5d4b87
cmp dword ptr [eax + 0598h], ebp
jne short loc_5d4b87
inc dword ptr [esp + 010h]
loc_5d4b87:
inc ecx
add esi, 07C4h
cmp ecx, ebx
jb short loc_5d4b60
loc_5d4b92:
lea ecx, [esp + 010h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
xor edi, edi
cmp ebx, ebp
jbe near ptr loc_5d4c2e
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_5d4bb0:
mov edx, dword ptr [eax + 4]
cmp byte ptr [edi + edx*1], 0
js short loc_5d4c23
mov esi, dword ptr [eax]
add esi, ebp
je short loc_5d4c23
mov ecx, dword ptr [esi + 046Ch]
test ch, 1
jne short loc_5d4c23
mov ecx, dword ptr [esi + 0598h]
test ecx, ecx
jne short loc_5d4c23
push esi
call near ptr _ZN6CPools9GetPedRefEP4CPed
mov dword ptr [esp + 018h], eax
movsx eax, word ptr [esi + 022h]
mov dword ptr [esp + 01Ch], eax
mov ecx, dword ptr [esi + 0598h]
lea edx, [esp + 018h]
push 4
push edx
mov dword ptr [esp + 028h], ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea eax, [esp + 024h]
push 4
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea ecx, [esp + 030h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov edx, dword ptr [esi]
add esp, 01Ch
mov ecx, esi
call dword ptr [edx + 060h]
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_5d4c23:
inc edi
add ebp, 07C4h
cmp edi, ebx
jb short loc_5d4bb0
loc_5d4c2e:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
