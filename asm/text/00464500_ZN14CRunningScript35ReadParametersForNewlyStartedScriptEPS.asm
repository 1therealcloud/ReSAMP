.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript35ReadParametersForNewlyStartedScriptEPS_
public loc_464520
public loc_464534
public loc_464546
public loc_464562
public loc_464571
public loc_46458b
public loc_46459e
public loc_4645b2
public loc_4645ea
public loc_4645fc
public loc_464600
public loc_464613
public loc_464647
public loc_464669
public loc_46467f
public loc_464683
public loc_464685
public loc_464687
public loc_46469f
public loc_4646a4
.text segment byte public use32 'CODE'
_ZN14CRunningScript35ReadParametersForNewlyStartedScriptEPS_:
mov edx, dword ptr [ecx + 014h]
mov al, byte ptr [edx]
push ebx
mov ebx, dword ptr [esp + 8]
add ebx, 03Ch
inc edx
test al, al
mov dword ptr [ecx + 014h], edx
db 0Fh,084h,086h,01h,00h,00h ; je 0x46469f
push esi
push edi
jmp short loc_464520
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_464520:
movsx eax, al
dec eax
cmp eax, 7
db 0Fh,087h,05Ah,01h,00h,00h ; ja 0x464687
db 0FFh,024h,085h,0A4h,046h,046h,00h ; jmp dword ptr [eax*4 + 0x4646a4]
loc_464534:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax]
add eax, 4
mov dword ptr [ecx + 014h], eax
mov dword ptr [ebx], edx
jmp near ptr loc_464687
loc_464546:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
mov edx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ebx], edx
jmp near ptr loc_464687
loc_464562:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
loc_464571:
mov dl, byte ptr [ecx + 0DCh]
test dl, dl
je near ptr loc_46467f
lea eax, [eax*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp near ptr loc_464683
loc_46458b:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
movsx edx, dl
inc eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ebx], edx
jmp near ptr loc_464687
loc_46459e:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movsx eax, dx
jmp near ptr loc_464685
loc_4645b2:
mov eax, dword ptr [ecx + 014h]
mov di, word ptr [eax]
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_4645ea
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
movzx eax, di
mov edx, dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ebx], edx
jmp near ptr loc_464687
loc_4645ea:
cmp byte ptr [ecx + 0DCh], 0
je short loc_4645fc
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp short loc_464600
loc_4645fc:
lea edx, [ecx + edx*4 + 03Ch]
loc_464600:
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
mov edx, dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ebx], edx
jmp short loc_464687
loc_464613:
mov eax, dword ptr [ecx + 014h]
mov di, word ptr [eax]
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_464647
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_464571
loc_464647:
cmp byte ptr [ecx + 0DCh], 0
je short loc_464669
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_464571
loc_464669:
lea edx, [ecx + edx*4 + 03Ch]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_464571
loc_46467f:
lea eax, [ecx + eax*4 + 03Ch]
loc_464683:
mov eax, dword ptr [eax]
loc_464685:
mov dword ptr [ebx], eax
loc_464687:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
add ebx, 4
inc eax
test dl, dl
mov dword ptr [ecx + 014h], eax
mov al, dl
db 0Fh,085h,083h,0FEh,0FFh,0FFh ; jne 0x464520
pop edi
pop esi
loc_46469f:
pop ebx
ret 4
db 090h
loc_4646a4:
dd offset loc_464534
db 046h,045h,046h,00h,062h,045h,046h,00h,08Bh,045h,046h,00h,09Eh,045h,046h,00h
db 034h,045h,046h,00h,0B2h,045h,046h,00h,013h,046h,046h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
