.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CPoolI8COctTreeS0_E4InitEv:near
extern octTreePool:byte
extern unk_bc12f5:byte
public _ZN8COctTree8InitPoolEPvi
.text segment byte public use32 'CODE'
_ZN8COctTree8InitPoolEPvi:
mov eax, 0C7CE0C7Dh
mul dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
shr edx, 5
lea ecx, [edx + edx*4]
lea ecx, [eax + ecx*8]
push ecx
push eax
push edx
mov ecx, offset octTreePool
call near ptr _ZN5CPoolI8COctTreeS0_E4InitEv
mov byte ptr ds:[unk_bc12f5], 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
