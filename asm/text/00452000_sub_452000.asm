.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern EmptyNodeAddress:byte
extern _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb:near
extern unk_858628:byte
extern unk_96f010:byte
public _sub_452000
public loc_452086
.text segment byte public use32 'CODE'
_sub_452000:
push ecx
mov eax, dword ptr ds:[EmptyNodeAddress]
push 0
push 0
push eax
push 0
push 042C80000h
push 0
push 042480000h
lea edx, [esp + 030h]
push edx
mov edx, dword ptr [esp + 028h]
push 0
push offset unk_96f010
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 044h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [eax + 8], edx
mov word ptr [esp + 038h], 0FFFFh
mov eax, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 054h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 064h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 05Ch]
push edx
call near ptr _ZN9CPathFind12DoPathSearchEh7CVector12CNodeAddressS0_PS1_PsiPffS2_fbS1_bb
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp short loc_452086
mov al, 1
pop ecx
ret 01Ch
loc_452086:
xor al, al
pop ecx
ret 01Ch
db 090h,090h,090h,090h
.text ends
end
