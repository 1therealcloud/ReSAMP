.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager17ResetDamageStatusEv:near
public _ZN5CHeli3FixEv
.text segment byte public use32 'CODE'
_ZN5CHeli3FixEv:
push esi
mov esi, ecx
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager17ResetDamageStatusEv
and byte ptr [esi + 042Ah], 0FEh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
