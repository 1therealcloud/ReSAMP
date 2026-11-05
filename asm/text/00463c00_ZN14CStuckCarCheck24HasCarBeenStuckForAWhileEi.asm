.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStuckCarCheck24HasCarBeenStuckForAWhileEi
public loc_463c07
public loc_463c1f
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck24HasCarBeenStuckForAWhileEi:
push esi
mov esi, dword ptr [esp + 8]
xor edx, edx
loc_463c07:
movzx eax, dx
lea eax, [eax + eax*8]
cmp dword ptr [ecx + eax*4], esi
je short loc_463c1f
inc edx
cmp dx, 010h
jb short loc_463c07
xor al, al
pop esi
ret 4
loc_463c1f:
movzx eax, dx
lea edx, [eax + eax*8]
mov al, byte ptr [ecx + edx*4 + 01Ch]
test al, al
setne al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
