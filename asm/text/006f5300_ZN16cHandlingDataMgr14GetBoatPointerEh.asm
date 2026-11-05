.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16cHandlingDataMgr14GetBoatPointerEh
public loc_6f531c
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr14GetBoatPointerEh:
mov al, byte ptr [esp + 4]
cmp al, 0AFh
jb short loc_6f531c
cmp al, 0BAh
ja short loc_6f531c
movzx eax, al
imul eax, eax, 03Ch
lea eax, [eax + ecx*1 + 09A50h]
ret 4
loc_6f531c:
lea eax, [ecx + 0C354h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
