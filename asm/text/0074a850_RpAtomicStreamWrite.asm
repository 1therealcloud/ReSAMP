.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpAtomicStreamWrite:near
public _RpAtomicStreamWrite
.text segment byte public use32 'CODE'
_RpAtomicStreamWrite:
sub esp, 018h
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
xor eax, eax
push ecx
push edx
mov dword ptr [esp + 01Ch], 1
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 018h], eax
call near ptr _ClumpAtomicStreamWrite
add esp, 020h
ret
.text ends
end
