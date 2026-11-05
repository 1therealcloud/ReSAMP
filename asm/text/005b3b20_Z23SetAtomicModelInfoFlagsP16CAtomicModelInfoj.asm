.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj:near
public _Z23SetAtomicModelInfoFlagsP16CAtomicModelInfoj
public loc_5b3b3e
public loc_5b3b42
public loc_5b3b5b
public loc_5b3b76
public loc_5b3b8f
public loc_5b3baa
public loc_5b3bc3
public loc_5b3bcd
public loc_5b3bd1
public loc_5b3bef
public loc_5b3c0b
public loc_5b3c2a
.text segment byte public use32 'CODE'
_Z23SetAtomicModelInfoFlagsP16CAtomicModelInfoj:
mov edx, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebx
push edx
call near ptr _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj
add esp, 8
test bl, 1
je short loc_5b3b3e
or byte ptr [edx + 013h], 1
jmp short loc_5b3b42
loc_5b3b3e:
and byte ptr [edx + 013h], 0FEh
loc_5b3b42:
test bh, 2
je short loc_5b3b5b
xor eax, eax
mov ax, word ptr [edx + 012h]
and eax, 0A7FFh
or eax, 02000h
mov word ptr [edx + 012h], ax
loc_5b3b5b:
test bh, 4
je short loc_5b3b76
xor ecx, ecx
mov cx, word ptr [edx + 012h]
and ecx, 0AFFFh
or ecx, 02800h
mov word ptr [edx + 012h], cx
loc_5b3b76:
test bh, 8
je short loc_5b3b8f
xor eax, eax
mov ax, word ptr [edx + 012h]
and eax, 0BFFFh
or eax, 03800h
mov word ptr [edx + 012h], ax
loc_5b3b8f:
test bh, 020h
je short loc_5b3baa
xor ecx, ecx
mov cx, word ptr [edx + 012h]
and ecx, 08FFFh
or ecx, 0800h
mov word ptr [edx + 012h], cx
loc_5b3baa:
test bh, 040h
je short loc_5b3bc3
xor eax, eax
mov ax, word ptr [edx + 012h]
and eax, 097FFh
or eax, 01000h
mov word ptr [edx + 012h], ax
loc_5b3bc3:
test bh, bh
jns short loc_5b3bcd
or byte ptr [edx + 013h], 4
jmp short loc_5b3bd1
loc_5b3bcd:
and byte ptr [edx + 013h], 0FBh
loc_5b3bd1:
test ebx, 0100000h
je short loc_5b3bef
xor ecx, ecx
mov cx, word ptr [edx + 012h]
and ecx, 0B7FFh
or ecx, 03000h
mov word ptr [edx + 012h], cx
loc_5b3bef:
test ebx, 0400000h
je short loc_5b3c0b
xor eax, eax
mov ax, word ptr [edx + 012h]
and eax, 0DFFFh
or eax, 05800h
mov word ptr [edx + 012h], ax
loc_5b3c0b:
test ebx, 080000h
pop ebx
je short loc_5b3c2a
xor ecx, ecx
mov cx, word ptr [edx + 012h]
and ecx, 0D7FFh
or ecx, 05000h
mov word ptr [edx + 012h], cx
loc_5b3c2a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
