.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts15StreamedScriptsE:byte
extern _ZN11CTheScripts36RemoveFromWaitingForScriptBrainArrayEP7CEntitys:near
extern _ZN16CStreamedScripts22StartNewStreamedScriptEi:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
public _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh
public loc_46b2ab
public loc_46b2f6
public loc_46b32a
public loc_46b364
public loc_46b365
public loc_46b36c
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh:
movzx eax, byte ptr [esp + 4]
push ebx
push esi
lea eax, [eax + eax*4]
lea esi, [ecx + eax*4]
movsx ecx, word ptr [esi]
push ecx
mov ecx, offset _ZN11CTheScripts15StreamedScriptsE
call near ptr _ZN16CStreamedScripts22StartNewStreamedScriptEi
mov dl, byte ptr [esi + 2]
mov ebx, eax
mov byte ptr [ebx + 0C9h], dl
movsx eax, byte ptr [esi + 2]
cmp eax, 5
db 0Fh,087h,0C2h,00h,00h,00h ; ja 0x46b365
push edi
db 0FFh,024h,085h,06Ch,0B3h,046h,00h ; jmp dword ptr [eax*4 + 0x46b36c]
loc_46b2ab:
mov edi, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [ebp]
mov ecx, edi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov ecx, dword ptr [ebp + 4]
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
mov dword ptr [ebx + 03Ch], eax
or dword ptr [edi + 0474h], 0800000h
cmp byte ptr [esi + 2], 5
pop ebp
jne short loc_46b2f6
movzx ecx, byte ptr [esp + 018h]
mov dword ptr [ebx + 040h], ecx
loc_46b2f6:
mov ebx, dword ptr [edi + 0474h]
xor edx, edx
mov dx, word ptr [edi + 0794h]
and ebx, 0FEFFFFFFh
mov dword ptr [edi + 0474h], ebx
push edx
push edi
call near ptr _ZN11CTheScripts36RemoveFromWaitingForScriptBrainArrayEP7CEntitys
add esp, 8
mov word ptr [edi + 0794h], 0FFFFh
pop edi
pop esi
pop ebx
ret 0Ch
loc_46b32a:
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [edi]
mov ecx, esi
sub ecx, eax
mov eax, 013E22CBDh
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
mov dword ptr [ebx + 03Ch], eax
or dword ptr [esi + 0140h], 0300000h
loc_46b364:
pop edi
loc_46b365:
pop esi
pop ebx
ret 0Ch
db 08Bh,0FFh
loc_46b36c:
dd offset loc_46b2ab
db 02Ah,0B3h,046h,00h,064h,0B3h,046h,00h,0ABh,0B2h,046h,00h,02Ah,0B3h,046h,00h
db 0ABh,0B2h,046h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
