.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20FindAtomicFromNameCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
public _Z17GetAtomicWithNameP7RpClumpPKc
.text segment byte public use32 'CODE'
_Z17GetAtomicWithNameP7RpClumpPKc:
sub esp, 8
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push offset _Z20FindAtomicFromNameCBP8RpAtomicPv
push edx
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 0Ch], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov eax, dword ptr [esp + 010h]
add esp, 014h
ret
db 090h
.text ends
end
