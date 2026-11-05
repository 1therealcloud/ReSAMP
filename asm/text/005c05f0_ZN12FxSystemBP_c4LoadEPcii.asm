.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8ReadLineiPci:near
extern _ZN12FxSystemBP_c17SetBoundingSphereEP5RwV3df:near
extern _ZN13FxEmitterBP_c15IsFxInfoPresentEi:near
extern _ZN13FxEmitterBP_cC2Ev:near
extern _ZN13FxEmitterBP_cnwEj:near
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern __ftol2:near
extern _eh_handler_5c05f0:near
extern aFx_prim_emitte:byte
extern aS:byte
extern aSD_0:byte
extern aSF:byte
extern aSFFFF:byte
extern aSS_1:byte
extern sscanf:near
extern unk_858fb4:byte
extern unk_a9af2c:byte
public _ZN12FxSystemBP_c4LoadEPcii
public loc_5c0666
public loc_5c072a
public loc_5c0732
public loc_5c07f9
public loc_5c0860
public loc_5c08c5
public loc_5c08c7
public loc_5c0951
public loc_5c097a
public loc_5c09ab
public loc_5c09df
public loc_5c09f0
public loc_5c0a0c
.text segment byte public use32 'CODE'
_ZN12FxSystemBP_c4LoadEPcii:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_5c05f0
push eax
mov dword ptr fs:[0], esp
sub esp, 05DCh
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 05FCh]
push edi
push 0100h
lea eax, [esp + 050h]
push eax
push esi
mov ebp, ecx
call near ptr _Z8ReadLineiPci
mov edi, dword ptr [esp + 0610h]
add esp, 0Ch
cmp edi, 064h
jle short loc_5c0666
push 0100h
lea ecx, [esp + 050h]
push ecx
push esi
call near ptr _Z8ReadLineiPci
lea edx, [esp + 0178h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 060h]
push offset aSS_1
push ecx
call near ptr sscanf
add esp, 01Ch
loc_5c0666:
push 0100h
lea edx, [esp + 050h]
push edx
push esi
call near ptr _Z8ReadLineiPci
lea eax, [esp + 0158h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 060h]
push offset aSS_1
push edx
call near ptr sscanf
lea eax, [esp + 0168h]
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push 0100h
lea ecx, [esp + 070h]
push ecx
push esi
mov dword ptr [ebp + 8], eax
call near ptr _Z8ReadLineiPci
lea edx, [ebp + 0Ch]
push edx
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 080h]
push offset aSF
push ecx
call near ptr sscanf
add esp, 03Ch
cmp edi, 06Ah
jl short loc_5c072a
push 0100h
lea edx, [esp + 050h]
push edx
push esi
call near ptr _Z8ReadLineiPci
lea eax, [ebp + 010h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 060h]
push offset aSF
push edx
call near ptr sscanf
push 0100h
lea eax, [esp + 06Ch]
push eax
push esi
call near ptr _Z8ReadLineiPci
lea ecx, [ebp + 014h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 07Ch]
push offset aSF
push eax
call near ptr sscanf
add esp, 038h
jmp short loc_5c0732
loc_5c072a:
xor eax, eax
mov dword ptr [ebp + 010h], eax
mov dword ptr [ebp + 014h], eax
loc_5c0732:
push 0100h
lea ecx, [esp + 050h]
push ecx
push esi
call near ptr _Z8ReadLineiPci
lea edx, [esp + 020h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 060h]
push offset aSD_0
push ecx
call near ptr sscanf
mov dl, byte ptr [esp + 030h]
push 0100h
lea eax, [esp + 06Ch]
push eax
push esi
mov byte ptr [ebp + 01Ah], dl
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 07Ch]
push offset aSF
push eax
call near ptr sscanf
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858fb4]
add esp, 038h
call near ptr __ftol2
cmp edi, 067h
mov word ptr [ebp + 018h], ax
jle short loc_5c07f9
push 0100h
lea ecx, [esp + 050h]
push ecx
push esi
call near ptr _Z8ReadLineiPci
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 058h]
push eax
lea ecx, [esp + 058h]
push ecx
lea edx, [esp + 058h]
push edx
lea eax, [esp + 03Ch]
push eax
lea ecx, [esp + 06Ch]
push offset aSFFFF
push ecx
call near ptr sscanf
mov edx, dword ptr [esp + 038h]
add esp, 028h
push edx
lea eax, [esp + 044h]
push eax
mov ecx, ebp
mov dword ptr [ebp + 020h], 0
call near ptr _ZN12FxSystemBP_c17SetBoundingSphereEP5RwV3df
loc_5c07f9:
push 0100h
lea ecx, [esp + 050h]
push ecx
push esi
call near ptr _Z8ReadLineiPci
lea edx, [esp + 020h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 060h]
push offset aSD_0
push ecx
call near ptr sscanf
mov al, byte ptr [esp + 030h]
movsx edx, al
add esp, 01Ch
push 4
shl edx, 2
push edx
mov ecx, offset unk_a9af2c
mov byte ptr [ebp + 01Bh], al
call near ptr _ZN14FxMemoryPool_c6GetMemEii
mov dword ptr [ebp + 01Ch], eax
mov al, byte ptr [ebp + 01Bh]
xor ebx, ebx
test al, al
jle near ptr loc_5c097a
lea eax, [esp + 01ECh]
mov dword ptr [esp + 010h], eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c0860:
push 0100h
lea ecx, [esp + 050h]
push ecx
push esi
call near ptr _Z8ReadLineiPci
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 05Ch]
push offset aS
push eax
call near ptr sscanf
add esp, 018h
mov edi, offset aFx_prim_emitte
lea esi, [esp + 020h]
mov ecx, 016h
xor edx, edx
repe cmpsb
jne near ptr loc_5c0951
push 040h
call near ptr _ZN13FxEmitterBP_cnwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 05F4h], 0
je short loc_5c08c5
mov ecx, eax
call near ptr _ZN13FxEmitterBP_cC2Ev
jmp short loc_5c08c7
loc_5c08c5:
xor eax, eax
loc_5c08c7:
mov ecx, dword ptr [ebp + 01Ch]
mov esi, dword ptr [esp + 0600h]
mov dword ptr [ecx + ebx*4], eax
mov edx, dword ptr [ebp + 01Ch]
mov eax, dword ptr [edx + ebx*4]
mov byte ptr [eax + 03Ch], 0
mov ecx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ecx + ebx*4]
push 0100h
lea eax, [esp + 050h]
push eax
push esi
mov dword ptr [esp + 0600h], 0FFFFFFFFh
mov byte ptr [edx + 03Dh], 0
call near ptr _Z8ReadLineiPci
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ecx + ebx*4]
mov edx, dword ptr [ecx]
add esp, 0Ch
push eax
mov eax, dword ptr [esp + 0608h]
push eax
push esi
call dword ptr [edx + 4]
mov ecx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [ecx + ebx*4]
push 04020h
call near ptr _ZN13FxEmitterBP_c15IsFxInfoPresentEi
mov edx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [edx + ebx*4]
mov byte ptr [ecx + 03Ch], al
mov edx, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [edx + ebx*4]
push 04008h
call near ptr _ZN13FxEmitterBP_c15IsFxInfoPresentEi
mov ecx, dword ptr [ebp + 01Ch]
mov edx, dword ptr [ecx + ebx*4]
mov byte ptr [edx + 03Dh], al
loc_5c0951:
mov edx, dword ptr [esp + 010h]
movsx eax, byte ptr [ebp + 01Bh]
mov esi, dword ptr [esp + 0600h]
inc ebx
add edx, 080h
cmp ebx, eax
mov dword ptr [esp + 010h], edx
jl near ptr loc_5c0860
mov edi, dword ptr [esp + 0604h]
loc_5c097a:
cmp edi, 06Ch
jl short loc_5c09ab
push 0100h
lea ecx, [esp + 050h]
push ecx
push esi
call near ptr _Z8ReadLineiPci
lea edx, [esp + 028h]
push edx
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 060h]
push offset aSD_0
push ecx
call near ptr sscanf
add esp, 01Ch
loc_5c09ab:
cmp edi, 06Dh
jl short loc_5c09df
push 0100h
lea edx, [esp + 050h]
push edx
push esi
call near ptr _Z8ReadLineiPci
lea eax, [esp + 0178h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 060h]
push offset aSS_1
push edx
call near ptr sscanf
add esp, 01Ch
loc_5c09df:
mov al, byte ptr [ebp + 01Bh]
xor esi, esi
test al, al
jle short loc_5c0a0c
lea ebx, [esp + 01ECh]
nop
loc_5c09f0:
mov eax, dword ptr [ebp + 01Ch]
mov ecx, dword ptr [eax + esi*4]
mov edx, dword ptr [ecx]
push edi
push ebx
call dword ptr [edx + 8]
movsx eax, byte ptr [ebp + 01Bh]
inc esi
add ebx, 080h
cmp esi, eax
jl short loc_5c09f0
loc_5c0a0c:
mov ecx, dword ptr [esp + 05ECh]
pop edi
pop esi
pop ebp
xor al, al
pop ebx
mov dword ptr fs:[0], ecx
add esp, 05E8h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
