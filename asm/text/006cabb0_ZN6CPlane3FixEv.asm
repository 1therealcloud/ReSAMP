.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN14CDamageManager17ResetDamageStatusEv:near
public _ZN6CPlane3FixEv
public loc_6cabfe
.text segment byte public use32 'CODE'
_ZN6CPlane3FixEv:
push esi
push edi
mov edi, ecx
lea esi, [edi + 05A0h]
mov ecx, esi
call near ptr _ZN14CDamageManager17ResetDamageStatusEv
mov eax, dword ptr [edi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 1
je short loc_6cabfe
push 4
push 2
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 3
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 4
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 5
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6cabfe:
and byte ptr [edi + 042Ah], 0FEh
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
