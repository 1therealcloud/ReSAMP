.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN11CTheScripts36RemoveFromWaitingForScriptBrainArrayEP7CEntitys:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern _ZN7CObject25RemoveFromControlCodeListEv:near
extern _ZN9CColStore9RemoveRefEi:near
extern _ZN9CPathFind20SetLinksBridgeLightsEffffb:near
extern _ZN9CPhysicalD2Ev:near
extern _ZN9CTxdStore9RemoveRefEi:near
extern _ZTV7CObject:byte
extern _eh_handler_59f660:near
extern _miTraincross1:byte
extern unk_858ccc:byte
public _ZN7CObjectD2Ev
public loc_59f6e5
public loc_59f709
public loc_59f759
public loc_59f772
public loc_59f78c
public loc_59f7b4
public loc_59f7b7
public loc_59f811
public loc_59f820
.text segment byte public use32 'CODE'
_ZN7CObjectD2Ev:
push -1
push offset _eh_handler_59f660
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV7CObject
test dword ptr [esi + 0140h], 0300000h
mov dword ptr [esp + 020h], 0
je short loc_59f6e5
movsx eax, word ptr [esi + 0168h]
lea eax, [eax + eax*4]
movsx eax, word ptr [eax*4 + _ZN11CTheScripts16ScriptsForBrainsE]
add eax, 06676h
push eax
call near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
mov edi, dword ptr [esi + 0140h]
xor ecx, ecx
mov cx, word ptr [esi + 0168h]
and edi, 0FFCFFFFFh
mov dword ptr [esi + 0140h], edi
push ecx
push esi
call near ptr _ZN11CTheScripts36RemoveFromWaitingForScriptBrainArrayEP7CEntitys
add esp, 0Ch
mov word ptr [esi + 0168h], 0FFFFh
loc_59f6e5:
test byte ptr [esi + 0142h], 1
je short loc_59f709
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
movzx eax, byte ptr [eax + 028h]
push eax
call near ptr _ZN9CColStore9RemoveRefEi
add esp, 4
loc_59f709:
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 013E22CBDh
imul ecx
mov eax, dword ptr [edi + 4]
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
movzx ecx, byte ptr [eax + edx*1]
shl edx, 8
add ecx, edx
push ecx
push 3
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov ax, word ptr [esi + 014Ah]
add esp, 8
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_59f759
movsx edx, ax
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
loc_59f759:
mov ax, word ptr [esi + 016Ah]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_59f772
movsx eax, ax
push eax
call near ptr _ZN9CTxdStore9RemoveRefEi
add esp, 4
loc_59f772:
cmp byte ptr [esi + 013Ch], 3
jne short loc_59f78c
cmp word ptr ds:[_ZN7CObject14nNoTempObjectsE], 0
jbe short loc_59f78c
dec word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_59f78c:
mov ecx, esi
call near ptr _ZN7CObject25RemoveFromControlCodeListEv
movsx ecx, word ptr [esi + 022h]
movzx edx, word ptr ds:[_miTraincross1]
cmp ecx, edx
jne short loc_59f811
mov eax, dword ptr [esi + 0170h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_59f7b4
lea eax, [ecx + 030h]
jmp short loc_59f7b7
loc_59f7b4:
add eax, 4
loc_59f7b7:
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], edx
fld dword ptr [esp + 010h]
fadd dword ptr ds:[unk_858ccc]
push 0
sub esp, 010h
mov dword ptr [esp + 020h], ecx
fstp dword ptr [esp + 0Ch]
mov ecx, offset ThePaths
fld dword ptr [esp + 024h]
mov dword ptr [esp + 028h], eax
fsub dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858ccc]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 020h]
fsub dword ptr ds:[unk_858ccc]
fstp dword ptr [esp]
call near ptr _ZN9CPathFind20SetLinksBridgeLightsEffffb
loc_59f811:
mov ecx, dword ptr [esi + 0164h]
test ecx, ecx
je short loc_59f820
call near ptr _ZN5CFire10ExtinguishEv
loc_59f820:
mov ecx, esi
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN9CPhysicalD2Ev
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
.text ends
end
