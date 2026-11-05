.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16cHandlingDataMgr16GetFlyingPointerEh
public loc_6f52ec
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr16GetFlyingPointerEh:
mov al, byte ptr [esp + 4]
cmp al, 0BAh
jb short loc_6f52ec
cmp al, 0D1h
ja short loc_6f52ec
movzx eax, al
imul eax, eax, 058h
lea eax, [ecx + eax*1 + 07B24h]
ret 4
loc_6f52ec:
lea eax, [ecx + 0BB14h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
