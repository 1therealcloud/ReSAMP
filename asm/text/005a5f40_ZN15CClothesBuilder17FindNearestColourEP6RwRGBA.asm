.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree17FindNearestColourEhhh:near
extern unk_bc1290:byte
public _ZN15CClothesBuilder17FindNearestColourEP6RwRGBA
public loc_5a5f4e
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder17FindNearestColourEP6RwRGBA:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 3]
test cl, cl
jne short loc_5a5f4e
xor eax, eax
ret
loc_5a5f4e:
xor ecx, ecx
mov cl, byte ptr [eax + 2]
xor edx, edx
mov dl, byte ptr [eax + 1]
movzx eax, byte ptr [eax]
push ecx
mov ecx, offset unk_bc1290
push edx
push eax
call near ptr _ZN8COctTree17FindNearestColourEhhh
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
