.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern TheCamera:byte
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN17CTaskSimpleUseGun7AbortIKEP4CPed:near
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN4CPed26GetTransformedBonePositionER5RwV3djb:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN7CCamera28Find3rdPersonCamTargetVectorEf7CVectorRS0_S1_:near
extern _ZNK4CPed8IsPlayerEv:near
extern aCtasksimpleuseg:byte
extern aTaskusegun:byte
extern fZero:byte
extern g_ikChainMan:byte
extern sub_5fdc00:near
extern sub_5fde20:near
extern sub_5fdf90:near
extern sub_618b60:near
extern unk_863e18:byte
extern unk_8d2e70:byte
extern unk_8d2e74:byte
extern unk_b6f1a8:byte
public CTaskSimpleUseGun__TurnPedHandAndHead
public loc_61ed4b
public loc_61ed7e
public loc_61ed93
public loc_61eda7
public loc_61edf6
public loc_61ee04
public loc_61ee10
public loc_61ee13
public loc_61ee27
public loc_61ee4b
public loc_61ee6f
public loc_61ee96
public loc_61ee9b
public loc_61eee5
public loc_61ef4e
public loc_61ef52
public loc_61ef70
public loc_61ef84
public loc_61efa3
public loc_61f00a
public loc_61f02e
public loc_61f031
public loc_61f0b7
public loc_61f119
public loc_61f132
public loc_61f144
public loc_61f1ac
public loc_61f205
public loc_61f268
public loc_61f2b6
public loc_61f2c8
public loc_61f2d1
public loc_61f30c
public loc_61f336
public loc_61f34b
public loc_61f356
public loc_61f393
.text segment byte public use32 'CODE'
CTaskSimpleUseGun__TurnPedHandAndHead:
sub esp, 02Ch
mov eax, dword ptr ds:[unk_8d2e70]
push ebx
mov ebx, dword ptr ds:[unk_8d2e74]
push ebp
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 010h], eax
mov al, byte ptr [edi + 03Bh]
test al, al
mov dword ptr [esp + 014h], ebx
je short loc_61ed4b
mov dword ptr [esp + 014h], 0
mov ebx, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], 03F800000h
mov byte ptr [edi + 03Bh], 0
loc_61ed4b:
mov esi, dword ptr [esp + 040h]
test dword ptr [esi + 046Ch], 04000000h
jne short loc_61ed7e
mov ecx, dword ptr [edi + 030h]
mov edx, dword ptr [ecx + 018h]
shr edx, 1
test dl, 1
je short loc_61ed7e
mov ecx, dword ptr [esi + 0528h]
or ecx, 4
mov eax, ecx
mov dword ptr [esi + 0528h], ecx
and eax, 0FFFFFFEFh
jmp short loc_61eda7
loc_61ed7e:
mov eax, dword ptr [esi + 0528h]
shr eax, 4
test al, 1
jne short loc_61ed93
push esi
mov ecx, edi
call near ptr _ZN17CTaskSimpleUseGun7AbortIKEP4CPed
loc_61ed93:
mov ecx, dword ptr [esi + 0528h]
and ecx, 0FFFFFFFBh
mov eax, ecx
mov dword ptr [esi + 0528h], ecx
or eax, 010h
loc_61eda7:
mov dword ptr [esi + 0528h], eax
mov ecx, dword ptr [edi + 01Ch]
test ecx, ecx
je near ptr loc_61efa3
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_61ee04
mov eax, dword ptr [esi + 0480h]
test eax, eax
push 0
je short loc_61edf6
lea edx, [eax + 074h]
mov ebp, dword ptr [edx]
mov dword ptr [esp + 01Ch], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [esp + 020h], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 024h], edx
mov eax, dword ptr [eax + 070h]
push eax
lea edx, [esp + 020h]
push edx
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
jmp short loc_61ee27
loc_61edf6:
push 3
lea eax, [esp + 020h]
push eax
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
jmp short loc_61ee27
loc_61ee04:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_61ee10
lea ecx, [eax + 030h]
jmp short loc_61ee13
loc_61ee10:
add ecx, 4
loc_61ee13:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 01Ch], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 020h], ecx
loc_61ee27:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_61ee4b
push 0
push 0
push 0
push 03F800000h
push 0
push 0DCh
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_61ee4b:
mov edx, dword ptr [esi + 0528h]
shr edx, 2
test dl, 1
je near ptr loc_61ef84
mov al, byte ptr [edi + 039h]
test al, al
je short loc_61ee6f
mov al, byte ptr [edi + 03Ah]
test al, al
jne near ptr loc_61ef52
loc_61ee6f:
mov eax, dword ptr [edi + 01Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or ebp, 0FFFFFFFFh
cmp cl, 3
jne short loc_61ee9b
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_61ee96
mov edx, dword ptr [esi + 0480h]
mov ebp, dword ptr [edx + 070h]
jmp short loc_61ee9b
loc_61ee96:
mov ebp, 3
loc_61ee9b:
mov al, byte ptr [edi + 03Ah]
test al, al
jne short loc_61eee5
mov eax, dword ptr [edi + 02Ch]
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
jne short loc_61eee5
mov ecx, dword ptr [edi + 01Ch]
push 0
push 3
push 0FAh
push 03E800000h
push 1
push 0
push ebp
push 098967Fh
push ecx
push esi
push offset aTaskusegun
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
mov byte ptr [edi + 03Ah], 1
loc_61eee5:
mov al, byte ptr [edi + 039h]
test al, al
jne short loc_61ef52
mov edx, dword ptr [edi + 01Ch]
push 042C80000h
push ebx
mov ebx, dword ptr [esp + 018h]
push ebx
push 0
push ebp
push edx
push esi
push 0
push offset aCtasksimpleuseg
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
mov eax, dword ptr [edi + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 0Bh
test cl, 1
je short loc_61ef4e
test dword ptr [esi + 0474h], 020000h
jne short loc_61ef4e
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 01Ch]
push 042C80000h
push edx
push ebx
push 0
push ebp
push eax
push esi
push 1
push offset aCtasksimpleuseg
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
loc_61ef4e:
mov byte ptr [edi + 039h], 1
loc_61ef52:
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_61ef70
lea eax, [ecx + 030h]
push eax
lea ecx, [esi + 050Ch]
call near ptr sub_5fdf90
jmp near ptr loc_61f356
loc_61ef70:
add eax, 4
push eax
lea ecx, [esi + 050Ch]
call near ptr sub_5fdf90
jmp near ptr loc_61f356
loc_61ef84:
mov ecx, dword ptr [edi + 02Ch]
fld dword ptr [ecx + 018h]
push ecx
lea edx, [esp + 01Ch]
fstp dword ptr [esp]
push edx
lea ecx, [esi + 050Ch]
call near ptr sub_5fde20
jmp near ptr loc_61f356
loc_61efa3:
mov eax, dword ptr [esi + 0528h]
shr eax, 2
test al, 1
je near ptr loc_61f2d1
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_61f132
test byte ptr [eax + 034h], 8
je near ptr loc_61f132
fld dword ptr [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_61f132
fld dword ptr [edi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_61f132
mov ax, word ptr ds:[unk_b6f1a8]
db 066h,03Dh,035h,00h ; cmp ax, 0x35
je short loc_61f00a
db 066h,03Dh,041h,00h ; cmp ax, 0x41
jne near ptr loc_61f132
loc_61f00a:
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 03F333333h
je short loc_61f02e
add eax, 030h
jmp short loc_61f031
loc_61f02e:
lea eax, [esi + 4]
loc_61f031:
lea ecx, [esp + 018h]
push ecx
push eax
lea edx, [esp + 02Ch]
push edx
call near ptr CVector__Add
add esp, 0Ch
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 034h]
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
push 041A00000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera28Find3rdPersonCamTargetVectorEf7CVectorRS0_S1_
mov ecx, dword ptr [edi + 02Ch]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
jne short loc_61f0b7
push 0
push 3
push 0FAh
push 03E800000h
push 1
lea edx, [esp + 02Ch]
push edx
push -1
push 098967Fh
push 0
push esi
push offset aTaskusegun
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
mov byte ptr [edi + 03Ah], 1
loc_61f0b7:
mov ebp, dword ptr [esp + 010h]
push 042C80000h
push ebx
push ebp
lea eax, [esp + 024h]
push eax
push -1
push 0
push esi
push 0
push offset aCtasksimpleuseg
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
mov ecx, dword ptr [edi + 030h]
mov edx, dword ptr [ecx + 018h]
shr edx, 0Bh
test dl, 1
je short loc_61f119
test dword ptr [esi + 0474h], 020000h
jne short loc_61f119
push 042C80000h
push ebx
push ebp
lea eax, [esp + 024h]
push eax
push -1
push 0
push esi
push 1
push offset aCtasksimpleuseg
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
loc_61f119:
lea ecx, [esp + 018h]
push ecx
lea ecx, [esi + 050Ch]
mov byte ptr [edi + 039h], 1
call near ptr sub_5fdf90
jmp near ptr loc_61f356
loc_61f132:
mov al, byte ptr [edi + 039h]
test al, al
je short loc_61f144
mov al, byte ptr [edi + 03Ah]
test al, al
jne near ptr loc_61f356
loc_61f144:
fld dword ptr [edi + 020h]
lea ebp, [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_61f205
fld dword ptr [edi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_61f205
mov edx, dword ptr [edi + 02Ch]
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
jne short loc_61f1ac
push 0
push 3
push 0FAh
push 03E800000h
push 1
push ebp
push -1
push 098967Fh
push 0
push esi
push offset aTaskusegun
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_61f1ac:
push 042C80000h
push ebx
mov ebx, dword ptr [esp + 018h]
push ebx
push ebp
push -1
push 0
push esi
push 0
push offset aCtasksimpleuseg
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
mov eax, dword ptr [edi + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 0Bh
test cl, 1
je near ptr loc_61f2c8
test dword ptr [esi + 0474h], 020000h
jne near ptr loc_61f2c8
mov edx, dword ptr [esp + 014h]
push 042C80000h
push edx
push ebx
push ebp
push -1
push 0
jmp near ptr loc_61f2b6
loc_61f205:
mov eax, dword ptr [edi + 02Ch]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 040000000h
mov dword ptr [esp + 020h], 0
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_863e18]
fnstsw ax
test ah, 041h
jne short loc_61f268
mov al, byte ptr [edi + 03Ah]
test al, al
jne short loc_61f268
push 0
push 3
push 0FAh
push 03E800000h
push 1
lea ecx, [esp + 02Ch]
push ecx
push 016h
push 098967Fh
push esi
push esi
push offset aTaskusegun
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
mov byte ptr [edi + 03Ah], 1
loc_61f268:
mov ebp, dword ptr [esp + 010h]
push 042C80000h
push ebx
push ebp
lea edx, [esp + 024h]
push edx
push 016h
push esi
push esi
push 0
push offset aCtasksimpleuseg
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
mov eax, dword ptr [edi + 030h]
mov ecx, dword ptr [eax + 018h]
shr ecx, 0Bh
test cl, 1
je short loc_61f2c8
test dword ptr [esi + 0474h], 020000h
jne short loc_61f2c8
push 042C80000h
push ebx
push ebp
lea edx, [esp + 024h]
push edx
push 016h
push esi
loc_61f2b6:
push esi
push 1
mov ecx, offset g_ikChainMan
push offset aCtasksimpleuseg
call near ptr sub_618b60
loc_61f2c8:
mov byte ptr [edi + 039h], 1
jmp near ptr loc_61f356
loc_61f2d1:
fld dword ptr [edi + 020h]
lea ecx, [edi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_61f30c
fld dword ptr [edi + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_61f30c
mov eax, dword ptr [edi + 02Ch]
fld dword ptr [eax + 018h]
push ecx
fstp dword ptr [esp]
push ecx
lea ecx, [esi + 050Ch]
call near ptr sub_5fde20
jmp short loc_61f356
loc_61f30c:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_61f336
mov ecx, dword ptr [edi + 02Ch]
fld dword ptr [ecx + 018h]
mov edx, dword ptr [esi + 0480h]
mov eax, dword ptr [edx + 054h]
push ecx
mov ecx, dword ptr [esi + 0558h]
fstp dword ptr [esp]
push 0
push eax
push ecx
jmp short loc_61f34b
loc_61f336:
mov edx, dword ptr [edi + 02Ch]
fld dword ptr [edx + 018h]
mov eax, dword ptr [esi + 073Ch]
push ecx
fstp dword ptr [esp]
push 0
push 0
push eax
loc_61f34b:
lea ecx, [esi + 050Ch]
call near ptr sub_5fdc00
loc_61f356:
mov ecx, dword ptr [edi + 030h]
mov edx, dword ptr [ecx + 018h]
shr edx, 0Bh
test dl, 1
je short loc_61f393
test dword ptr [esi + 0474h], 020000h
je short loc_61f393
push esi
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_61f393
push 0FAh
push esi
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_61f393:
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret 4
db 090h,090h,090h
.text ends
end
