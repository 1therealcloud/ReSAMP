.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN11CTheScripts14MissionCleanUpE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN9CColStore11ms_pColPoolE:byte
extern _ZN9CColStore12ms_pQuadTreeE:byte
extern g_blendDist_:byte
extern sub_4103d0:near
extern sub_410470:near
extern sub_4104e0:near
extern sub_5529f0:near
extern unk_965554:byte
extern unk_965558:byte
extern unk_965580:byte
extern unk_a90854:byte
public _ZN9CColStore13LoadCollisionE7CVectorb
public loc_4108d1
public loc_4108eb
public loc_4108ed
public loc_410917
public loc_41091c
public loc_41093f
public loc_410950
public loc_41098e
public loc_4109c5
public loc_4109c7
public loc_4109e9
public loc_4109ed
public loc_4109f0
public loc_410a1e
public loc_410a40
public loc_410a84
public loc_410a9c
public loc_410aa0
public loc_410abe
.text segment byte public use32 'CODE'
_ZN9CColStore13LoadCollisionE7CVectorb:
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
sub esp, 0Ch
test al, al
jne near ptr loc_410abe
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_4108d1
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_4108d1
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_4108d1
add eax, 044h
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr ds:[g_blendDist_]
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], eax
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 4]
fmul dword ptr ds:[g_blendDist_]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
loc_4108d1:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
add esp, 4
test eax, eax
je short loc_4108eb
movzx eax, byte ptr [eax + 02Fh]
jmp short loc_4108ed
loc_4108eb:
mov eax, ecx
loc_4108ed:
mov edx, dword ptr [esp + 014h]
cmp eax, ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr ds:[unk_965554], eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE]
mov dword ptr [esp + 4], edx
db 08Dh,044h,024h,00h ; lea eax, [esp]
jne short loc_410917
push offset sub_4103d0
jmp short loc_41091c
loc_410917:
push offset sub_410470
loc_41091c:
push eax
call near ptr sub_5529f0
mov al, byte ptr ds:[unk_965558]
test al, al
je short loc_41093f
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
push ecx
push offset unk_965580
call near ptr sub_4104e0
add esp, 8
loc_41093f:
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
xor esi, esi
loc_410950:
mov al, byte ptr [esi + _ZN11CTheScripts14MissionCleanUpE]
cmp al, 1
jne short loc_41098e
mov ecx, dword ptr [esi + unk_a90854]
mov ebp, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + ebp*1], cl
jne near ptr loc_410a1e
mov ebp, dword ptr [edx]
imul eax, eax, 0A18h
add eax, ebp
test eax, eax
je near ptr loc_410a1e
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 028h
jmp short loc_4109c5
loc_41098e:
cmp al, 2
jne near ptr loc_410a1e
mov ecx, dword ptr [esi + unk_a90854]
mov ebp, dword ptr [edi + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + ebp*1], cl
jne short loc_4109e9
mov ecx, dword ptr [edi]
imul eax, eax, 07C4h
add eax, ecx
test eax, eax
je short loc_410a1e
mov ecx, dword ptr [eax + 0530h]
cmp ecx, 036h
je short loc_410a1e
cmp ecx, 037h
loc_4109c5:
je short loc_410a1e
loc_4109c7:
test eax, eax
je short loc_410a1e
mov ecx, dword ptr [eax + 040h]
test ch, 060h
jne short loc_410a1e
movzx edx, byte ptr [eax + 02Fh]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
mov dword ptr ds:[unk_965554], edx
je short loc_4109ed
lea eax, [ecx + 030h]
jmp short loc_4109f0
loc_4109e9:
xor eax, eax
jmp short loc_4109c7
loc_4109ed:
add eax, 4
loc_4109f0:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr ds:[_ZN9CColStore12ms_pQuadTreeE]
push offset sub_410470
lea eax, [esp + 010h]
push eax
mov dword ptr [esp + 018h], edx
call near ptr sub_5529f0
mov edx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
loc_410a1e:
add esi, 8
cmp esi, 0258h
jl near ptr loc_410950
mov edi, 1
mov ebp, 02Ch
jmp short loc_410a40
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_410a40:
mov eax, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_410aa0
mov edx, dword ptr [eax]
lea esi, [edx + ebp*1]
test esi, esi
je short loc_410aa0
mov al, byte ptr [esi + 029h]
test al, al
jne short loc_410a84
mov al, byte ptr [esi + 02Ah]
test al, al
jne short loc_410a84
cmp word ptr [esi + 026h], 0
jg short loc_410a84
mov al, byte ptr [esi + 028h]
test al, al
je short loc_410aa0
lea eax, [edi + 061A8h]
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
jmp short loc_410aa0
loc_410a84:
mov al, byte ptr [esi + 028h]
test al, al
jne short loc_410a9c
lea ecx, [edi + 061A8h]
push 018h
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_410a9c:
mov byte ptr [esi + 029h], 0
loc_410aa0:
add ebp, 02Ch
inc edi
cmp ebp, 02BD4h
jl short loc_410a40
mov al, byte ptr [esp + 028h]
test al, al
pop edi
pop esi
pop ebp
jne short loc_410abe
mov byte ptr ds:[unk_965558], 0
loc_410abe:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
