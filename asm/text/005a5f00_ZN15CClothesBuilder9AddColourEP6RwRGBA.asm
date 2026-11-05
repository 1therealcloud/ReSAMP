.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12COctTreeBase6InsertEhhh:near
extern unk_bc1290:byte
extern unk_bc12bc:byte
public _ZN15CClothesBuilder9AddColourEP6RwRGBA
public loc_5a5f15
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder9AddColourEP6RwRGBA:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 3]
test cl, cl
jne short loc_5a5f15
mov dword ptr ds:[unk_bc12bc], 1
loc_5a5f15:
xor ecx, ecx
mov cl, byte ptr [eax + 2]
xor edx, edx
mov dl, byte ptr [eax + 1]
movzx eax, byte ptr [eax]
push ecx
mov ecx, offset unk_bc1290
push edx
push eax
call near ptr _ZN12COctTreeBase6InsertEhhh
ret
.text ends
end
