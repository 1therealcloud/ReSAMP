.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN4CPad6GetPadEi:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern aTaskachvheading:byte
extern g_ikChainMan:byte
extern sub_6181d0:near
extern unk_86fd40:byte
public sub_667f20
public loc_667f51
public loc_667fc2
public loc_667fcf
public loc_667fe6
public loc_667ffd
public loc_668000
public loc_668056
.text segment byte public use32 'CODE'
sub_667f20:
sub esp, 018h
push ebx
push esi
push edi
push 0
mov esi, ecx
call near ptr _ZN4CPad6GetPadEi
push -1
mov ebx, eax
call near ptr _Z13FindPlayerPedi
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
jne short loc_667f51
cmp word ptr [ebx + 010Eh], 0
je near ptr loc_668056
loc_667f51:
mov ecx, edi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_668056
mov al, byte ptr [esi + 014h]
mov bl, 1
db 084h,0C3h ; test bl, al
jne near ptr loc_668056
push edi
mov ecx, offset g_ikChainMan
call near ptr sub_6181d0
test eax, eax
jne near ptr loc_668056
mov eax, dword ptr [edi + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne near ptr loc_668056
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_667fc2
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0395h
je near ptr loc_668056
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03ABh
je near ptr loc_668056
loc_667fc2:
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_667fcf
lea ecx, [edi + 4]
loc_667fcf:
test eax, eax
fld dword ptr [esi + 8]
fsin
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 0Ch]
jne short loc_667fe6
lea ecx, [edi + 4]
loc_667fe6:
test eax, eax
fld dword ptr [esi + 8]
fcos
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 010h]
je short loc_667ffd
add eax, 030h
jmp short loc_668000
loc_667ffd:
lea eax, [edi + 4]
loc_668000:
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_86fd40]
mov ecx, dword ptr [esp + 010h]
push 0
push 3
push 01F4h
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
push 03E800000h
push 0
mov dword ptr [esp + 02Ch], eax
lea eax, [esp + 02Ch]
push eax
push -1
push 01388h
push 0
push edi
mov dword ptr [esp + 044h], ecx
push offset aTaskachvheading
mov ecx, offset g_ikChainMan
mov dword ptr [esp + 04Ch], edx
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
or byte ptr [esi + 014h], bl
loc_668056:
pop edi
pop esi
pop ebx
add esp, 018h
ret 4
db 090h
.text ends
end
