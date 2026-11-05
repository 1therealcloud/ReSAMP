.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CTheScripts31AddToWaitingForScriptBrainArrayEP7CEntitys:near
extern _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh:near
extern unk_964e08:byte
public _ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah
public loc_46cdb8
public loc_46cdd6
public loc_46cde6
public loc_46ce20
public loc_46ce38
public loc_46ce60
public loc_46ce80
public loc_46ceaf
public loc_46ceb8
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains36StartOrRequestNewStreamedScriptBrainEhP7CEntityah:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, ecx
mov cl, byte ptr [esp + 01Ch]
test cl, cl
db 074h,051h ; je 0x46cde6
movzx eax, bl
lea eax, [eax + eax*4]
mov dl, byte ptr [edi + eax*4 + 4]
test dl, dl
db 0Fh,084h,08h,01h,00h,00h ; je 0x46ceaf
movsx eax, byte ptr [esp + 018h]
cmp eax, 4
db 077h,035h ; ja 0x46cde6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x46ceb8]
dd offset loc_46ceb8
loc_46cdb8:
mov eax, dword ptr [esi + 0474h]
test eax, 0800000h
jne near ptr loc_46ceaf
test eax, 01000000h
je short loc_46cde6
pop edi
pop esi
pop ebx
ret 010h
loc_46cdd6:
test dword ptr [esi + 0140h], 0300000h
jne near ptr loc_46ceaf
loc_46cde6:
cmp byte ptr [esp + 018h], 1
jne short loc_46ce38
test cl, cl
je short loc_46ce20
mov ecx, dword ptr [esi + 0140h]
movzx ax, bl
and ecx, 0FFDFFFFFh
or ecx, 0100000h
mov word ptr [esi + 0168h], ax
mov dword ptr [esi + 0140h], ecx
push eax
push esi
call near ptr _ZN11CTheScripts31AddToWaitingForScriptBrainArrayEP7CEntitys
add esp, 8
jmp short loc_46ce38
loc_46ce20:
mov edx, dword ptr [esi + 0140h]
and edx, 0FFEFFFFFh
or edx, 0200000h
mov dword ptr [esi + 0140h], edx
loc_46ce38:
movzx eax, bl
lea eax, [eax + eax*4]
movsx eax, word ptr [edi + eax*4]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_964e08], 1
jne short loc_46ce60
push 0
push esi
push ebx
mov ecx, edi
call near ptr _ZN17CScriptsForBrains27StartNewStreamedScriptBrainEhP7CEntityh
pop edi
pop esi
pop ebx
ret 010h
loc_46ce60:
add eax, 06676h
push 4
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov al, byte ptr [esp + 020h]
add esp, 8
test al, al
je short loc_46ce80
cmp al, 2
jle short loc_46ceaf
cmp al, 4
jg short loc_46ceaf
loc_46ce80:
mov al, byte ptr [esp + 01Ch]
test al, al
je short loc_46ceaf
mov edi, dword ptr [esi + 0474h]
movzx ax, bl
or edi, 01000000h
mov word ptr [esi + 0794h], ax
mov dword ptr [esi + 0474h], edi
push eax
push esi
call near ptr _ZN11CTheScripts31AddToWaitingForScriptBrainArrayEP7CEntitys
add esp, 8
loc_46ceaf:
pop edi
pop esi
pop ebx
ret 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_46ceb8:
dd offset loc_46cdb8
dd offset loc_46cdd6
dd offset loc_46cde6
dd offset loc_46cdb8
dd offset loc_46cdd6
nop
nop
nop
nop
.text ends
end
