.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN11CTheScripts29EntitiesWaitingForScriptBrainE:byte
extern _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh:near
extern _ZN17CScriptsForBrains34IsObjectWithinBrainActivationRangeEP7CObjectRK7CVector:near
extern _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_964e08:byte
extern unk_a90cf2:byte
public _ZN11CTheScripts33ProcessWaitingForScriptBrainArrayEv
public loc_46cf50
public loc_46cf7f
public loc_46cfa5
public loc_46cfd4
public loc_46cfe6
public loc_46cffa
public loc_46d00e
public loc_46d029
public loc_46d036
public loc_46d03c
.text segment byte public use32 'CODE'
_ZN11CTheScripts33ProcessWaitingForScriptBrainArrayEv:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
mov ecx, eax
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
sub esp, 014h
test edx, edx
db 0Fh,084h,016h,01h,00h,00h ; je 0x46d036
push ebp
push esi
push edi
push eax
call near ptr _Z23FindPlayerCentreOfWorldi
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + 8]
add esp, 4
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov edi, offset _ZN11CTheScripts29EntitiesWaitingForScriptBrainE
mov ebp, 096h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_46cf50:
mov esi, dword ptr [edi]
test esi, esi
db 0Fh,084h,0CFh,00h,00h,00h ; je 0x46d029
movsx eax, word ptr [edi + 4]
lea eax, [eax + eax*4]
mov al, byte ptr [eax*4 + unk_a90cf2]
movsx ecx, al
cmp ecx, 4
mov byte ptr [esp + 0Ch], al
db 0Fh,087h,0B1h,00h,00h,00h ; ja 0x46d029
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x46d03c]
dd offset loc_46d03c
loc_46cf7f:
cmp al, 1
mov cl, byte ptr [esi + 0794h]
mov byte ptr [esp + 010h], cl
jne short loc_46cfa5
mov edx, dword ptr [esi + 0140h]
and edx, 0FFEFFFFFh
or edx, 0200000h
mov dword ptr [esi + 0140h], edx
loc_46cfa5:
movzx eax, cl
lea eax, [eax + eax*4]
movsx eax, word ptr [eax*4 + _ZN11CTheScripts16ScriptsForBrainsE]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_964e08], 1
jne short loc_46cfd4
mov edx, dword ptr [esp + 010h]
push 0
push esi
push edx
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh
jmp short loc_46d029
loc_46cfd4:
add eax, 06676h
push 4
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_46d029
loc_46cfe6:
mov eax, dword ptr [esi + 0140h]
shr eax, 014h
and eax, 3
dec eax
je short loc_46cffa
dec eax
jne short loc_46d029
jmp short loc_46d00e
loc_46cffa:
lea edx, [esp + 014h]
push edx
push esi
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains34IsObjectWithinBrainActivationRangeEP7CObjectRK7CVector
test al, al
je short loc_46d029
loc_46d00e:
mov eax, dword ptr [esp + 0Ch]
xor ecx, ecx
mov cl, byte ptr [esi + 0168h]
push 0
push eax
push esi
push ecx
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah
loc_46d029:
add edi, 8
dec ebp
db 0Fh,085h,01Dh,0FFh,0FFh,0FFh ; jne 0x46cf50
pop edi
pop esi
pop ebp
loc_46d036:
add esp, 014h
ret
mov edi, edi
loc_46d03c:
dd offset loc_46cf7f
dd offset loc_46cfe6
dd offset loc_46d029
dd offset loc_46cf7f
dd offset loc_46cfe6
.text ends
end
