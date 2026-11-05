.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eaf10:near
extern sub_5eb6f0:near
public sub_5ebb00
public loc_5ebb0e
public loc_5ebb13
public loc_5ebb23
public loc_5ebb28
public loc_5ebb2b
public loc_5ebb30
public loc_5ebb35
public loc_5ebb3a
public loc_5ebb3f
public loc_5ebb44
public loc_5ebb49
public loc_5ebb51
public loc_5ebb57
public loc_5ebb58
public loc_5ebb67
public loc_5ebb6c
public loc_5ebb78
.text segment byte public use32 'CODE'
sub_5ebb00:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_5ebb0e
cmp byte ptr [eax + 0Ch], 3
je short loc_5ebb13
loc_5ebb0e:
xor al, al
ret 8
loc_5ebb13:
movzx edx, byte ptr [eax + 034h]
cmp edx, 9
db 077h,04Bh ; ja 0x5ebb67
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x5ebb78]
dd offset loc_5ebb78
loc_5ebb23:
lea edx, [ecx + 010h]
jmp short loc_5ebb57
loc_5ebb28:
push ecx
jmp short loc_5ebb58
loc_5ebb2b:
lea edx, [ecx + 020h]
jmp short loc_5ebb57
loc_5ebb30:
lea edx, [ecx + 030h]
jmp short loc_5ebb57
loc_5ebb35:
lea edx, [ecx + 040h]
jmp short loc_5ebb57
loc_5ebb3a:
lea edx, [ecx + 050h]
jmp short loc_5ebb57
loc_5ebb3f:
lea edx, [ecx + 060h]
jmp short loc_5ebb57
loc_5ebb44:
lea edx, [ecx + 070h]
jmp short loc_5ebb57
loc_5ebb49:
lea edx, [ecx + 080h]
jmp short loc_5ebb57
loc_5ebb51:
lea edx, [ecx + 090h]
loc_5ebb57:
push edx
loc_5ebb58:
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr sub_5eb6f0
test eax, eax
jne short loc_5ebb6c
loc_5ebb67:
mov al, 1
ret 8
loc_5ebb6c:
mov ecx, eax
call near ptr sub_5eaf10
ret 8
mov edi, edi
loc_5ebb78:
dd offset loc_5ebb23
dd offset loc_5ebb28
dd offset loc_5ebb2b
dd offset loc_5ebb30
dd offset loc_5ebb35
dd offset loc_5ebb3a
dd offset loc_5ebb3f
dd offset loc_5ebb44
dd offset loc_5ebb49
dd offset loc_5ebb51
.text ends
end
