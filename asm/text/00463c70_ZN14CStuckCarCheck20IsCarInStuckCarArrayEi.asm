.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStuckCarCheck20IsCarInStuckCarArrayEi
public loc_463c77
public loc_463c8f
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck20IsCarInStuckCarArrayEi:
push esi
mov esi, dword ptr [esp + 8]
xor edx, edx
loc_463c77:
movzx eax, dx
lea eax, [eax + eax*8]
cmp dword ptr [ecx + eax*4], esi
je short loc_463c8f
inc edx
cmp dx, 010h
jb short loc_463c77
xor al, al
pop esi
ret 4
loc_463c8f:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
