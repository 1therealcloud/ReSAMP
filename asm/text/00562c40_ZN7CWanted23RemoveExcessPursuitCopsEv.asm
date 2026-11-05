.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_562b00:near
public _ZN7CWanted23RemoveExcessPursuitCopsEv
public loc_562c52
public loc_562c60
public loc_562c6d
public loc_562c77
public loc_562c80
.text segment byte public use32 'CODE'
_ZN7CWanted23RemoveExcessPursuitCopsEv:
push edi
mov edi, ecx
mov al, byte ptr [edi + 018h]
cmp al, byte ptr [edi + 019h]
jbe short loc_562c80
push esi
lea esi, [edi + 01F4h]
loc_562c52:
push esi
push 0
call near ptr sub_562b00
add esp, 8
xor ecx, ecx
nop
loc_562c60:
cmp dword ptr [esi + ecx*4], eax
je short loc_562c6d
inc ecx
cmp ecx, 0Ah
jl short loc_562c60
jmp short loc_562c77
loc_562c6d:
mov dword ptr [esi + ecx*4], 0
dec byte ptr [edi + 018h]
loc_562c77:
mov cl, byte ptr [edi + 018h]
cmp cl, byte ptr [edi + 019h]
ja short loc_562c52
pop esi
loc_562c80:
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
