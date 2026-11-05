.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN8CPedType23GetPedTypeAcquaintancesEi:near
extern _eh_handler_445c30:near
extern sub_673d00:near
public _ZN9CGangWars23ReleasePedsInAttackWaveEbb
public loc_445c7a
public loc_445c82
public loc_445ca0
public loc_445d9b
public loc_445d9f
public loc_445dfc
public loc_445e0b
.text segment byte public use32 'CODE'
_ZN9CGangWars23ReleasePedsInAttackWaveEbb:
push -1
push offset _eh_handler_445c30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
mov ecx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push edi
mov edi, dword ptr [ecx + 8]
xor eax, eax
test edi, edi
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 0Ch], ecx
je near ptr loc_445e0b
push ebx
mov bl, byte ptr [esp + 044h]
push ebp
mov eax, edi
push esi
imul eax, eax, 07C4h
mov ebp, 0FFFFDFFFh
jmp short loc_445c82
loc_445c7a:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
loc_445c82:
mov edx, dword ptr [ecx + 4]
dec edi
sub eax, 07C4h
test byte ptr [edx + edi*1], 080h
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 01Ch], eax
je short loc_445ca0
xor esi, esi
jmp near ptr loc_445d9f
loc_445ca0:
mov esi, dword ptr [ecx]
add esi, eax
je near ptr loc_445d9f
mov eax, dword ptr [esi + 0474h]
test ah, 010h
je near ptr loc_445d9f
and eax, 0FFFFEFFFh
push 1
mov ecx, esi
mov dword ptr [esi + 0474h], eax
call near ptr _ZN4CPed16SetCharCreatedByEh
inc dword ptr [esp + 010h]
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [edx + ecx*1]
shl edx, 8
add eax, edx
push eax
push 2
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov ecx, dword ptr [esi + 0474h]
and ecx, ebp
add esp, 8
test bl, bl
mov dword ptr [esi + 0474h], ecx
je near ptr loc_445d9b
push esi
call near ptr sub_673d00
add esp, 4
push 0
push eax
push 3
lea ecx, [esp + 02Ch]
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 024h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 048h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi + 0598h]
push eax
call near ptr _ZN8CPedType23GetPedTypeAcquaintancesEi
mov edx, dword ptr [eax]
mov dword ptr [esi + 04E0h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 04E4h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esi + 04E8h], edx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 04ECh], ecx
mov edx, dword ptr [eax + 010h]
add esp, 4
lea ecx, [esp + 020h]
mov dword ptr [esi + 04F0h], edx
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandD2Ev
loc_445d9b:
mov edi, dword ptr [esp + 014h]
loc_445d9f:
mov al, byte ptr [esp + 048h]
test al, al
je short loc_445dfc
test esi, esi
je short loc_445dfc
mov eax, dword ptr [esi + 0474h]
test ah, 020h
je short loc_445dfc
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [eax]
mov ecx, esi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
sar edx, 9
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov ecx, dword ptr [eax + 4]
movzx eax, byte ptr [edx + ecx*1]
shl edx, 8
add eax, edx
push eax
push 2
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov eax, dword ptr [esi + 0474h]
add esp, 8
and eax, ebp
mov dword ptr [esi + 0474h], eax
loc_445dfc:
test edi, edi
jne near ptr loc_445c7a
mov eax, dword ptr [esp + 010h]
pop esi
pop ebp
pop ebx
loc_445e0b:
mov ecx, dword ptr [esp + 02Ch]
pop edi
mov dword ptr fs:[0], ecx
add esp, 034h
ret
db 090h,090h,090h,090h,090h
.text ends
end
