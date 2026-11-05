.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts11ScriptSpaceE:byte
extern _ZN14CRunningScript20ReadArrayInformationEiPtPi:near
extern _ZN14CRunningScript25GetPointerToLocalVariableEj:near
extern _ZN14CRunningScript29GetPointerToLocalArrayElementEjth:near
extern strncpy:near
public _ZN14CRunningScript23ReadTextLabelFromScriptEPch
public loc_463d76
public loc_463d80
public loc_463d98
public loc_463dc5
public loc_463de1
public loc_463e20
public loc_463e45
public loc_463e71
public loc_463eb2
public loc_463ec0
public loc_463ee0
public loc_463efd
public loc_463f30
public loc_463f50
public loc_463f6d
public loc_463f85
public loc_463f90
public loc_463fa8
public loc_463fe0
public loc_464001
public loc_464016
public loc_46403a
public loc_46403c
public loc_46403d
public loc_46404a
public loc_46404c
public loc_464054
.text segment byte public use32 'CODE'
_ZN14CRunningScript23ReadTextLabelFromScriptEPch:
mov eax, dword ptr [ecx + 014h]
sub esp, 8
inc eax
push ebx
mov bl, byte ptr [eax - 1]
mov dword ptr [ecx + 014h], eax
movsx eax, bl
add eax, -9
cmp eax, 0Ah
db 0Fh,087h,0DFh,02h,00h,00h ; ja 0x46404c
push esi
push edi
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x464054]
dd offset loc_464054
loc_463d76:
mov esi, dword ptr [esp + 018h]
mov edi, 8
nop
loc_463d80:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
mov byte ptr [esi], dl
inc esi
dec edi
jne short loc_463d80
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463d98:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
mov ecx, dword ptr [esp + 018h]
movzx eax, dx
push 8
add eax, offset _ZN11CTheScripts11ScriptSpaceE
push eax
push ecx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463dc5:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
movzx edx, dx
push 8
add eax, 2
push edx
mov dword ptr [ecx + 014h], eax
call near ptr _ZN14CRunningScript25GetPointerToLocalVariableEj
jmp near ptr loc_46403c
loc_463de1:
lea edx, [esp + 010h]
push edx
lea eax, [esp + 010h]
push eax
push 1
call near ptr _ZN14CRunningScript20ReadArrayInformationEiPtPi
cmp bl, 0Ch
jne short loc_463e20
movzx ecx, word ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
lea eax, [ecx + edx*8 + _ZN11CTheScripts11ScriptSpaceE]
mov ecx, dword ptr [esp + 018h]
push 8
push eax
push ecx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463e20:
mov al, byte ptr [esp + 01Ch]
cmp al, 010h
jae short loc_463e45
movzx ecx, word ptr [esp + 0Ch]
movzx edx, al
mov eax, dword ptr [esp + 010h]
push edx
shl eax, 4
lea edx, [eax + ecx*1 + _ZN11CTheScripts11ScriptSpaceE]
push edx
jmp near ptr loc_46403d
loc_463e45:
movzx edx, word ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
shl ecx, 4
lea eax, [ecx + edx*1 + _ZN11CTheScripts11ScriptSpaceE]
mov ecx, dword ptr [esp + 018h]
push 010h
push eax
push ecx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463e71:
lea edx, [esp + 010h]
push edx
lea eax, [esp + 010h]
push eax
push 1
call near ptr _ZN14CRunningScript20ReadArrayInformationEiPtPi
cmp bl, 0Dh
movzx eax, word ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
jne short loc_463eb2
push 8
push 2
push edx
push eax
call near ptr _ZN14CRunningScript29GetPointerToLocalArrayElementEjth
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463eb2:
push 4
push edx
push eax
call near ptr _ZN14CRunningScript29GetPointerToLocalArrayElementEjth
jmp near ptr loc_464016
loc_463ec0:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
movsx ax, dl
movsx edi, ax
xor dl, dl
test edi, edi
mov dword ptr [esp + 010h], eax
jle short loc_463efd
xor eax, eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_463ee0:
mov esi, dword ptr [ecx + 014h]
mov bl, byte ptr [esi]
inc esi
mov dword ptr [ecx + 014h], esi
mov esi, dword ptr [esp + 018h]
inc dl
mov byte ptr [eax + esi*1], bl
movzx eax, dl
cmp eax, edi
jl short loc_463ee0
mov eax, dword ptr [esp + 010h]
loc_463efd:
mov cl, byte ptr [esp + 01Ch]
db 03Ah,0C1h ; cmp al, cl
jae near ptr loc_46404a
mov edx, dword ptr [esp + 018h]
sub cl, al
movzx ecx, cl
movzx edi, al
add edi, edx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463f30:
mov al, byte ptr [esp + 01Ch]
cmp al, 010h
jae short loc_463f85
xor dl, dl
test al, al
jbe short loc_463f6d
mov esi, dword ptr [esp + 018h]
movzx ebx, al
mov byte ptr [esp + 01Ch], bl
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_463f50:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
mov byte ptr [esi], dl
inc esi
dec ebx
jne short loc_463f50
mov al, byte ptr [esp + 01Ch]
cmp al, 010h
jae near ptr loc_46404a
mov dl, al
loc_463f6d:
mov esi, dword ptr [ecx + 014h]
mov al, 010h
sub al, dl
movzx edx, al
pop edi
add edx, esi
pop esi
mov dword ptr [ecx + 014h], edx
pop ebx
add esp, 8
ret 8
loc_463f85:
mov esi, dword ptr [esp + 018h]
mov edi, 010h
mov edi, edi
loc_463f90:
mov eax, dword ptr [ecx + 014h]
mov dl, byte ptr [eax]
inc eax
mov dword ptr [ecx + 014h], eax
mov byte ptr [esi], dl
inc esi
dec edi
jne short loc_463f90
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463fa8:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
add eax, 2
mov dword ptr [ecx + 014h], eax
mov al, byte ptr [esp + 01Ch]
cmp al, 010h
jae short loc_463fe0
movzx ecx, dx
mov edx, dword ptr [esp + 018h]
movzx eax, al
push eax
add ecx, offset _ZN11CTheScripts11ScriptSpaceE
push ecx
push edx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_463fe0:
mov ecx, dword ptr [esp + 018h]
movzx eax, dx
push 010h
add eax, offset _ZN11CTheScripts11ScriptSpaceE
push eax
push ecx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_464001:
mov eax, dword ptr [ecx + 014h]
mov dx, word ptr [eax]
movzx edx, dx
add eax, 2
push edx
mov dword ptr [ecx + 014h], eax
call near ptr _ZN14CRunningScript25GetPointerToLocalVariableEj
loc_464016:
mov cl, byte ptr [esp + 01Ch]
cmp cl, 010h
jae short loc_46403a
mov edx, dword ptr [esp + 018h]
movzx ecx, cl
push ecx
push eax
push edx
call near ptr strncpy
add esp, 0Ch
pop edi
pop esi
pop ebx
add esp, 8
ret 8
loc_46403a:
push 010h
loc_46403c:
push eax
loc_46403d:
mov eax, dword ptr [esp + 020h]
push eax
call near ptr strncpy
add esp, 0Ch
loc_46404a:
pop edi
pop esi
loc_46404c:
pop ebx
add esp, 8
ret 8
nop
loc_464054:
dd offset loc_463d76
dd offset loc_463d98
dd offset loc_463dc5
dd offset loc_463de1
dd offset loc_463e71
dd offset loc_463ec0
dd offset loc_463f30
dd offset loc_463fa8
dd offset loc_464001
dd offset loc_463de1
dd offset loc_463e71
.text ends
end
