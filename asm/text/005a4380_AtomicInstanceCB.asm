.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RpAtomicInstanceP8RpAtomic:near
public _AtomicInstanceCB
.text segment byte public use32 'CODE'
_AtomicInstanceCB:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z16RpAtomicInstanceP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
