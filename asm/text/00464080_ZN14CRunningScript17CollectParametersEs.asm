.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ScriptParams:byte
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript17CollectParametersEs
public loc_4640a0
public loc_4640bd
public loc_4640cf
public loc_4640eb
public loc_4640fa
public loc_464114
public loc_464127
public loc_46413b
public loc_464173
public loc_464185
public loc_464189
public loc_46419c
public loc_4641d0
public loc_4641f2
public loc_464208
public loc_46420c
public loc_46420e
public loc_464210
public loc_46421d
public loc_464224
.text segment byte public use32 'CODE'
_ZN14CRunningScript17CollectParametersEs:
mov ax, word ptr [esp + 4]
test ax, ax
push ebx
mov ebx, offset ScriptParams
db 0Fh,084h,089h,01h,00h,00h ; je 0x46421d
push ebp
push esi
push edi
movzx ebp, ax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4640a0:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
movsx eax, dl
dec eax
cmp eax, 7
db 0Fh,087h,05Ah,01h,00h,00h ; ja 0x464210
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x464224]
dd offset loc_464224
loc_4640bd:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax]
add eax, 4
mov dword ptr [ecx + 014h], eax
mov dword ptr [ebx], edx
jmp near ptr loc_464210
loc_4640cf:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
mov edx, dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ebx], edx
jmp near ptr loc_464210
loc_4640eb:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
loc_4640fa:
mov dl, byte ptr [ecx + 0DCh]
test dl, dl
je near ptr loc_464208
lea eax, [eax*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp near ptr loc_46420c
loc_464114:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
movsx edx, dl
inc eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ebx], edx
jmp near ptr loc_464210
loc_464127:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movsx eax, dx
jmp near ptr loc_46420e
loc_46413b:
mov eax, dword ptr [ecx + 014h]
mov di, word ptr [eax]
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_464173
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
movzx eax, di
mov edx, dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ebx], edx
jmp near ptr loc_464210
loc_464173:
cmp byte ptr [ecx + 0DCh], 0
je short loc_464185
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp short loc_464189
loc_464185:
lea edx, [ecx + edx*4 + 03Ch]
loc_464189:
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
mov edx, dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ebx], edx
jmp short loc_464210
loc_46419c:
mov eax, dword ptr [ecx + 014h]
mov di, word ptr [eax]
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_4641d0
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_4640fa
loc_4641d0:
cmp byte ptr [ecx + 0DCh], 0
je short loc_4641f2
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_4640fa
loc_4641f2:
lea edx, [ecx + edx*4 + 03Ch]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_4640fa
loc_464208:
lea eax, [ecx + eax*4 + 03Ch]
loc_46420c:
mov eax, dword ptr [eax]
loc_46420e:
mov dword ptr [ebx], eax
loc_464210:
add ebx, 4
dec ebp
db 0Fh,085h,086h,0FEh,0FFh,0FFh ; jne 0x4640a0
pop edi
pop esi
pop ebp
loc_46421d:
pop ebx
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_464224:
dd offset loc_4640bd
dd offset loc_4640cf
dd offset loc_4640eb
dd offset loc_464114
dd offset loc_464127
dd offset loc_4640bd
dd offset loc_46413b
dd offset loc_46419c
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
