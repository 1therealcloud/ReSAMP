.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEscalator9SwitchOffEv:near
extern unk_c6ea20:byte
extern unk_c71420:byte
public _ZN7CEntity25RemoveEscalatorsForEntityEv
public loc_717910
public loc_717927
.text segment byte public use32 'CODE'
_ZN7CEntity25RemoveEscalatorsForEntityEv:
push esi
push edi
mov edi, ecx
mov esi, offset unk_c6ea20
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_717910:
cmp byte ptr [esi], 0
je short loc_717927
mov eax, dword ptr [esi + 02Ch]
cmp eax, edi
lea ecx, [esi - 078h]
jne short loc_717927
call near ptr _ZN10CEscalator9SwitchOffEv
mov byte ptr [esi], 0
loc_717927:
add esi, 0150h
cmp esi, offset unk_c71420
jl short loc_717910
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
