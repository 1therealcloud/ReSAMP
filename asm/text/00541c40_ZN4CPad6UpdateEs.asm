.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CControllerState13CheckForInputEv:near
extern _ZN16CControllerState5ClearEv:near
extern _ZN4CPad28ReconcileTwoControllersInputERK16CControllerStateS2_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN4CPad6UpdateEs
public loc_541cc7
public loc_541ce2
public loc_541cff
public loc_541d09
public loc_541d13
public loc_541d1d
public loc_541d1f
public loc_541d35
public loc_541d54
public loc_541d60
.text segment byte public use32 'CODE'
_ZN4CPad6UpdateEs:
sub esp, 030h
push ebx
push ebp
mov ebx, ecx
push esi
push edi
lea ebp, [ebx + 0A8h]
push ebp
lea eax, [ebx + 078h]
push eax
lea edi, [ebx + 030h]
mov ecx, 0Ch
mov esi, ebx
lea eax, [esp + 018h]
rep movsd
push eax
mov ecx, ebx
call near ptr _ZN4CPad28ReconcileTwoControllersInputERK16CControllerStateS2_
mov esi, eax
push ebx
mov ecx, 0Ch
mov edi, ebx
rep movsd
lea eax, [ebx + 0D8h]
push eax
lea ecx, [esp + 018h]
push ecx
mov ecx, ebx
call near ptr _ZN4CPad28ReconcileTwoControllersInputERK16CControllerStateS2_
mov esi, eax
mov ecx, 0Ch
mov edi, ebx
rep movsd
mov ecx, ebp
call near ptr _ZN16CControllerState5ClearEv
lea ecx, [ebx + 078h]
call near ptr _ZN16CControllerState5ClearEv
lea ecx, [ebx + 0D8h]
call near ptr _ZN16CControllerState5ClearEv
mov ecx, ebx
call near ptr _ZN16CControllerState13CheckForInputEv
test al, al
je short loc_541cc7
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebx + 0120h], edx
loc_541cc7:
mov dl, byte ptr [ebx + 0116h]
inc dl
mov al, dl
cmp al, 5
mov byte ptr [ebx + 0116h], dl
jb short loc_541ce2
mov byte ptr [ebx + 0116h], 0
loc_541ce2:
cmp word ptr [ebx + 010Eh], 0
db 075h,031h ; jne 0x541d1d
movzx eax, word ptr [ebx + 010Ah]
cmp eax, 3
db 077h,025h ; ja 0x541d1d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x541d60]
dd offset loc_541d60
loc_541cff:
cmp word ptr [ebx + 024h], 0
setne al
jmp short loc_541d1f
loc_541d09:
cmp word ptr [ebx + 8], 0
setne al
jmp short loc_541d1f
loc_541d13:
cmp word ptr [ebx + 0Ch], 0
setne al
jmp short loc_541d1f
loc_541d1d:
xor al, al
loc_541d1f:
movzx ecx, byte ptr [ebx + 0116h]
mov byte ptr [ecx + ebx*1 + 0111h], al
lea eax, [ebx + 072h]
mov ecx, 9
loc_541d35:
mov dx, word ptr [eax - 2]
mov word ptr [eax], dx
add eax, -2
dec ecx
jne short loc_541d35
mov al, byte ptr [ebx + 0117h]
test al, al
je short loc_541d54
dec al
mov byte ptr [ebx + 0117h], al
loc_541d54:
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
mov edi, edi
loc_541d60:
dd offset loc_541cff
dd offset loc_541d09
dd offset loc_541d13
dd offset loc_541cff
.text ends
end
