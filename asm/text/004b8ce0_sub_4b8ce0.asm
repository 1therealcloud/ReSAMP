.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleSay@@QAE@IH@Z:near
extern CTaskComplexFallAndGetUp__ctor_0:near
extern CTaskComplexHitResponse__ctor:near
extern _ZN10CPlayerPed14AnnoyPlayerPedEb:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _eh_handler_4b8ce0:near
extern aCompplayercoll:byte
extern fZero:byte
extern g_ikChainMan:byte
extern sub_5f3bc0:near
extern unk_85aae0:byte
public sub_4b8ce0
public loc_4b8d1b
public loc_4b8d1e
public loc_4b8d2c
public loc_4b8d69
public loc_4b8d91
public loc_4b8dee
public loc_4b8e4f
public loc_4b8e59
public loc_4b8ec7
public loc_4b8ed9
public loc_4b8ee3
public loc_4b8efe
public loc_4b8f0b
public loc_4b8f1e
public loc_4b8f62
public loc_4b8f64
public loc_4b8f70
public loc_4b8f97
public loc_4b8f99
public loc_4b8fbf
public loc_4b8fcd
public loc_4b8fda
public loc_4b9032
public loc_4b904d
public loc_4b90a6
public loc_4b90cd
public loc_4b90dd
public loc_4b911b
public loc_4b912e
public loc_4b9130
public loc_4b91ab
public loc_4b91ba
public loc_4b91e1
public loc_4b91e3
public loc_4b921d
public loc_4b9248
public loc_4b924a
public loc_4b926b
public loc_4b9282
public loc_4b928d
public loc_4b9295
.text segment byte public use32 'CODE'
sub_4b8ce0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b8ce0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebp
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [edi + 014h]
test esi, esi
mov ebp, ecx
je near ptr loc_4b9295
mov edx, dword ptr [ebp]
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
je short loc_4b8d1b
add ecx, 030h
jmp short loc_4b8d1e
loc_4b8d1b:
lea ecx, [edx + 4]
loc_4b8d1e:
push ebx
mov ebx, dword ptr [esi + 014h]
test ebx, ebx
lea eax, [ebx + 030h]
jne short loc_4b8d2c
lea eax, [esi + 4]
loc_4b8d2c:
fld dword ptr [eax]
mov byte ptr [esp + 013h], 1
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
mov eax, dword ptr [edx + 014h]
fsub dword ptr [ecx + 8]
fld st(0)
fmul dword ptr [eax + 018h]
fld st(2)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_4b8d69
mov byte ptr [esp + 013h], 0
loc_4b8d69:
fmul dword ptr [ebx + 018h]
mov byte ptr [esp + 02Ch], 1
fxch st(1)
fmul dword ptr [ebx + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_4b8d91
mov byte ptr [esp + 02Ch], 0
loc_4b8d91:
mov eax, dword ptr [esi + 047Ch]
movsx ebx, word ptr [edi + 030h]
movsx edi, word ptr [edi + 032h]
lea ecx, [eax + 4]
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 014h], edx
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_4b8dee
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0391h
jne short loc_4b8dee
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 024h], 0
jmp near ptr loc_4b9032
loc_4b8dee:
cmp ebx, 4
jne near ptr loc_4b8ed9
cmp edi, ebx
jne near ptr loc_4b8fcd
mov al, byte ptr [esp + 013h]
test al, al
je short loc_4b8e59
mov eax, dword ptr [ebp]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 07D0h
push esi
push eax
push offset aCompplayercoll
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 024h], 1
jmp near ptr loc_4b9032
loc_4b8e4f:
xor eax, eax
mov dword ptr [ebp + 02Ch], eax
jmp near ptr loc_4b928d
loc_4b8e59:
mov al, byte ptr [esp + 02Ch]
test al, al
je near ptr loc_4b928d
mov ecx, dword ptr [ebp]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 07D0h
push esi
push ecx
push offset aCompplayercoll
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 2
je short loc_4b8ec7
push -1
push 01Ch
mov ecx, eax
call near ptr ??0CTaskSimpleSay@@QAE@IH@Z
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [ebp + 02Ch], eax
jmp near ptr loc_4b9282
loc_4b8ec7:
xor eax, eax
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [ebp + 02Ch], eax
jmp near ptr loc_4b9282
loc_4b8ed9:
cmp ebx, 6
je short loc_4b8ee3
cmp ebx, 7
jne short loc_4b8efe
loc_4b8ee3:
cmp edi, 4
je near ptr loc_4b904d
cmp edi, 6
je near ptr loc_4b904d
cmp edi, 7
je near ptr loc_4b904d
loc_4b8efe:
cmp ebx, 1
je short loc_4b8f0b
test ebx, ebx
jne near ptr loc_4b8fbf
loc_4b8f0b:
cmp edi, 4
je short loc_4b8f1e
cmp edi, 6
je short loc_4b8f1e
cmp edi, 7
jne near ptr loc_4b8fbf
loc_4b8f1e:
mov al, byte ptr [esp + 02Ch]
test al, al
je near ptr loc_4b8fbf
mov edx, dword ptr [ebp]
push edx
push esi
call near ptr sub_5f3bc0
add esp, 8
cmp edi, 4
mov ebx, eax
je short loc_4b8f70
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 8
je short loc_4b8f62
push ebx
mov ecx, eax
call near ptr CTaskComplexHitResponse__ctor
jmp short loc_4b8f64
loc_4b8f62:
xor eax, eax
loc_4b8f64:
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [esp + 018h], eax
loc_4b8f70:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 9
je short loc_4b8f97
push -1
push 01Ch
mov ecx, eax
call near ptr ??0CTaskSimpleSay@@QAE@IH@Z
jmp short loc_4b8f99
loc_4b8f97:
xor eax, eax
loc_4b8f99:
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 07D0h
mov dword ptr [ebp + 02Ch], eax
mov eax, dword ptr [ebp]
push esi
push eax
jmp near ptr loc_4b926b
loc_4b8fbf:
cmp ebx, 6
je short loc_4b8fcd
cmp ebx, 7
jne near ptr loc_4b928d
loc_4b8fcd:
cmp edi, 1
je short loc_4b8fda
test edi, edi
jne near ptr loc_4b928d
loc_4b8fda:
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_4b928d
cmp ebx, 7
jne near ptr loc_4b928d
mov ecx, dword ptr [ebp]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 03E8h
push esi
push ecx
push offset aCompplayercoll
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 024h], 0Ah
loc_4b9032:
test eax, eax
je near ptr loc_4b8e4f
push -1
push 01Ch
mov ecx, eax
call near ptr ??0CTaskSimpleSay@@QAE@IH@Z
mov dword ptr [ebp + 02Ch], eax
jmp near ptr loc_4b928d
loc_4b904d:
mov al, byte ptr [esp + 013h]
test al, al
mov al, byte ptr [esp + 02Ch]
je near ptr loc_4b921d
test al, al
je near ptr loc_4b91ba
cmp edi, 4
je short loc_4b90a6
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ecx + 059Ch]
fld dword ptr [edx + 02Ch]
fcomp dword ptr ds:[unk_85aae0]
fnstsw ax
test ah, 041h
jne short loc_4b90cd
mov edi, dword ptr [esi + 059Ch]
fld dword ptr [edi + 02Ch]
fcomp dword ptr ds:[unk_85aae0]
fnstsw ax
test ah, 041h
jne short loc_4b90cd
fld dword ptr [edx + 02Ch]
fcomp dword ptr [edi + 02Ch]
fnstsw ax
test ah, 041h
je short loc_4b90dd
loc_4b90a6:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 4
je short loc_4b912e
push -1
push 01Ch
mov ecx, eax
call near ptr ??0CTaskSimpleSay@@QAE@IH@Z
jmp short loc_4b9130
loc_4b90cd:
fld dword ptr [edx + 02Ch]
fcomp dword ptr ds:[unk_85aae0]
fnstsw ax
test ah, 041h
jne short loc_4b90a6
loc_4b90dd:
push ecx
push esi
call near ptr sub_5f3bc0
push 018h
mov esi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 3
je short loc_4b911b
push 0
push esi
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor_0
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [esp + 018h], eax
jmp near ptr loc_4b9282
loc_4b911b:
xor eax, eax
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [esp + 018h], eax
jmp near ptr loc_4b9282
loc_4b912e:
xor eax, eax
loc_4b9130:
mov edx, dword ptr [ebp]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 07D0h
push esi
push edx
or edi, 0FFFFFFFFh
push offset aCompplayercoll
mov ecx, offset g_ikChainMan
mov dword ptr [esp + 050h], edi
mov dword ptr [ebp + 02Ch], eax
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
cmp ebx, 7
jne near ptr loc_4b9282
mov eax, dword ptr [ebp]
push eax
push esi
call near ptr sub_5f3bc0
push 010h
mov esi, eax
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 5
je short loc_4b91ab
push esi
mov ecx, eax
call near ptr CTaskComplexHitResponse__ctor
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 018h], eax
jmp near ptr loc_4b9282
loc_4b91ab:
xor eax, eax
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 018h], eax
jmp near ptr loc_4b9282
loc_4b91ba:
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 6
je short loc_4b91e1
push -1
push 01Ch
mov ecx, eax
call near ptr ??0CTaskSimpleSay@@QAE@IH@Z
jmp short loc_4b91e3
loc_4b91e1:
xor eax, eax
loc_4b91e3:
mov ecx, dword ptr [ebp]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 07D0h
push esi
push ecx
push offset aCompplayercoll
mov ecx, offset g_ikChainMan
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov dword ptr [ebp + 02Ch], eax
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
jmp short loc_4b928d
loc_4b921d:
test al, al
je short loc_4b928d
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 7
je short loc_4b9248
push -1
push 01Ch
mov ecx, eax
call near ptr ??0CTaskSimpleSay@@QAE@IH@Z
jmp short loc_4b924a
loc_4b9248:
xor eax, eax
loc_4b924a:
mov edx, dword ptr [ebp]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push 5
push 07D0h
push esi
mov dword ptr [ebp + 02Ch], eax
push edx
loc_4b926b:
mov ecx, offset g_ikChainMan
push offset aCompplayercoll
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_4b9282:
mov ecx, dword ptr [esp + 014h]
push 0
call near ptr _ZN10CPlayerPed14AnnoyPlayerPedEb
loc_4b928d:
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebp + 024h], eax
pop ebx
loc_4b9295:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 018h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
