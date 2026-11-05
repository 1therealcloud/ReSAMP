.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager19ProgressWheelDamageEh
public loc_6c2454
.text segment byte public use32 'CODE'
_ZN14CDamageManager19ProgressWheelDamageEh:
movzx eax, byte ptr [esp + 4]
lea ecx, [eax + ecx*1 + 5]
mov al, byte ptr [ecx]
cmp al, 2
jne short loc_6c2454
xor al, al
ret 4
loc_6c2454:
inc al
mov byte ptr [ecx], al
mov al, 1
ret 4
db 090h,090h,090h
.text ends
end
