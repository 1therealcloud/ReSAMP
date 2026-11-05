.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGunShot__dtor:near
extern __vt__CEventGunShotWhizzedBy:byte
public CEventGunShotWhizzedBy__dtor
.text segment byte public use32 'CODE'
CEventGunShotWhizzedBy__dtor:
mov dword ptr [ecx], offset __vt__CEventGunShotWhizzedBy
jmp near ptr CEventGunShot__dtor
db 090h,090h,090h,090h,090h
.text ends
end
