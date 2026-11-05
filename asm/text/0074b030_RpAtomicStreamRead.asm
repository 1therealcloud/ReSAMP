.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpAtomicStreamRead:near
public _RpAtomicStreamRead
.text segment byte public use32 'CODE'
_RpAtomicStreamRead:
sub esp, 010h
mov edx, dword ptr [esp + 014h]
xor eax, eax
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 4], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 8]
push eax
push ecx
push edx
call near ptr _ClumpAtomicStreamRead
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
