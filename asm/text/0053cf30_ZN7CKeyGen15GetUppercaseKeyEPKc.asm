.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen8keyTableE:byte
extern _toupper:near
public _ZN7CKeyGen15GetUppercaseKeyEPKc
public loc_53cf40
public loc_53cf67
.text segment byte public use32 'CODE'
_ZN7CKeyGen15GetUppercaseKeyEPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov al, byte ptr [edi]
or esi, 0FFFFFFFFh
test al, al
je short loc_53cf67
nop
loc_53cf40:
movzx eax, al
push eax
call near ptr _toupper
xor eax, esi
and eax, 0FFh
mov ecx, dword ptr [eax*4 + _ZN7CKeyGen8keyTableE]
mov al, byte ptr [edi + 1]
shr esi, 8
add esp, 4
xor esi, ecx
inc edi
test al, al
jne short loc_53cf40
loc_53cf67:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
