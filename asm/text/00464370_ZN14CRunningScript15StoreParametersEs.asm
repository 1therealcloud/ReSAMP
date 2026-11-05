.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ScriptParams:byte
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN11CTheScripts31LocalVariablesForCurrentMissionE:byte
public _ZN14CRunningScript15StoreParametersEs
public loc_464390
public loc_4643af
public loc_4643cb
public loc_4643da
public loc_4643f4
public loc_46442c
public loc_46443e
public loc_464442
public loc_464455
public loc_464489
public loc_4644ab
public loc_4644c1
public loc_4644c5
public loc_4644c9
public loc_4644d7
public loc_4644dc
.text segment byte public use32 'CODE'
_ZN14CRunningScript15StoreParametersEs:
mov ax, word ptr [esp + 4]
test ax, ax
db 0Fh,08Eh,059h,01h,00h,00h ; jle 0x4644d7
push ebx
push ebp
push esi
push edi
mov ebx, offset ScriptParams
movzx ebp, ax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_464390:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
movsx eax, dl
add eax, -2
cmp eax, 6
db 0Fh,087h,021h,01h,00h,00h ; ja 0x4644c9
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4644dc]
dd offset loc_4644dc
loc_4643af:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
mov edx, dword ptr [ebx]
mov dword ptr [eax + _ZN11CTheScripts11ScriptSpaceE], edx
jmp near ptr loc_4644c9
loc_4643cb:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
movzx eax, dx
loc_4643da:
mov dl, byte ptr [ecx + 0DCh]
test dl, dl
je near ptr loc_4644c1
lea eax, [eax*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp near ptr loc_4644c5
loc_4643f4:
mov eax, dword ptr [ecx + 014h]
mov di, word ptr [eax]
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_46442c
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
mov esi, dword ptr [ebx]
movzx eax, di
mov dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE], esi
jmp near ptr loc_4644c9
loc_46442c:
cmp byte ptr [ecx + 0DCh], 0
je short loc_46443e
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
jmp short loc_464442
loc_46443e:
lea edx, [ecx + edx*4 + 03Ch]
loc_464442:
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
mov esi, dword ptr [ebx]
movzx eax, di
mov dword ptr [eax + edx*4 + _ZN11CTheScripts11ScriptSpaceE], esi
jmp short loc_4644c9
loc_464455:
mov eax, dword ptr [ecx + 014h]
mov di, word ptr [eax]
mov si, word ptr [eax + 2]
add eax, 2
mov dx, word ptr [eax + 2]
add eax, 2
add eax, 2
test dh, dh
movzx edx, si
jns short loc_464489
mov edx, dword ptr [edx + _ZN11CTheScripts11ScriptSpaceE]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_4643da
loc_464489:
cmp byte ptr [ecx + 0DCh], 0
je short loc_4644ab
lea edx, [edx*4 + _ZN11CTheScripts31LocalVariablesForCurrentMissionE]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_4643da
loc_4644ab:
lea edx, [ecx + edx*4 + 03Ch]
mov edx, dword ptr [edx]
mov dword ptr [ecx + 014h], eax
movzx eax, di
movzx edx, dx
add eax, edx
jmp near ptr loc_4643da
loc_4644c1:
lea eax, [ecx + eax*4 + 03Ch]
loc_4644c5:
mov edx, dword ptr [ebx]
mov dword ptr [eax], edx
loc_4644c9:
add ebx, 4
dec ebp
db 0Fh,085h,0BDh,0FEh,0FFh,0FFh ; jne 0x464390
pop edi
pop esi
pop ebp
pop ebx
loc_4644d7:
ret 4
mov edi, edi
loc_4644dc:
dd offset loc_4643af
dd offset loc_4643cb
dd offset loc_4644c9
dd offset loc_4644c9
dd offset loc_4644c9
dd offset loc_4643f4
dd offset loc_464455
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
