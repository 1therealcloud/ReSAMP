.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay16FindSizeOfPacketEh:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb7c:byte
public _ZN7CReplay24IsThisPedUsedInRecordingEi
public loc_45ddf0
public loc_45de04
public loc_45de11
public loc_45de23
public loc_45de38
.text segment byte public use32 'CODE'
_ZN7CReplay24IsThisPedUsedInRecordingEi:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
xor esi, esi
mov edx, offset _ZN7CReplay7BuffersE
mov edi, edi
loc_45ddf0:
mov al, byte ptr [esi + unk_97fb7c]
test al, al
je short loc_45de23
xor eax, eax
mov al, byte ptr [edx]
xor ecx, ecx
test al, al
je short loc_45de23
loc_45de04:
cmp al, 3
jne short loc_45de11
movzx ebx, byte ptr [ecx + edx*1 + 1]
cmp ebx, edi
je short loc_45de38
loc_45de11:
push eax
call near ptr _ZN7CReplay16FindSizeOfPacketEh
add ecx, eax
mov al, byte ptr [ecx + edx*1]
add esp, 4
test al, al
jne short loc_45de04
loc_45de23:
add edx, 0186A0h
inc esi
cmp edx, offset _ZN7CReplay4ModeE
jl short loc_45ddf0
pop edi
pop esi
xor al, al
pop ebx
ret
loc_45de38:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h
.text ends
end
