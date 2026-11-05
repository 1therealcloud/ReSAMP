.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aS:byte
public sub_7b0021
public loc_7b0058
public loc_7b005a
public loc_7b0074
public loc_7b009b
.text segment byte public use32 'CODE'
sub_7b0021:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 0Ch]
cmp eax, -1
push esi
mov esi, dword ptr [ebp + 01Ch]
jne short loc_7b005a
mov eax, dword ptr [esi + 098h]
test eax, eax
je short loc_7b0058
mov eax, dword ptr [eax + 034h]
test eax, eax
je short loc_7b0058
cmp dword ptr [eax + 4], 0Ch
jne short loc_7b0058
mov ecx, dword ptr [eax + 040h]
mov eax, dword ptr [eax + 044h]
cmp eax, -1
mov dword ptr [ebp + 8], ecx
jne short loc_7b005a
loc_7b0058:
xor eax, eax
loc_7b005a:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 010h]
and eax, 0FFFFh
dec eax
dec eax
mov dword ptr [ebp - 010h], ecx
je short loc_7b0074
sub eax, 4
jne short loc_7b009b
loc_7b0074:
push dword ptr [ebp + 018h]
mov eax, dword ptr [ebp + 014h]
push offset aS
add eax, 01388h
push eax
lea eax, [ebp - 020h]
push eax
push dword ptr [esi + 02Ch]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov dword ptr [esi + 038h], 1
loc_7b009b:
xor eax, eax
pop esi
leave
ret 018h
.text ends
end
