.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwStreamWriteVersionedChunkHeader:near
public sub_80a9a0
.text segment byte public use32 'CODE'
sub_80a9a0:
push esi
mov esi, dword ptr [esp + 0Ch]
push 0FFFFh
push 036003h
push 0
push 02Ah
push esi
call near ptr __rwStreamWriteVersionedChunkHeader
mov ecx, dword ptr [esp + 01Ch]
sub eax, esi
add esp, 014h
neg eax
sbb eax, eax
pop esi
not eax
and eax, ecx
ret
db 090h,090h,090h,090h
.text ends
end
