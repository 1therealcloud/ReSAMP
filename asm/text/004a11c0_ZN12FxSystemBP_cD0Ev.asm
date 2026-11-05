.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_49ea70:near
public _ZN12FxSystemBP_cD0Ev
public loc_4a11d8
.text segment byte public use32 'CODE'
_ZN12FxSystemBP_cD0Ev:
push esi
mov esi, ecx
call near ptr sub_49ea70
test byte ptr [esp + 8], 1
je short loc_4a11d8
push esi
call near ptr _ZdlPv
add esp, 4
loc_4a11d8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
