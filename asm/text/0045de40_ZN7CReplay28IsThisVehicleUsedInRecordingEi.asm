.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay16FindSizeOfPacketEh:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb7c:byte
public _ZN7CReplay28IsThisVehicleUsedInRecordingEi
public loc_45de50
public loc_45de64
public loc_45de7b
public loc_45de82
public loc_45de8d
public loc_45de91
public loc_45dea6
public loc_45debc
public loc_45dec4
public loc_45ded0
.text segment byte public use32 'CODE'
_ZN7CReplay28IsThisVehicleUsedInRecordingEi:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor ebp, ebp
mov ecx, offset _ZN7CReplay7BuffersE
nop
loc_45de50:
mov al, byte ptr [ebp + unk_97fb7c]
test al, al
db 074h,04Ch ; je 0x45dea6
mov al, byte ptr [ecx]
xor edx, edx
test al, al
db 074h,044h ; je 0x45dea6
mov esi, ecx
loc_45de64:
movzx ebx, al
dec ebx
cmp ebx, 011h
db 077h,024h ; ja 0x45de91
db 0Fh,0B6h,09Bh ; movzx ebx, byte ptr [ebx + 0x45ded0]
dd offset loc_45ded0
db 0FFh,024h,09Dh,0C4h,0DEh,045h,00h ; jmp dword ptr [ebx*4 + 0x45dec4]
loc_45de7b:
movzx esi, byte ptr [ecx + edx*1 + 1]
jmp short loc_45de8d
loc_45de82:
mov bl, byte ptr [esi + 3]
test bl, bl
je short loc_45de91
movzx esi, bl
dec esi
loc_45de8d:
cmp esi, edi
je short loc_45debc
loc_45de91:
push eax
call near ptr _ZN7CReplay16FindSizeOfPacketEh
add edx, eax
mov al, byte ptr [ecx + edx*1]
lea esi, [ecx + edx*1]
add esp, 4
test al, al
db 075h,0BEh ; jne 0x45de64
loc_45dea6:
add ecx, 0186A0h
inc ebp
cmp ecx, offset _ZN7CReplay4ModeE
db 07Ch,09Bh ; jl 0x45de50
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_45debc:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h
loc_45dec4:
dd offset loc_45de7b
db 082h,0DEh,045h,00h,091h,0DEh,045h,00h
loc_45ded0:
db 00h,00h,02h,01h,02h,02h,02h,02h,02h,02h,02h,02h,02h,02h,00h,00h
db 00h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
