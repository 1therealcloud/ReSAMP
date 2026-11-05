.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN7CReplay16FindSizeOfPacketEh:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb7c:byte
public _ZN7CReplay29StreamAllNecessaryCarsAndPedsEv
public loc_45d4c0
public loc_45d4d4
public loc_45d4ea
public loc_45d4f4
public loc_45d4fc
public loc_45d504
public loc_45d51d
.text segment byte public use32 'CODE'
_ZN7CReplay29StreamAllNecessaryCarsAndPedsEv:
push ebx
push ebp
push esi
push edi
xor ebp, ebp
mov esi, offset _ZN7CReplay7BuffersE
jmp short loc_45d4c0
nop
nop
nop
loc_45d4c0:
mov al, byte ptr [ebp + unk_97fb7c]
test al, al
je short loc_45d51d
mov al, byte ptr [esi]
xor edi, edi
test al, al
je short loc_45d51d
mov ebx, esi
loc_45d4d4:
movzx eax, byte ptr [ebx]
dec eax
je short loc_45d4f4
dec eax
je short loc_45d4ea
dec eax
jne short loc_45d504
movsx eax, word ptr [edi + esi*1 + 2]
push 0
push eax
jmp short loc_45d4fc
loc_45d4ea:
movsx ecx, word ptr [edi + esi*1 + 01Ah]
push 0
push ecx
jmp short loc_45d4fc
loc_45d4f4:
movsx edx, word ptr [edi + esi*1 + 01Ah]
push 0
push edx
loc_45d4fc:
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45d504:
xor eax, eax
mov al, byte ptr [ebx]
push eax
call near ptr _ZN7CReplay16FindSizeOfPacketEh
add edi, eax
mov al, byte ptr [edi + esi*1]
lea ebx, [edi + esi*1]
add esp, 4
test al, al
jne short loc_45d4d4
loc_45d51d:
add esi, 0186A0h
inc ebp
cmp esi, offset _ZN7CReplay4ModeE
jl short loc_45d4c0
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
